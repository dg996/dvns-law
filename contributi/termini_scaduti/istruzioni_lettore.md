# Istruzioni per il lettore: termini già scaduti alla pubblicazione (issue #3)

Il programma ha segnalato 17 frasi di atti statali in vigore che fissano un termine («entro il …») con una
data che precede la pubblicazione dell'atto in Gazzetta Ufficiale. Per ogni caso ricevi:

- l'intestazione della pagina Normattiva dell'atto (titolo, Gazzetta Ufficiale, entrata in vigore, eventuale
  legge di conversione);
- il testo vigente dell'articolo, con le note redazionali di Normattiva, così come è sulla pagina;
- la frase segnalata e la data del termine trovata dal programma.

La domanda è una sola: **la frase, quando è entrata nell'ordinamento, chiedeva di fare qualcosa entro una data
già passata?**

## Cosa rispondere per ogni caso

- `termine`: la data del termine nella frase, nel formato AAAA-MM-GG.
- `pubblicazione`: la data della Gazzetta Ufficiale dell'atto, AAAA-MM-GG, come la leggi nell'intestazione.
- `obbligo_futuro`: `si` se la frase chiede a qualcuno di fare qualcosa entro il termine (presentare,
  trasmettere, provvedere, versare, approvare…); `no` se la frase descrive un fatto passato o usa la data come
  condizione o riferimento (per esempio «coloro che hanno omesso di presentare entro il …», «i versamenti
  effettuati entro il …»).
- `origine`: da dove viene la frase, secondo la pagina:
  - `questo_atto`: la frase è nel testo originario di questo atto;
  - `decreto_convertito`: l'atto è una legge di conversione e la frase viene dal decreto-legge convertito
    (pubblicato prima della legge);
  - `modifica_successiva`: le note dicono che la frase è stata inserita o modificata da un atto successivo;
  - `non_visibile`: la pagina non basta per dirlo.
- `verdetto`:
  - `errore`: `obbligo_futuro` = `si` e il termine era già passato quando la frase è stata pubblicata per
    la prima volta (per `questo_atto`, la data della Gazzetta di questo atto);
  - `non_errore`: `obbligo_futuro` = `no`, oppure la frase è stata pubblicata per la prima volta prima del
    termine (per esempio nel decreto-legge poi convertito);
  - `non_decidibile`: la pagina non basta per decidere. Scrivi nella nota cosa manca.
- `citazione`: le parole esatte del testo su cui basi il verdetto (al massimo 40 parole, copiate dal testo
  che ricevi, non riscritte).
- `nota`: una frase in italiano che spiega il verdetto.

Un decreto-legge che riprende un decreto-legge precedente non convertito («reiterazione») non si vede dalla
pagina dell'articolo: se lo sospetti, dillo nella nota, ma decidi con le date che hai.

## Condizioni di questa lettura

- Hai solo il testo di questo messaggio. Non hai accesso a internet, a file o a strumenti: non provare a usarli.
- Data di riferimento: 8 dicembre 2026.
- Rispondi SOLO con il file TSV, senza altro testo prima o dopo e senza blocchi di codice. Intestazione:
  `n	termine	pubblicazione	obbligo_futuro	origine	verdetto	citazione	nota`, poi UNA riga per OGNI caso,
  con il numero `n` scritto accanto al caso.
- Separa le colonne con un carattere di tabulazione. Non usare tabulazioni o a capo dentro i campi.
