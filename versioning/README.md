# Versioning e diff normativo (MVP Livello 1)

Pipeline locale per costruire una cronologia di commit stile GitHub, diff parola per parola e indice inverso degli atti modificanti a partire dagli XML Akoma Ntoso 3.0 di Normattiva.

## Architettura

La cartella contiene tre blocchi modulari:

1. **Estrazione Akoma Ntoso (`extract_akn.py`)**:
   - Legge i file `.xml` e `.xml.gz` (inclusi eventuali XML codificati in base64 dentro archivi gzip).
   - Estrae la gerarchia normativa (`article`, `paragraph`, `point`) dal `<body>` escludendo le strutture citate (`quotedStructure`, `mod`, `quotedText`, `embeddedStructure`).
   - Supporta gli allegati codicistici (`<attachments><attachment><doc>`), indispensabili per i codici approvati come allegato (es. Codice Penale e Codice Civile), separando le note editoriali `AGGIORNAMENTO (N)` dal testo normativo.
   - Estrae i metadati di ciclo di vita (`<lifecycle>/<eventRef>`), i riferimenti passivi (`<passiveRef>`) e le modifiche testuali (`<passiveModifications>/<textualMod>`), risolvendo gli identificativi in URN canoniche, etichette leggibili e codici redazionali.
   - Deduplica le versioni dell'indice `nm/versioni.jsonl` per percorso e `sha256`, ordinandole in senso cronologico (`ORIGINALE` seguito dalle `VIGENZA_YYYY-MM-DD`).

2. **Motore commit, diff e indice inverso (`diff_engine.py`)**:
   - Archiviazione **content-addressed**: ogni nodo e identificato da `sha256(node_type|num|heading|text)`, cosi i nodi invariati tra centinaia di versioni occupano una sola riga in `law_nodes`.
   - Diff strutturale (`added`, `modified`, `removed`) tra versioni consecutive e **diff parola per parola** deterministico in formato compatto `[["eq"|"del"|"ins", "..."]]`.
   - Collegamento dei commit agli atti modificanti (`law_commit_sources`) tramite delta degli `<eventRef>`, incrocio con la data di vigenza e `<textualMod>`, con generazione automatica dell'**indice inverso** ("cosa ha modificato l'atto X").

3. **Migrazione SQL Postgres (`migrations/0001_law_versioning.sql`)**:
   - Schema dedicato `law_versioning` idempotente con tabelle `law_acts`, `law_versions`, `law_nodes`, `law_version_nodes`, `law_commits`, `law_node_diffs` e `law_commit_sources`.
   - Indici mirati su chiavi esterne, timeline per atto (`(act_codice, vigenza_date desc, id desc)`), diff per commit e vista inversa (`source_urn`, `source_codice`).

## Marcatori editoriali ((...))

Normattiva racchiude tra doppie parentesi `((...))` i brani aggiornati nella vigenza corrente e le sposta a ogni modifica successiva. Non fanno parte del testo di legge: `strip_editorial_markers` in `extract_akn.py` le rimuove dal testo e dalla rubrica di ogni nodo in fase di estrazione (anche se spaiate ai margini di un nodo spezzato) e normalizza gli spazi residui. Le parentesi singole come `(a)`, `(1)` o `(omissis)` restano invariate. Così `node_hash`, `law_node_diffs` e `word_diff` sono calcolati sul testo pulito: un semplice spostamento dei marcatori non genera diff, e una vigenza senza altri cambiamenti diventa un commit `metadata_only`.

## Esecuzione locale

Dalla root del repository:

```bash
python3 -m versioning.pipeline \
  --corpus-dir <PERCORSO_CORPUS> \
  --mvp-11 \
  --sqlite-out /tmp/law_versioning_mvp.sqlite \
  --report-out versioning/mvp_report.json \
  --samples-out versioning/mvp_samples.json
```

Per eseguire su un sottoinsieme specifico di codici redazionali:

