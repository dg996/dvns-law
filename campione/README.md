# Campione di 400 commi per la doppia lettura

Questa cartella contiene il materiale per rifare la lettura a mano dei 400 commi su cui si basa la stima degli errori che i controlli automatici non vedono (200 statali, 200 regionali). Da qui può partire chi vuole fare una seconda lettura indipendente. L'uso dei risultati è spiegato in [METODO.md](../METODO.md). Gli esiti delle nostre due letture sono in [risultati/lettura_doppia.json](../risultati/lettura_doppia.json) e [risultati/lettura_doppia_regioni.json](../risultati/lettura_doppia_regioni.json).

| File | Contenuto |
|---|---|
| [istruzioni_lettore.md](istruzioni_lettore.md) | Compito, categorie di esito e formato della risposta che ha seguito chi ha letto. |
| [stato_200.json](stato_200.json), [stato_200.csv](stato_200.csv) | I 200 commi statali: numero `n`, posizione nella seconda lettura, atto, articolo e comma, link a Normattiva, testo del comma. |
| [regioni_200.json](regioni_200.json), [regioni_200.csv](regioni_200.csv) | I 200 commi regionali: numero `n`, ente, atto, articolo e comma, link alla fonte, licenza della fonte, testo del comma e fatti sugli atti citati. |

Il JSON contiene tutti i campi. Il CSV ha le colonne principali, per aprirlo in un foglio di calcolo.

## Le colonne

### Commi statali (`stato_200`)

- `n` è lo stesso numero usato in `risultati/lettura_doppia.json` per la prima lettura. `posizione_lettura2` è la posizione del comma nella seconda lettura, fatta in ordine mescolato. Per quella lettura `lettura_doppia.json` riporta già `n`.
- `link_normattiva` porta all'articolo nel testo vigente all'8 dicembre 2026. Il link arriva all'articolo e il comma va cercato nella pagina.
- Il campione è fatto di commi del testo vigente con almeno un rinvio, estratti a caso (`scripts/campione200.py`).
- `testo_mostrato_lettura1` è il testo mostrato nella prima lettura, tagliato a 700 caratteri. `testo_completo` è il comma intero. `troncato_in_lettura1` indica i commi in cui i due testi differiscono (34 su 200). Nella seconda lettura il taglio era leggermente diverso. Chi rilegge deve usare `testo_completo`.
- `rinvii_nel_testo` sono le espressioni che il programma ha riconosciuto come rinvii. `rubriche_articoli_citati` sono le rubriche degli articoli citati che il lettore vedeva accanto al testo. Possono contenere sbagli, perché a volte la rubrica è presa da una nota e non dall'articolo. Nel registro dei nostri esiti questi casi sono marcati `rumore_dati`, cioè un difetto dei dati e non del testo di legge.
- I testi vengono da Normattiva, il cui open data ha licenza CC BY 4.0 ([FONTI.md](../FONTI.md)). Fa fede la Gazzetta Ufficiale.
- Nella prima lettura accanto a ogni rinvio compariva anche l'esito del controllo automatico. Nella seconda lettura non compariva. Qui l'esito automatico non è riportato, così chi rilegge non lo conosce.

### Commi regionali (`regioni_200`)

- `n` è lo stesso numero di `risultati/lettura_doppia_regioni.json`. La seconda lettura ha usato lo stesso testo in un altro ordine casuale.
- `link` porta all'atto nella fonte ufficiale indicata in `fonte`. `licenza_fonte` è la licenza dichiarata dalla fonte, la stessa di [FONTI.md](../FONTI.md). Per le fonti senza licenza aperta pubblichiamo solo questi brevi estratti con il link alla fonte, e valgono le note legali della fonte. Chi è titolare di una fonte e vuole togliere un estratto può aprire una issue.
- `testo_mostrato` è il comma come compariva nella lettura, tagliato a 1.100 caratteri. Per i 37 commi più lunghi `testo_esteso` contiene il testo fino a 1.500 caratteri. Oltre quel limite il testo non è conservato.
- `tipo_testo` indica se il testo è originario, consolidato o non noto. `stato_dichiarato_dalla_fonte` è lo stato dichiarato dalla fonte (`unknown` se la fonte non lo dichiara). Gli atti vengono da fonti regionali e non da Normattiva, quindi il testo può non essere quello vigente.
- `fatti_mostrati_al_lettore` sono i riscontri ufficiali sugli atti citati che il lettore aveva accanto al testo. Dicono se l'atto statale citato è abrogato, se l'articolo esiste ed è in vigore, se la legge regionale citata è nella nostra tabella. "Non trovata nella tabella" vuol dire solo che il nostro elenco non la contiene, e la legge può esistere.

## Cosa manca

- Per i rinvii statali non è riportato l'esito del controllo automatico, visto solo nella prima lettura. L'abbiamo tolto per non influenzare chi rilegge.
- Il testo delle istruzioni originali non è stato conservato. [istruzioni_lettore.md](istruzioni_lettore.md) le ricostruisce dal formato dei risultati e dalle categorie usate, e lo dichiara.
- Per il campione statale non è riportata in modo riproducibile la regola con cui dagli esiti delle due letture si ricava il conteggio dei commi con errore usato nella stima (11 su 200). La tavola degli esiti per comma è in `risultati/lettura_doppia.json`. Per i casi a cavallo tra categorie (rinvii superati e salvati, obsolescenza, dubbi) vale la definizione di [istruzioni_lettore.md](istruzioni_lettore.md). Se la tua lettura porta a un conteggio diverso, segnalalo in una issue.
- Le due letture sono dello stesso lettore, un limite già dichiarato in [METODO.md](../METODO.md). Una lettura indipendente fatta da una seconda persona conta più di una terza lettura nostra.
