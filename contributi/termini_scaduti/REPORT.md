# Termini già scaduti alla pubblicazione: lettura caso per caso (issue #3)

Un esperimento, non un parere legale. È una proposta per `contributi/verifica_probabili/verifica.csv`: `risultati/` non cambia.

## In breve

- I 17 errori `termine_scaduto_alla_pubblicazione` confermati nel testo vigente sono stati letti uno per uno da quattro modelli, con il solo testo del prompt.
- 8 passano a «certo»: la frase chiede di fare qualcosa entro una data già passata quando è stata pubblicata per la prima volta.
- 5 sono `non_errore`: la data non fissa un adempimento, oppure la frase era già in un testo pubblicato prima del termine.
- 4 sono decreti-legge che riprendono un decreto-legge decaduto, pubblicato prima del termine (`reiterazione_possibile`). Normattiva non mostra il testo dei decreti decaduti, quindi restano «probabili».
- Con questa lettura `verifica_probabili` propone 549 «certo», 44 «probabili» e 11 «superati» (prima 541, 52 e 11).

## Come è stata fatta

1. `scripts/prepara.py` prende le 17 righe da `verifica_probabili/verifica.csv` e le pagine Normattiva già in cache (`scarica.py`): nessuna richiesta nuova per la lettura. Per ogni caso il prompt ha l'intestazione della pagina (titolo, Gazzetta, note di conversione), il testo vigente dell'articolo con le note redazionali, la frase segnalata e la data trovata dal programma.
2. Le istruzioni sono in [`istruzioni_lettore.md`](istruzioni_lettore.md), uguali per tutti. La regola: `errore` se la frase chiede di fare qualcosa entro il termine e il termine era già passato quando la frase è stata pubblicata per la prima volta.
3. Ogni lettore riceve i 17 casi in un ordine casuale suo (semi fissi in `prepara.py`), in due messaggi, perché `agy` accetta un prompt di al massimo 122.880 byte.
4. I lettori: Astra (`gpt-6-astra` con Codex, sforzo medio), GLM 5.4 (`zai/glm-5.4` con pi), Grok 4.7 (`xai/grok-4.7` con pi, ragionamento medio), Gemini Neon (`gemini-4-neon-high` con agy). `scripts/esegui.sh` è una copia dell'esecutore di `contributi/lettura_indipendente/`, senza `--ephemeral` e `--no-session`, perché i log locali servono per contare i token. GLM 5.4 e Grok 4.7 girano con `--no-tools` e `--offline`; per Astra e Gemini Neon il divieto di usare strumenti e rete sta nella sandbox e nel prompt, come in `lettura_indipendente`.
5. `scripts/aggiudica.py` mette insieme le risposte e scrive [`lettura_termini.tsv`](lettura_termini.tsv). Un caso è `errore` solo se i quattro dicono `errore`, con `obbligo_futuro` = `si` e senza indicare come origine un decreto convertito, e se la data del termine precede la data della Gazzetta letta sulla pagina; `non_errore` solo se i quattro dicono `non_errore`; gli altri sono `discorde`. Una risposta mancante, un valore fuori elenco, una data non in formato AAAA-MM-GG o un file di controllo mancante fermano lo script. `componi.py` rifiuta una riga «errore» senza le quattro letture «errore» o il controllo sul testo precedente.
6. Due controlli dopo la lettura, con 10 pagine `/uri-res/` in più (una ogni 10 secondi, elenco in [`controlli/url_reiterazione.txt`](controlli/url_reiterazione.txt)):
   - **Reiterazione.** I 4 casi `errore` che vengono da un decreto-legge hanno una legge di conversione che, all'art. 1, comma 2, fa salvi gli effetti di decreti-legge precedenti non convertiti, sulla stessa materia e pubblicati prima del termine. Per ogni caso si è letto il decreto della catena più vicino al termine e pubblicato prima: la pagina dell'articolo con lo stesso numero dice solo «DECRETO DECADUTO; I SUOI EFFETTI SONO STATI FATTI SALVI DALLA L. …»: il testo non c'è. La frase poteva essere già lì prima del termine, quindi questi casi diventano `reiterazione_possibile` ([`controlli/reiterazione.tsv`](controlli/reiterazione.tsv)). Gli altri casi `errore` sono decreti ministeriali, D.P.C.M., un decreto legislativo e una legge: atti che non si reiterano.
   - **Testo precedente.** I 2 casi `discorde` mancavano del testo precedente: la pagina con `!vig=` a una data anteriore lo mostra. Le note sono in [`controlli/testo_precedente.tsv`](controlli/testo_precedente.tsv) e nella colonna `controllo` di `lettura_termini.tsv`. Lo script non accetta questo file per un caso su cui i quattro lettori sono d'accordo, né un id che è anche in `reiterazione.tsv`.

