# Versioning e diff normativo

Pipeline locale per costruire una cronologia di commit stile GitHub, diff parola per parola e indice inverso degli atti modificanti a partire dagli XML Akoma Ntoso 3.0 di Normattiva, pronta per il caricamento su Postgres/Supabase.

## Architettura

La cartella contiene tre blocchi modulari:

1. **Estrazione Akoma Ntoso (`extract_akn.py`)**:
   - Legge i file `.xml` e `.xml.gz` (inclusi eventuali XML codificati in base64 dentro archivi gzip).
   - Estrae la gerarchia normativa (`division` per Parti, Titoli e Capi, `article`, `paragraph`, `point`) dal `<body>`. Le strutture citate (`quotedStructure`, `mod`, `quotedText`, `embeddedStructure`) restano nel testo del nodo che le contiene, senza diventare nodi.
   - Supporta gli allegati codicistici (`<attachments><attachment><doc>`), indispensabili per i codici approvati come allegato (es. Codice Penale e Codice Civile), separando le note editoriali `AGGIORNAMENTO (N)` dal testo normativo.
   - Estrae i metadati di ciclo di vita (`<lifecycle>/<eventRef>`), i riferimenti passivi (`<passiveRef>`) e le modifiche testuali (`<passiveModifications>/<textualMod>`), risolvendo gli identificativi in URN canoniche, etichette leggibili e codici redazionali.
   - Deduplica le versioni dell'indice `nm/versioni.jsonl` per percorso e per `sha256` uguale alla versione precedente (un ritorno a un testo gia visto resta), ordinandole in senso cronologico (`ORIGINALE` seguito dalle `VIGENZA_YYYY-MM-DD`) in un singolo passaggio O(N).

2. **Motore commit, diff e indice inverso (`diff_engine.py`)**:
   - Archiviazione **content-addressed**: ogni nodo e identificato da `sha256(node_type|num|heading|text)`, cosi i nodi invariati tra centinaia di versioni occupano una sola riga in `law_nodes`.
   - Diff strutturale (`added`, `modified`, `removed`) tra versioni consecutive e **diff parola per parola** deterministico in formato compatto `[["eq"|"del"|"ins", "..."]]`.
   - Collegamento dei commit agli atti modificanti (`law_commit_sources`) tramite delta degli `<eventRef>`, incrocio con la data di vigenza e `<textualMod>`, con generazione automatica dell'**indice inverso** ("cosa ha modificato l'atto X").

3. **Migrazione SQL Postgres (`migrations/0001_law_versioning.sql`) e pipeline parallela (`pipeline.py`)**:
   - Schema dedicato `law_versioning` idempotente compatibile con Postgres 15+ e Supabase con 7 tabelle: `law_acts`, `law_versions`, `law_nodes`, `law_current_nodes`, `law_commits`, `law_node_diffs` e `law_commit_sources`.
   - `law_current_nodes` salva solo l'albero della versione piu recente (corrente) di ciascun atto: le vigenze storiche restano ricostruibili dai diff, tagliando oltre il 90% dello spazio su database.
   - Esecuzione parallela multi-core (`--workers`) con singolo writer SQLite in modalita WAL, transazioni atomiche per atto, checkpoint/resume automatico (`pipeline_progress`), log strutturato degli errori (`pipeline_errors`) e salvaguardia spazio disco (`--min-free-gb`).
   - Suite di verifica integrita integrata (`--verify`) che controlla `integrity_check`, `foreign_key_check`, copertura atti, integrita delle catene `parent_commit_id`, coerenza di `law_current_nodes`, assenza di diff `modified` no-op e assenza di `law_nodes` orfani.

## Marcatori editoriali ((...))

