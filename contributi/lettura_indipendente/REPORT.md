# Seconda lettura del campione con quattro modelli (issue #2)

Un esperimento, non un parere legale. Le letture e l'aggiudicazione sono fatte da modelli linguistici. Ogni verdetto dell'aggiudicazione ha un motivo scritto; 66 dei 122 verdetti si reggono su una pagina ufficiale letta, con link ed estratto, così si possono controllare a mano.

## In breve

- Quattro modelli (Astra, GLM 5.4, Grok 4.7, Gemini Neon) hanno letto i 400 commi di `campione/` con le istruzioni di `campione/istruzioni_lettore.md`, ma in condizioni diverse dalle letture originali: senza accesso alle fonti (vedi sotto).
- Il kappa pubblicato si riproduce: 0,8468 sui commi statali con la definizione larga di `scripts/confronto200.py`, e 0,72 su quelli regionali (0,7247 senza arrotondare).
- L'accordo dei modelli tra loro e con le letture originali è più basso: Fleiss 0,51 (statali) e 0,43 (regionali) tra i quattro modelli.
- I 122 commi segnalati da almeno un lettore sono stati aggiudicati di nuovo: 66 verdetti su una pagina ufficiale, 49 sul solo testo del campione, 7 con la fonte non raggiunta. Commi con errore confermato su una fonte: 15 statali e 12 regionali su 200. Contando anche i casi decisi sul solo testo: 16 e 19. Le quote pubblicate sono 11 e 12.
- Con il metodo di `scripts/copertura.py` e `scripts/scrivi_risultati.py` la stima centrale passa da 17.380 a 19.716 commi (errori confermati su una fonte) o 26.692 (compresi i casi sul solo testo). Gli intervalli diventano 10.230-36.481 e 15.489-44.984.
- Limiti principali: l'aggiudicatore è anch'esso un modello e ha letto le note dei lettori; i commi segnati solo come `superato_salvato` o `obsolescenza` non sono stati aggiudicati; 11 commi restano `non_determinabile` e contano come senza errore.

## Come è stata fatta la lettura

- **Testi.** Ogni lettore ha ricevuto i dati di `campione/stato_200.json` e `campione/regioni_200.json`: testo completo del comma, atto, articolo, rinvii riconosciuti e rubriche (Stato), fatti mostrati al lettore (Regioni). Per 19 commi regionali `testo_esteso` si ferma a 1.500 caratteri.
- **Istruzioni.** `campione/istruzioni_lettore.md` così com'è, più una nota sulle condizioni (`scripts/prepara.py`, `CONDIZIONI`): nessun accesso a internet, a file o a strumenti; `da_verificare` solo per un sospetto concreto su un rinvio preciso; note in italiano; data di riferimento 8 dicembre 2026; risposta in TSV.
- **Ordine.** Ogni modello ha un suo ordine casuale (semi fissi in `prepara.py`), in blocchi da 50 commi.
- **Modelli e impostazioni.** Comandi esatti in `scripts/esegui.sh`. GLM 5.4 e Grok 4.7 via `pi` con `--no-tools` e `--offline`. Astra via `codex exec` in sandbox di sola lettura e Gemini Neon via `agy --sandbox --dangerously-skip-permissions` (senza conferme per le azioni che la sandbox permette): per questi due il divieto di usare strumenti e rete sta nella sandbox e nel prompt, non in un'opzione che li spegne. Non ho controllato se la sandbox di `agy` blocca anche la rete. Tempo medio per un blocco da 50 commi completato: Astra 47 s, Gemini Neon 359 s, GLM 5.4 414 s, Grok 4.7 446 s.
- **Prova pilota scartata.** Nella prima prova Astra ha usato `da_verificare` per 44 commi su 50 e ha scritto le note in inglese. Ho cambiato la nota sulle condizioni e rifatto tutte le letture da capo, con gli stessi prompt per tutti. Le risposte pilota sono in `risposte_prova/`.

### Limiti di questo confronto

