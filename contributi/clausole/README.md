# Clausole di corrispondenza (issue #9, punto 1)

Quando un atto abroga una norma, a volte stabilisce che i rinvii alla norma abrogata valgono per le disposizioni che la sostituiscono. Un rinvio coperto da una clausola di questo tipo è superato e non va corretto.

`clausole.tsv` elenca i 159 rinvii indicati nella issue #9 (124 statali in vigore, 35 regionali) con la clausola dell'atto abrogante e l'esito.

| Esito | Rinvii | Effetto in `risultati/` |
|---|---:|---|
| `salvato_da_clausola` | 103 (68 statali, 35 regionali) | `classe_storica` diventa `salvato_da_clausola`; il rinvio resta pubblicato ma non conta tra quelli da correggere |
| `condizione_non_controllata` | 7 | resta `probabile`; la condizione è scritta nella colonna `nota` |
| `da_verificare` | 44 | nessuno; sono errori già certi per cui le condizioni della clausola non sono state ancora controllate |
| `non_applicato` | 5 | nessuno; 2 sono superati e 3 restano probabili secondo `contributi/verifica_probabili` |

Fonti: la tabella della issue #9 (verifica su Normattiva del 10 dicembre 2026) e la rilettura delle clausole nel commento di hamen del 10 dicembre 2026. La clausola del d.lgs. 193/2007 è all'art. 5, comma 4.

Le modifiche a `risultati/` sono fatte da `scripts/applica_verifiche.py`. Nello stesso aggiornamento `scripts/classify_storico.py` riconosce anche «richiamo» nelle clausole, che è la forma usata dall'art. 25 del d.lgs. 184/2025. La regola entra nei risultati quando si rigenerano i dati dal corpus.