Normattiva racchiude tra doppie parentesi `((...))` i brani aggiornati nella vigenza corrente e le sposta a ogni modifica successiva. Non fanno parte del testo di legge: `strip_editorial_markers` in `extract_akn.py` le rimuove dal testo e dalla rubrica di ogni nodo in fase di estrazione (anche se spaiate ai margini di un nodo spezzato) e normalizza gli spazi residui. Le parentesi singole come `(a)`, `(1)` o `(omissis)` restano invariate. Cosi `node_hash`, `law_node_diffs` e `word_diff` sono calcolati sul testo pulito: un semplice spostamento dei marcatori non genera diff, e una vigenza senza altri cambiamenti diventa un commit `metadata_only`.

## Correzioni dopo l'audit del 22/12/2026

Le correzioni cambiano hash e diff: il DB va **rigenerato da zero** (`--reset` o nuovo file). Un DB con lo schema precedente viene rifiutato all'avvio.

- **Normalizzazione sempre applicata** (anche ai testi senza `((...))`) a numero, rubrica e testo; l'hash del nodo ignora gli spazi, quindi le differenze di sola spaziatura non generano diff.
- **Note escluse dal testo**: `authorialNote`, `noteRef`, rimandi a nota in coda al nodo (`civico. ((24))`, `moglie. 355`), blocchi `AGGIORNAMENTO (N)` su piu paragrafi negli allegati, "Note all'art. N:".
- **Testo non piu perso**: lettere figlie dirette dell'articolo, atti senza `<article>` (nodo `body_text`), paragrafi annidati e strutture citate negli allegati.
- **XML**: parser rigoroso prima, `recover` solo come fallback segnalato (`law_versions.recovered`, warning in `pipeline_errors`); pagine HTML e radici non Akoma Ntoso sono errori, non atti vuoti.
- **Stato dell'atto** in `law_acts.parse_status`: `ok`, `partial`, `stale_current` (ultima versione illeggibile: il testo corrente NON e quello vigente), `unparsed` (atto mantenuto con i soli metadati).
- **Diff**: variazioni di num/rubrica in `meta_diff`; confronto che ignora gli spazi; pulizia semantica; abrogazioni integrali come blocco unico con `change_type = 'repealed'` e `commit_type = 'repeal'`.
- **Date**: le date degli eventi Normattiva sono la pubblicazione in Gazzetta, non l'entrata in vigore. `effective_date` e quindi la vigenza della versione; solo per le fotografie alla data del download (`_V0`) si usa la Gazzetta. `date_precision` dice alla UI cosa scrivere: `vigenza` = "in vigore dal", `gazzetta` = "pubblicata il", `snapshot` = "entro il".
- **Abrogazioni parziali**: "PERIODO ABROGATO DAL ..." in fondo a un comma e una modifica, non l'abrogazione del comma.
- **Codici riusati**: lo stesso codice redazionale puo indicare due atti (`071U0323`: R.D. del 1871 e D.P.R. del 1971; `043U0001`: due R.D. del 1943). Righe con date di Gazzetta diverse restano insieme solo se data e numero dell'atto coincidono. L'atto piu recente tiene il codice, l'altro diventa `071U0323~1871`, o `043U0001~1943-01-22` se l'anno non basta. `--verify` conta in `wrong_act_in_file` i file che contengono un atto diverso da quello dell'indice.
- **Atti abrogati**: `law_acts.repealed_by` vale `testo` se lo dice l'ultima versione, `elenco` se lo dice l'elenco passato con `--repealed-list` (JSONL con `codice` e `gu_date`). Nel secondo caso il testo salvato puo essere quello di prima dell'abrogazione.
- **Versioni future**: Normattiva pubblica anche vigenze non ancora iniziate, e `law_current_nodes` contiene l'ultima. `--verify` le conta in `acts_with_future_latest_version`.
- **Copertura del testo**: `python3 -m versioning.check_text_coverage --corpus-dir CORPUS --sample 5000 --workers 6 --out coverage.json` confronta l'XML con i nodi e separa il testo perso (`lost`) dalle note tolte apposta. `--verify` non puo vedere testo perso dal parser, perche confronta il DB con se stesso.
- **Fonti**: colonna `confidence` (`high`/`medium`/`low`); `lifecycle_date` solo nella finestra (vigenza precedente, vigenza corrente]; `textualMod` solo se nuove rispetto alla versione precedente e con `#rpN` risolto; circolari a bassa confidenza.
- **Ricostruzione storica**: `old_position`, `new_position`, `prev_key` nei diff e `tree_digest` per versione; `--verify` ricostruisce ogni versione a ritroso e la confronta con l'impronta dell'XML.
- **Riordini**: un nodo presente in due versioni che cambia posizione relativa produce una riga `change_type = 'moved'` (i nodi spostati sono il minimo necessario, calcolato con la sottosequenza crescente piu lunga). Senza queste righe 492 atti del corpus non si ricostruivano.
- **Note AGGIORNAMENTO nel corpo dell'atto**: tolte anche da commi e lettere (non solo dagli allegati), in coda al testo dopo la riga di trattini e con numeri tipo `(113a)`; un comma fatto solo di note non diventa un nodo. Le sequenze di rimandi in coda (`comma 6. (65) 91`) sono tolte; un numero singolo dopo un'abbreviazione (`art. 3`, `n. 5`) resta.
- **Diff di sola punteggiatura**: contano 0 parole ma sono modifiche reali; `--verify` considera vuoto un diff solo se non ha righe `del`/`ins` e nessuna variazione in `meta_diff` (che ora registra anche il cambio di `node_type`).
- **`--verify`**: i controlli che passavano per costruzione sono stati sostituiti (diff senza cambiamenti visibili, contatori dei commit, vigenze monotone, URN locali non risolti, round trip, copertura con `--expected-acts`), piu una sezione `data_quality_warnings` che non blocca.
- **Schema**: `unique` su `version_id`, `parent_commit_id` e `(act_codice, version_seq)`; FK composite atto/versione; indice `(act_codice, node_key, commit_id)` per la storia di un articolo; `pg_trgm` sui titoli; RLS con sola lettura per `anon`/`authenticated`.