- **Condizioni diverse.** Il passo 3 di `istruzioni_lettore.md` chiede di controllare ogni rinvio su Normattiva o sulla fonte regionale. I modelli non potevano farlo. È quindi un confronto tra letture fatte in condizioni diverse, non una ripetizione delle letture originali, e spiega in parte perché i modelli trovano pochi rinvii abrogati.
- **Istruzioni ricostruite.** `istruzioni_lettore.md` dice di essere una ricostruzione del 9 dicembre 2026: le istruzioni originali non sono state conservate.
- **Tre esempi dalle letture originali.** Le istruzioni contengono tre esempi presi dai risultati originali, con il loro esito: commi statali n=97 (`refuso`), 118 (`rinvio_abrogato`) e 141 (`refuso`). I modelli li hanno visti. Su questi tre commi la lettura non è indipendente.
- **Le due letture originali sono dello stesso agente** (`METODO.md`). Un autore comune può alzare l'accordo tra le due letture.
- **Differenza rispetto al piano in #2.** In #2 avevo proposto di dare ai lettori anche i fatti di Normattiva sui rinvii. Non l'ho fatto: i lettori hanno ricevuto gli stessi dati di `campione/`, da cui l'esito dei controlli automatici è stato tolto di proposito.

### Problemi durante le letture

- **GLM 5.4 ha superato il limite di token in uscita** su 7 messaggi (`log/`). I blocchi statali 1, 2 e 3 da 50 sono stati rifatti da 25 commi, stesso ordine. Il blocco 5 da 25 si è fermato di nuovo ed è stato diviso in 12 + 13, poi 4 + 4 + 4, poi 4 messaggi da un comma. Il comma statale n=95 (testo: «COMMA ABROGATO DALLA L. 23 DICEMBRE 2021, N. 238. ((182))») non ha avuto risposta neanche da solo: nei conteggi conta come `ok`, in kappa e Fleiss esce dal calcolo.
- **Due esiti scritti male.** GLM 5.4 ha scritto `refoso` (statale n=141) e `refiso` (statale n=6): contati come `refuso` (`scripts/misura.py`, `CANONICO`).
- **Un esito fuori elenco nelle letture originali.** La lettura 1 usa `rinvio_atto_abrogato_transitorio` per il comma statale n=2, con la nota «voluto»: conta come nessun errore. Il comma è comunque tra quelli aggiudicati.

## Accordo tra lettori

Definizione di errore: quella di `istruzioni_lettore.md` (`rinvio_abrogato`, `rinvio_sbagliato`, `errore_data`, `refuso`, `numerazione`). `da_verificare` non conta come errore. Per le letture originali regionali i conteggi vengono dagli elenchi pubblicati in `risultati/lettura_doppia_regioni.json` (`confronto`).

| Lettore | Commi statali con errore | Commi regionali con errore |
|---|---|---|
| Lettura 1 (originale) | 14 | 7 |
| Lettura 2 (originale) | 10 | 12 |
| Astra | 16 | 23 |
| GLM 5.4 | 13 | 20 |
| Grok 4.7 | 23 | 39 |
| Gemini Neon | 25 | 22 |

- Kappa tra le due letture originali: 0,823 (statali) e 0,725 (regionali). Tra un modello e una lettura originale: da 0,316 a 0,521 (statali), da 0,168 a 0,617 (regionali). Tra due modelli: da 0,394 a 0,649 (statali), da 0,355 a 0,505 (regionali). Tutte le coppie sono in `misure.json`.
- Fleiss tra i quattro modelli: 0,506 (statali, 199 commi senza n=95) e 0,425 (regionali). Con anche le due letture originali: 0,474 e 0,389.
- **Il conteggio statale originale.** `campione/README.md` dice che la regola con cui le due letture statali danno 11 commi con errore non è riproducibile, e chiede di segnalare un conteggio diverso. Con la definizione di `istruzioni_lettore.md` la lettura 1 ha 14 commi con errore e la lettura 2 ne ha 10. Il kappa pubblicato (0,8468) si riproduce solo con la definizione larga di `scripts/confronto200.py`, che conta ogni esito diverso da «nessun problema».

## Aggiudicazione