## Risultati

| id | atto | termine | data dell'atto | Gazzetta | esito | gruppo |
|---|---|---|---|---|---|---|
| E00774 | D.M. 7 febbraio 2006, n. 112, art. 3 | 2006-02-28 | 2006-02-07 | 2006-03-22 | errore | tra atto e Gazzetta |
| E00775 | D.M. 1 settembre 1992, n. 465, art. 2 | 1992-10-20 | 1992-09-01 | 1992-12-01 | errore | tra atto e Gazzetta |
| E00780 | D.P.C.M. 5 giugno 1992, n. 473, art. 3 | 1992-09-30 | 1992-06-05 | 1992-12-05 | errore | tra atto e Gazzetta |
| E00785 | D.M. 20 luglio 1987, n. 345 | 1987-07-30 | 1987-07-20 | 1987-08-24 | errore | tra atto e Gazzetta |
| E00790 | D.P.C.M. 30 dicembre 2020, n. 196, art. 3 | 2021-04-01 | 2020-12-30 | 2021-11-17 | errore | tra atto e Gazzetta |
| E00791 | D.M. 12 novembre 2019, n. 144, art. 4 | 2019-12-10 | 2019-11-12 | 2019-12-16 | errore | tra atto e Gazzetta |
| E00793 | d.lgs. 7 dicembre 1993, n. 517, art. 13 | 1993-08-30 | 1993-12-07 | 1993-12-15 | errore (testo precedente) | prima dell'atto |
| E00797 | L. 5 gennaio 1994, n. 37, art. 6 | 1993-12-30 | 1994-01-05 | 1994-01-19 | errore | prima dell'atto |
| E00776 | D.L. 23 settembre 1994, n. 547, art. 3 | 1994-06-30 | 1994-09-23 | 1994-09-24 | reiterazione_possibile | prima dell'atto |
| E00781 | D.L. 8 febbraio 1995, n. 32, art. 9 | 1994-07-31 | 1995-02-08 | 1995-02-09 | reiterazione_possibile | prima dell'atto |
| E00782 | D.L. 8 febbraio 1995, n. 32, art. 10 | 1994-12-31 | 1995-02-08 | 1995-02-09 | reiterazione_possibile | prima dell'atto |
| E00794 | D.L. 1 ottobre 1996, n. 510, art. 4 | 1995-09-15 | 1996-10-01 | 1996-10-02 | reiterazione_possibile | prima dell'atto |
| E00773 | L. 26 luglio 1988, n. 291, art. 1 (conversione del D.L. 173/1988) | 1988-06-30 | 1988-07-26 | 1988-07-27 | non_errore (testo precedente) | prima dell'atto |
| E00777 | D.L. 27 aprile 1990, n. 90, art. 13 | 1990-02-28 | 1990-04-27 | 1990-04-30 | non_errore | prima dell'atto |
| E00778 | L. 13 ottobre 1951, n. 1086 | 1951-10-10 | 1951-10-13 | 1951-10-22 | non_errore | prima dell'atto |
| E00779 | D.L. 1 luglio 1977, n. 351 | 1977-06-30 | 1977-07-01 | 1977-07-02 | non_errore | prima dell'atto |
| E00786 | d.lgs. 14 maggio 2019, n. 57, art. 48 | 2019-06-16 | 2019-05-14 | 2019-06-25 | non_errore | tra atto e Gazzetta |

Il titolo completo di ogni atto e il link alla pagina letta sono in `lettura_termini.tsv`.

**Gruppo.** `termine_prima_dell_atto`: il termine precede anche la data dell'atto. `termine_tra_atto_e_gazzetta`: l'atto è anteriore al termine e la Gazzetta è successiva. Il gruppo non cambia l'esito; serve per la domanda 1.

**I 5 `non_errore`.**
- E00777, E00778, E00779, E00786: per i quattro lettori la data non fissa un adempimento. Individua provvedimenti già adottati (E00777), chi aveva già omesso una dichiarazione (E00778), il termine ordinario di chi chiede l'esonero dalle sanzioni (E00779) o i progetti a cui si applica ancora la direttiva precedente (E00786).
- E00773: l'art. 8 è sostituito dalla legge di conversione, pubblicata dopo il termine. Il testo originario del D.L. 30 maggio 1988, n. 173, in vigore dal 31 maggio 1988, ha già la stessa frase con lo stesso termine.