## Esecuzione locale

Dalla root del repository:

```bash
# Blocco MVP (11 atti principali)
python3 -m versioning.pipeline \
  --corpus-dir <PERCORSO_CORPUS> \
  --mvp-11 \
  --workers 6 \
  --sqlite-out /tmp/law_versioning_mvp.sqlite \
  --report-out versioning/mvp_report.json \
  --samples-out versioning/mvp_samples.json

# Benchmark su campione deterministico di N atti
python3 -m versioning.pipeline \
  --corpus-dir <PERCORSO_CORPUS> \
  --sample 1000 --seed 42 --workers 6 \
  --sqlite-out /tmp/law_versioning_sample.sqlite

# Corpus completo con checkpoint e resume automatico
python3 -m versioning.pipeline \
  --corpus-dir <PERCORSO_CORPUS> \
  --all --workers 6 \
  --sqlite-out /tmp/law_versioning_full.sqlite

# Verifica integrita completa sul DB SQLite generato
python3 -m versioning.pipeline \
  --verify /tmp/law_versioning_full.sqlite \
  --expected-acts 200156 \
  --verify-report-out /tmp/verify_report.json
```

## Test automatici

```bash
python3 -m unittest discover -s versioning/tests -v
```

## Risultati reali sul blocco MVP (11 atti)

> Numeri calcolati prima delle correzioni dell'audit: vanno rigenerati.

Esecuzione completa con schema `law_current_nodes` e pulizia dei marcatori `((...))` (dettagli completi in `mvp_report.json` ed esempi estratti in `mvp_samples.json`):