- **Quali commi.** Tutti quelli che almeno uno dei sei lettori segna come errore o `da_verificare`: 57 statali e 65 regionali (`scripts/lista_aggiudicazione.py`). Non sono stati aggiudicati i commi segnati solo con esiti che non sono errori: tra questi i commi statali n=103, 128 e 142 (solo `superato_salvato`) e 3, 38, 64, 66, 73, 74, 88, 105, 116 (solo `obsolescenza`).
- **Chi.** Due istanze di Claude, una per blocco. Anche questo è un modello. L'aggiudicatore vedeva le note dei lettori, quindi può esserne stato influenzato.
- **Fonti.** Normattiva solo da pagine `/uri-res/`, siti regionali ufficiali, robots.txt rispettato, pagine in cache e richieste distanziate (20 secondi su Normattiva per il blocco statale, almeno 10 secondi sullo stesso sito per quello regionale). Il registro delle richieste è locale e non è nella PR.
- **Colonna `evidenza`.** `fonte` (66 righe) se il verdetto si regge su una pagina ufficiale letta: queste righe hanno il link in `fonte_controllata` e un estratto. `solo_testo` (49) se si regge solo sul testo del campione: la riga ha il motivo, non un link. `non_raggiunta` (7) se la fonte non ha risposto o non è bastata a decidere. Quattro righe `ok` statali sul solo testo (47, 49, 50, 175) non hanno estratto. Per un refuso il testo del campione da solo non distingue un errore della legge da un errore di trascrizione della banca dati.
- **Refuso o `errore_banca_dati`.** Regola comune ai due blocchi: un difetto presente nel testo della pagina della fonte è un `refuso`, come nell'esempio statale n=97 delle istruzioni (sillabazione rimasta nel testo di Normattiva). `errore_banca_dati` vale solo per difetti dell'estrazione del campione, delle note redazionali, della codifica di tutta la pagina o dello stato dell'atto. Con questa regola il regionale n=11 («II comma» sulla pagina regionale) è un `refuso`.
- **La virgola.** La virgola in «articolo 3, della legge» (statale n=12) e in «articolo 15, della legge» (regionale n=62) è una forma redazionale, non un refuso. Nella prima versione il regionale n=62 era `refuso`; l'ho corretto dopo la revisione.

### Risultati

| | Statali | Regionali |
|---|---|---|
| Errore confermato su una fonte | 15 | 12 |
| Errore deciso sul solo testo | 1 | 7 |
| `errore_banca_dati` | 4 | 16 |
| `superato_salvato` | 5 | 0 |
| `obsolescenza` | 1 | 1 |
| `non_determinabile` | 6 | 5 |
| `ok` | 25 | 24 |
| Commi aggiudicati | 57 | 65 |

- **Statali, errori:** refuso 2, 6, 18, 41, 44, 87, 92, 97, 135, 141 (141 solo sul testo: la pagina di Normattiva è troncata prima del comma 840); rinvio abrogato 17, 102, 118; rinvio sbagliato 33, 65, 70. Nel comma 41 c'è anche un rinvio a un articolo abrogato: non ho controllato se ha una clausola di corrispondenza, e il comma conta come errore in ogni caso.
- **Regionali, errori:** refuso 8, 11, 15, 17, 63, 76, 78, 80, 88, 106, 121; rinvio abrogato 58, 127, 161, 194; rinvio sbagliato 129, 188; data 26; numerazione 163. Sul solo testo: 15, 63, 80, 88, 106, 121, 129. Per tutti e sette la fonte non ha risposto o non portava al comma: timeout (15, 106), HTTP 403 (121), pagina della GU che si legge solo con script (80, 88, 129), link all'archivio generale (63). Per 88, 106, 121 e 129 il motivo si appoggia anche all'accordo con le letture originali.
- **`non_determinabile`.** Statali: 9 («CEPE» senza il testo originale della Gazzetta), 84 (la pagina dell'art. 182-bis del r.d. 267/1942 mostra solo il preambolo), 112 (non ho controllato se il CAD o il d.lgs. 42/2005 hanno una clausola di corrispondenza per l'art. 15 della l. 59/1997), 131 e 169 (pagine di Normattiva troncate nelle leggi di bilancio), 147 (atto UE). Regionali: 38 (sito del Veneto, HTTP 403), 39 (sito dell'Abruzzo non raggiungibile), 46 (nessuna fonte decide se la data è voluta), 177 (certificato del sito delle Marche non valido; non l'ho aggirato), 192 (vedi sotto).
- **Casi da guardare.** Statale 65: il testo cita «articoli 128-quater … 128-sexies» senza l'atto; le istruzioni chiamano `rinvio_sbagliato` un rinvio incompleto, anche se il senso (TUB) è chiaro. Nessuna delle due letture originali l'aveva segnato. Regionale 161: i lettori proponevano `superato_salvato`, ma l'articolo che abroga non ha una clausola di corrispondenza, quindi resta `rinvio_abrogato`. Regionale 192: rinvia all'art. 69 del d.lgs. 163/2006, abrogato nel 2016; l'art. 226, c. 5, del d.lgs. 36/2023 riferisce al nuovo codice i richiami al d.lgs. 50/2016 «o al codice dei contratti pubblici vigente» al 1° luglio 2023, e non ho deciso se copre anche un richiamo esplicito al codice del 2006.

