# Riprodurre

## 1. Verificare i teoremi (veloce)

```
lake build
```

Serve [elan](https://github.com/leanprover/elan). La versione di Lean è in `lean-toolchain`. `lake build` compila `DvnsLean` (modello, regole storiche e sul testo), `DvnsLeanEsempi` e `DvnsLeanReperti` (un teorema per ognuno dei 1.647 errori). Se un teorema fosse falso, la compilazione fallirebbe. Per compilare solo gli errori si usa `lake build DvnsLeanReperti`.

Il corpus completo generato (un valore Lean per ogni atto statale in vigore) non è nel repository. Si genera con `python3 scripts/gen_lean.py` e si compila con `lake build DvnsLeanGen`. È molto più pesante della verifica dei reperti.

## 2. Rigenerare i dati dalle fonti (lungo)

Gli script in `scripts/` sono Python 3 (serve `lxml`; per i PDF regionali anche `pdftotext` di poppler). Leggono il corpus e scrivono i risultati intermedi in due cartelle indicate da variabili d'ambiente:

- `DVNS_CORPUS`: cartella del corpus, cioè i testi ufficiali scaricati dalle fonti elencate in [FONTI.md](FONTI.md), nel rispetto delle loro note legali;
- `DVNS_DATA`: cartella di lavoro per i file intermedi;
- `DVNS_REPO`: cartella di questo repository (di solito `.`).

Il corpus non è nel repository, perché i testi interi non sono ridistribuiti, e non è incluso nemmeno il codice che li scarica. Anche gli esiti della verifica sul testo ufficiale (il campo `verifica` nei risultati) non sono rigenerabili da questo repository e sono inclusi in `risultati/` come risultato finale.

Ordine dei passi:

```
# atti statali in vigore
python3 scripts/run_extract.py && python3 scripts/extract_orig.py && python3 scripts/index.py
python3 scripts/resolve.py && python3 scripts/verify.py && python3 scripts/gen_lean.py
python3 scripts/mech.py && python3 scripts/mech_filter.py 0 && python3 scripts/lint2027.py && python3 scripts/lint_tu.py
python3 scripts/numerazione.py && python3 scripts/note_redazionali.py && python3 scripts/export.py
# atti statali abrogati
python3 scripts/extract_abr.py && python3 scripts/resolve_storico.py && python3 scripts/verify_storico.py
python3 scripts/classify_storico.py && python3 scripts/links_storico.py && python3 scripts/date_impossibili_stato.py
# leggi regionali
python3 scripts/reg_text.py && python3 scripts/reg_parse.py && python3 scripts/reg_stato.py && python3 scripts/reg_classify.py
python3 scripts/reg_links.py && python3 scripts/reg_date_impossibili.py && python3 scripts/reg_ripetizioni.py
python3 scripts/campione_reg200.py && python3 scripts/lettura_reg_file.py
# semplificazione, teoremi, risultati
python3 scripts/catene.py && python3 scripts/scaduti.py
python3 scripts/build_risultati.py && python3 scripts/gen_lean_reperti.py && lake build DvnsLeanReperti
python3 scripts/statistiche_pubblicati.py && python3 scripts/scrivi_risultati.py
# verifiche successive alla v1 (issue #3 e #9): non richiede il corpus
python3 scripts/applica_verifiche.py
```

`build_risultati.py` parte dall'elenco del primo giro statale (`errori_v1.json`, la versione precedente di `risultati/errori.json`) e dagli esiti delle verifiche sul testo ufficiale. Alcuni script sono stati scritti per una singola sessione di lavoro e non sono stati ripuliti. Per i risultati il riferimento è la cartella `risultati/`.

## 3. Rifare la doppia lettura del campione

Il campione di 400 commi (200 statali e 200 regionali) su cui si basa la stima degli errori non visti dai controlli automatici è in [campione/](campione/), con i testi, i link alle fonti e le [istruzioni per il lettore](campione/istruzioni_lettore.md). Gli esiti delle nostre due letture sono in `risultati/lettura_doppia.json` e `risultati/lettura_doppia_regioni.json`. Se rifai la lettura, scrivi gli esiti in un file TSV come descritto nelle istruzioni e confrontali con i nostri.