- **Versioni indicizzate**: 2625 righe in indice -> **1903 versioni XML uniche** dopo deduplica per percorso e `sha256`.
- **Commit generati**: **1903** totali (11 iniziali, 1791 di modifica al testo, 101 di soli metadati).
- **Deduplica content-addressed**: **4.938.114** istanze di nodi attraverso tutte le versioni ridotte a **47.040** nodi unici in `law_nodes` (rapporto **104,98x**), con **27.115** nodi in `law_current_nodes`.
- **Diff generati**: **40.730** diff di nodo, di cui **22.695** diff parola per parola.
- **Collegamento agli atti modificanti**: **1506 / 1892** commit non iniziali collegati automaticamente ad almeno un atto modificante dai metadati XML (**79,6%**, con picchi del **93,8%-100%** sugli atti recenti 2023-2026).
- **Indice inverso**: **1968** collegamenti totali su **1045** atti modificanti distinti, di cui **1006** (**96,3%**) risolti al rispettivo codice redazionale Normattiva.
- **Dimensione DB SQLite e tempo**: **95,28 MB** (contro 1.195 MB con `law_version_nodes`, **-92%**) in **151,47 s** su 6 worker.

| Codice | Atto | Righe indice | Versioni uniche | Commit mod. | Nodi totali | Nodi unici | Rapporto dedup | Word diff | Commit con fonte | Link inversi | Tempo (s) |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `030U1398` | Codice Penale | 408 | 402 | 388 | 340.730 | 2446 | 139,30x | 1437 | 78,1% | 386 | 69,16 |
| `042U0262` | Codice Civile | 357 | 351 | 337 | 1.107.637 | 5118 | 216,42x | 1829 | 73,7% | 338 | 144,88 |
| `088G0492` | Codice di Procedura Penale | 345 | 339 | 336 | 1.346.093 | 7367 | 182,72x | 2929 | 66,9% | 283 | 61,99 |
| `092G0306` | Codice della Strada | 525 | 259 | 202 | 644.355 | 10.031 | 64,24x | 8234 | 82,2% | 257 | 50,91 |
| `006G0171` | Codice dell'Ambiente | 469 | 228 | 219 | 969.810 | 9010 | 107,64x | 3952 | 89,4% | 288 | 102,82 |
| `000G0304` | TUEL | 301 | 147 | 140 | 275.990 | 3078 | 89,67x | 1054 | 87,0% | 172 | 13,60 |
| `23G00044` | Codice dei Contratti Pubblici 2023 | 49 | 21 | 19 | 51.608 | 3664 | 14,09x | 1784 | 100,0% | 22 | 7,57 |
| `22G00211` | Legge di Bilancio 2023 | 65 | 62 | 61 | 85.808 | 1888 | 45,45x | 625 | 96,7% | 90 | 4,38 |
| `23G00223` | Legge di Bilancio 2024 | 44 | 41 | 39 | 37.823 | 1190 | 31,78x | 337 | 100,0% | 58 | 2,02 |
| `24G00229` | Legge di Bilancio 2025 | 37 | 33 | 31 | 47.927 | 1740 | 27,54x | 391 | 93,8% | 50 | 2,23 |
| `25G00212` | Legge di Bilancio 2026 | 25 | 20 | 19 | 30.333 | 1638 | 18,52x | 123 | 94,7% | 24 | 1,56 |

## Caricamento su Postgres/Supabase

`load_postgres.py` copia il DB SQLite con COPY tramite `psql`, senza altre dipendenze. Non cancella e non sovrascrive mai righe: se si interrompe basta rilanciarlo, e se trova dati di un altro caricamento si ferma prima di scrivere.

```bash
python3 -m versioning.load_postgres --sqlite db.sqlite --check
```

```bash
DATABASE_URL='postgresql://...' python3 -m versioning.load_postgres --sqlite db.sqlite --apply-migration --report-out report_caricamento.json
```

Alla fine confronta il numero di righe di ogni tabella e, per 300 atti a campione, tutte le righe una per una; il report contiene anche lo spazio occupato. Su Supabase serve la connessione diretta o il session pooler, non il transaction pooler.
