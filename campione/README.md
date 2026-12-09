# Campione di 400 commi per la doppia lettura

Questa cartella contiene il materiale per rifare la lettura a mano dei 400 commi su cui si basa la stima degli errori che i controlli automatici non vedono (200 statali, 200 regionali). Chi vuole fare una seconda lettura indipendente può partire da qui. Come si usano i risultati è spiegato in [METODO.md](../METODO.md); gli esiti delle nostre due letture sono in [risultati/lettura_doppia.json](../risultati/lettura_doppia.json) e [risultati/lettura_doppia_regioni.json](../risultati/lettura_doppia_regioni.json).

| File | Contenuto |
|---|---|
| [istruzioni_lettore.md](istruzioni_lettore.md) | Compito, categorie di esito e formato della risposta che ha seguito chi ha letto. |
| [stato_200.json](stato_200.json), [stato_200.csv](stato_200.csv) | I 200 commi statali: numero `n`, posizione nella seconda lettura, atto, articolo e comma, link a Normattiva, testo del comma. |
| [regioni_200.json](regioni_200.json), [regioni_200.csv](regioni_200.csv) | I 200 commi regionali: numero `n`, ente, atto, articolo e comma, link alla fonte, licenza della fonte, testo del comma e fatti sugli atti citati. |

Il JSON è completo, il CSV ha le colonne principali per aprirlo in un foglio di calcolo.

## Come leggere le colonne

**Commi statali** (`stato_200`)

- `n` è lo stesso numero usato in `risultati/lettura_doppia.json` per la prima lettura. `posizione_lettura2` è la posizione in cui il comma compariva nella seconda lettura, fatta in ordine mescolato; per quella lettura `lettura_doppia.json` riporta già `n`.
- `link_normattiva` porta all'articolo nel testo vigente all'8 dicembre 2026. Il link arriva all'articolo, non al comma.
- Il campione è di commi del testo vigente con almeno un rinvio, estratti a caso (`scripts/campione200.py`).
- `testo_mostrato_lettura1` è il testo che compariva nella prima lettura, tagliato a 700 caratteri. `testo_completo` è il comma intero; `troncato_in_lettura1` dice per quali commi i due testi differiscono (34 su 200). Nella seconda lettura il testo era mostrato con un taglio leggermente diverso: chi rilegge deve usare `testo_completo`.
- `rinvii_nel_testo` sono le espressioni che il programma ha riconosciuto come rinvii. `rubriche_articoli_citati` sono le rubriche degli articoli citati che il lettore vedeva accanto al testo. Può contenere sbagli: a volte la rubrica è presa da una nota e non dall'articolo (nel registro dei nostri esiti questi casi sono marcati come `rumore_dati`, cioè un difetto dei dati e non del testo di legge).
- I testi vengono da Normattiva, il cui open data è sotto licenza CC BY 4.0 ([FONTI.md](../FONTI.md)). Fa fede la Gazzetta Ufficiale.
- Nella prima lettura accanto a ogni rinvio compariva anche l'esito del controllo automatico; nella seconda no. Qui l'esito automatico non è riportato, così chi rilegge parte alla cieca.

**Commi regionali** (`regioni_200`)

- `n` è lo stesso numero di `risultati/lettura_doppia_regioni.json`. La seconda lettura è stata fatta con lo stesso testo in ordine casuale diverso.
- `link` porta all'atto nella fonte ufficiale indicata in `fonte`; `licenza_fonte` riporta la licenza dichiarata dalla fonte, la stessa di [FONTI.md](../FONTI.md). Per le fonti senza licenza aperta si pubblicano solo questi brevi estratti con il link alla fonte, e valgono le note legali della fonte. Se sei titolare di una fonte e vuoi che un estratto sia tolto, apri una issue.
- `testo_mostrato` è il comma come compariva nella lettura, tagliato a 1.100 caratteri. Per i 37 commi più lunghi `testo_esteso` contiene il testo fino a 1.500 caratteri (oltre quel limite il testo non è conservato).
- `tipo_testo` dice se il testo è il testo originario, quello consolidato o non è noto; `stato_dichiarato_dalla_fonte` è lo stato dichiarato dalla fonte (`unknown` se non lo dichiara). Gli atti vengono da fonti regionali, non da Normattiva: il testo può non essere quello vigente.
- `fatti_mostrati_al_lettore` sono i riscontri ufficiali sugli atti citati che il lettore aveva accanto al testo: se l'atto statale citato è abrogato, se l'articolo esiste e se è in vigore, se la legge regionale citata è nella nostra tabella. "Non trovata nella tabella" significa solo che il nostro elenco non la contiene: non vuol dire che la legge non esista.

## Cosa manca

- L'esito dell'automatismo accanto a ogni rinvio statale (visto solo nella prima lettura) non è riportato, per scelta, per non influenzare chi rilegge.
- Il testo delle istruzioni originali non è stato conservato alla lettera: [istruzioni_lettore.md](istruzioni_lettore.md) le ricostruisce dal formato dei risultati e dalle categorie usate, e lo dice.
- Per il campione statale, la regola esatta con cui dagli esiti delle due letture si ricava il conteggio di commi con errore usato nella stima (11 su 200) non è riportata in modo riproducibile: la tavola degli esiti per comma è in `risultati/lettura_doppia.json`, e dei casi a cavallo tra categorie (rinvii superati e salvati, obsolescenza, dubbi) vale la definizione in [istruzioni_lettore.md](istruzioni_lettore.md). Se la tua lettura porta a un conteggio diverso, scrivilo: è proprio il tipo di riscontro che cerchiamo.
- Le letture sono dello stesso lettore (limite già dichiarato in [METODO.md](../METODO.md)): una lettura indipendente di una seconda persona vale più di una terza lettura nostra.