```bash
python3 -m versioning.pipeline \
  --corpus-dir <PERCORSO_CORPUS> \
  --acts 030U1398,24G00229 \
  --sqlite-out /tmp/law_versioning_sample.sqlite
```

## Test automatici

```bash
python3 -m unittest discover -s versioning/tests -v
```

## Risultati reali sul blocco MVP (11 atti)

Esecuzione completa sul corpus locale Normattiva (dettagli completi in `mvp_report.json` ed esempi estratti in `mvp_samples.json`):

- **Versioni indicizzate**: 2.625 righe in indice -> **1.903 versioni XML uniche** dopo deduplica per percorso e `sha256`.
- **Commit generati**: **1.903** totali (11 iniziali, 1.794 di modifica al testo, 98 di soli metadati).
- **Deduplica content-addressed**: **4.938.114** istanze di nodi attraverso tutte le versioni ridotte a **48.959** nodi unici in `law_nodes` (rapporto **100,86x**, fino a **216,0x** sul Codice Civile).
- **Diff generati**: **42.569** diff di nodo, di cui **24.534** diff parola per parola.
- **Collegamento agli atti modificanti**: **1.506 / 1.892** commit non iniziali collegati automaticamente ad almeno un atto modificante dai metadati XML (**79,6%**, con picchi del **93,8%-100%** sugli atti recenti 2023-2026).
- **Indice inverso**: **1.968** collegamenti totali su **1.045** atti modificanti distinti, di cui **1.006** (**96,3%**) risolti al rispettivo codice redazionale Normattiva.
- **Tempo totale**: **446,985 s** (incluso parsing XML completo, diff e caricamento di verifica su SQLite locale da 1.199,38 MB).

| Codice | Atto | Righe indice | Versioni uniche | Commit mod. | Nodi totali | Nodi unici | Rapporto dedup | Word diff | Commit con fonte | Link inversi | Tempo (s) |
| --- | --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: | ---: |
| `030U1398` | Codice Penale | 408 | 402 | 388 | 340.730 | 2.451 | 139,02x | 1.441 | 78,1% | 386 | 52,34 |
| `042U0262` | Codice Civile | 357 | 351 | 338 | 1.107.637 | 5.128 | 216,00x | 1.838 | 73,7% | 338 | 124,94 |
| `088G0492` | Codice di Procedura Penale | 345 | 339 | 337 | 1.346.093 | 7.682 | 175,23x | 3.228 | 66,9% | 283 | 53,34 |
| `092G0306` | Codice della Strada | 525 | 259 | 202 | 644.355 | 10.567 | 60,98x | 8.737 | 82,2% | 257 | 42,34 |
| `006G0171` | Codice dell'Ambiente | 469 | 228 | 219 | 969.810 | 9.643 | 100,57x | 4.561 | 89,4% | 288 | 75,26 |
| `000G0304` | TUEL | 301 | 147 | 140 | 275.990 | 3.164 | 87,23x | 1.138 | 87,0% | 172 | 15,74 |
| `23G00044` | Codice dei Contratti Pubblici 2023 | 49 | 21 | 19 | 51.608 | 3.697 | 13,96x | 1.817 | 100,0% | 22 | 9,12 |
| `22G00211` | Legge di Bilancio 2023 | 65 | 62 | 61 | 85.808 | 2.018 | 42,52x | 747 | 96,7% | 90 | 5,94 |
| `23G00223` | Legge di Bilancio 2024 | 44 | 41 | 40 | 37.823 | 1.244 | 30,40x | 391 | 100,0% | 58 | 2,76 |
| `24G00229` | Legge di Bilancio 2025 | 37 | 33 | 31 | 47.927 | 1.836 | 26,10x | 485 | 93,8% | 50 | 2,92 |
| `25G00212` | Legge di Bilancio 2026 | 25 | 20 | 19 | 30.333 | 1.666 | 18,21x | 151 | 94,7% | 24 | 2,51 |