### Quanti errori trova ciascun lettore

| Lettore | Statali: trovati su 16 (su 15 confermati su una fonte) | Statali: segnalati e confermati | Regionali: trovati su 19 (su 12) | Regionali: segnalati e confermati |
|---|---|---|---|---|
| Lettura 1 | 8 (7) | 8 su 14 | 6 (2) | 6 su 7 |
| Lettura 2 | 6 (5) | 6 su 10 | 11 (6) | 11 su 12 |
| Astra | 12 (11) | 12 su 16 | 14 (8) | 14 su 23 |
| GLM 5.4 | 8 (7) | 8 su 13 | 10 (6) | 10 su 20 |
| Grok 4.7 | 11 (10) | 11 su 23 | 15 (9) | 15 su 39 |
| Gemini Neon | 16 (15) | 16 su 25 | 16 (10) | 16 su 22 |

Questi numeri dipendono dall'aggiudicazione: un errore che nessuno ha segnalato non c'è, e l'aggiudicatore ha letto le note dei lettori. Per le letture originali regionali «6 su 7» e «11 su 12» comprendono casi decisi sul solo testo: contando solo gli errori confermati su una fonte, trovano 2 e 6 errori su 12.

## Stima

Il metodo è quello pubblicato, copiato in `scripts/misura.py`, con z = 1,96:

- **Stato** (`scripts/copertura.py`). Wilson al 95% sulla quota del campione, applicato a 52.541 commi con rinvii e testo consolidato; sugli altri 64.207 commi (solo testo originale) gli estremi sono moltiplicati per 0,5 e 1,5, un'ipotesi del metodo pubblicato e non una misura.
- **Regioni** (`scripts/scrivi_risultati.py`, che sostituisce la stima regionale scritta da `copertura.py`). Wilson arrotondato a 4 cifre, applicato a 232.629 commi con rinvii per 128/200, poi per 24.869/20.271 per le leggi vigenti non lette.

Con 11/200 e 12/200 lo script riproduce esattamente i numeri di `risultati/copertura.json`.

| | Pubblicata (11 e 12 su 200) | Errori confermati su una fonte (15 e 12) | Compresi i casi sul solo testo (16 e 19) |
|---|---|---|---|
| Statale | 6.421 (2.623-14.258) | 8.757 (3.892-17.869) | 9.340 (4.219-18.754) |
| Regionale | 10.959 (6.338-18.612) | 10.959 (6.338-18.612) | 17.352 (11.270-26.230) |
| Totale | 17.380 (8.961-32.870) | 19.716 (10.230-36.481) | 26.692 (15.489-44.984) |

Come leggere questi numeri:

- Gli intervalli coprono l'incertezza del campione e, per lo Stato, l'ipotesi 0,5-1,5 sui commi con solo testo originale. Non coprono gli errori dell'aggiudicazione.
- Un errore che nessuno dei sei lettori ha visto non entra nel conto; un verdetto sbagliato dell'aggiudicatore può invece alzarlo o abbassarlo.
- Gli 11 commi `non_determinabile` contano come commi senza errore. Anche i commi segnati solo come `superato_salvato` o `obsolescenza`, non aggiudicati, contano come senza errore.
- Tra gli errori regionali, 76 e 188 sono in atti che `campione/regioni_200.json` segna come abrogati; il 76 era già tra gli errori della lettura 2. La stima li applica comunque ai commi in vigore.

## Domande per il progetto

1. Il conteggio statale 11/200: va bene usare la definizione di `istruzioni_lettore.md`, che dà 14 e 10 per le due letture?
2. Licenza dei dati in `contributi/`.

## File

- `scripts/`: `prepara.py` (prompt), `esegui.sh` e `esegui_tutti.sh` (letture), `misura.py` (indicatori e stima), `lista_aggiudicazione.py`.
- `risposte/<lettore>/`: le risposte grezze, una per messaggio; `risposte/tempi.tsv`.
- `risposte_prova/`: le risposte della prova pilota scartata.
- `log/`: i messaggi di GLM 5.4 fermati dal limite di token.
- `aggiudicazione.tsv`: un verdetto per ognuno dei 122 commi, con evidenza, fonte, estratto e motivo.
- `misure.json`: tutti i numeri di questo report.

Per rifare i numeri: `python3 contributi/lettura_indipendente/scripts/misura.py .` dalla radice del repository.