**E00793.** Tre lettori dicono `errore`, Gemini Neon `non_decidibile` perché manca il testo precedente del comma 10 dell'art. 11 del d.lgs. 502/1992. Quel testo diceva «entro il 30 giugno 1993» per i contributi del «primo trimestre 1993». Il termine del 30 agosto 1993 arriva solo con il d.lgs. 517/1993, pubblicato il 15 dicembre 1993.

## Domande per chi mantiene il progetto

1. **Termine tra atto e Gazzetta.** In 6 degli 8 errori l'atto è firmato prima del termine e pubblicato dopo (E00790: Gazzetta del 17 novembre 2021, termine del 1 aprile 2021). La frase in Gazzetta chiede comunque di fare qualcosa entro una data già passata. È l'errore che la classe vuole contare, o la classe vale solo per il gruppo `termine_prima_dell_atto`?
2. **Reiterazione.** I 4 casi `reiterazione_possibile` si possono decidere solo con il testo dei decreti decaduti nella Serie Generale della Gazzetta Ufficiale: `FONTI.md` ha la Gazzetta Ufficiale solo per la 3ª Serie Speciale (Regioni). Restano «probabili», o si aggiunge quella fonte?
3. **Falsi positivi del filtro.** 4 dei 5 `non_errore` usano la data come condizione o riferimento («avendo omesso di presentare entro il …», «provvedimenti adottati entro il …»). Ha senso segnalarlo a parte per `mech_filter.py`?

## Limiti

- La lettura è di modelli, non di persone. Il controllo sulle date di `aggiudica.py` e i due controlli su Normattiva riducono gli errori, ma non li tolgono.
- Per la reiterazione si è controllato solo il decreto della catena più vicino al termine, all'articolo con lo stesso numero. Il titolo coincide per E00776, E00781 e E00782; per E00794 la materia è la stessa, il titolo no. Il testo del decreto decaduto non c'è.

## Consumo

Token esatti della lettura, dai log locali delle quattro CLI (`llm-ledger`): 346.403 in tutto.

| lettore | token |
|---|---|
| Gemini Neon | 116.946 |
| Astra | 94.370 |
| GLM 5.4 | 72.311 |
| Grok 4.7 | 62.776 |

I tempi di ogni blocco sono in `risposte/tempi.tsv`.

## File

- `istruzioni_lettore.md`: le istruzioni dei lettori.
- `lettura_termini.tsv`: una riga per caso, con i quattro verdetti, le origini, le note dei lettori e il controllo.
- `lavoro/ordine.json`: l'ordine dei casi per ogni lettore e i dati di ogni caso. I prompt (`lavoro/*.prompt.txt`) non sono nel repository: `prepara.py` li rifà uguali.
- `risposte/<lettore>/*.tsv`: le risposte, così come sono arrivate.
- `controlli/`: `url_reiterazione.txt` (l'elenco delle pagine scaricate in più, che restano nella cache locale), `reiterazione.tsv` e `testo_precedente.tsv`.
- `scripts/`: `prepara.py`, `esegui.sh`, `esegui_tutti.sh`, `aggiudica.py`, `test_termini.py`.

## Come rifarlo

```sh
python3 contributi/verifica_probabili/scripts/scarica.py contributi/termini_scaduti/controlli/url_reiterazione.txt
python3 contributi/termini_scaduti/scripts/prepara.py . contributi/termini_scaduti/lavoro
contributi/termini_scaduti/scripts/esegui_tutti.sh contributi/termini_scaduti/lavoro contributi/termini_scaduti/risposte
python3 contributi/termini_scaduti/scripts/aggiudica.py contributi/termini_scaduti/lavoro contributi/termini_scaduti/risposte \
  contributi/termini_scaduti/lettura_termini.tsv contributi/termini_scaduti/controlli/reiterazione.tsv \
  contributi/termini_scaduti/controlli/testo_precedente.tsv
python3 contributi/verifica_probabili/scripts/componi.py .
python3 -m unittest discover -s contributi/termini_scaduti/scripts -p 'test_*.py'
```

`prepara.py` legge le pagine dalla cache: servono prima le pagine di `verifica_probabili` (`elenca_url.py` e `scarica.py`, vedi il suo `REPORT.md`).
