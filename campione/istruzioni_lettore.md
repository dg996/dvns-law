# Istruzioni per il lettore

**Nota.** Queste istruzioni sono una ricostruzione scritta il 9 dicembre 2026. Il testo originale consegnato a chi ha fatto le nostre due letture non è stato conservato alla lettera: qui ci sono il compito, le categorie e il formato che si ricavano dai risultati ([lettura_doppia.json](../risultati/lettura_doppia.json), [lettura_doppia_regioni.json](../risultati/lettura_doppia_regioni.json)) e dagli script. Le nostre letture hanno usato nomi di categoria un po' diversi tra loro; sotto trovi un'unica tavola, in cui ogni categoria elenca i nomi usati nei risultati.

## Compito

Per ciascun comma del campione ([stato_200](stato_200.json), [regioni_200](regioni_200.json)):

1. Leggi il testo del comma, per intero (`testo_completo` per i commi statali, `testo_esteso` o `testo_mostrato` per i regionali).
2. Individua i rinvii ad altri atti o articoli ("articolo 21 del decreto legislativo n. 261 del 1999", "legge regionale 17 marzo 1979, n. 37").
3. Per ogni rinvio controlla che sia corretto: l'atto citato esiste con quel numero e quella data, l'articolo e il comma citati esistono e riguardano la materia di cui parla il comma, l'atto o l'articolo citato è ancora in vigore all'8 dicembre 2026. Per gli atti statali usa Normattiva (link nel file); per le Regioni usa la fonte indicata nel file.
4. Leggi anche il resto del testo del comma: refusi (parole ripetute, lettere in più, sillabazione rimasta, punteggiatura sbagliata), date impossibili, riferimenti incompleti.
5. Assegna al comma un solo esito, il più grave che trovi.

Non servono altre fonti oltre al comma, all'atto citato e all'atto che lo ha abrogato. Se una verifica non è possibile (pagina non leggibile, atto non nel corpus), scrivi `da_verificare` e non indovinare.

Per restare indipendente: non guardare `risultati/lettura_doppia*.json` e `risultati/errori.json` prima di aver finito, e leggi in ordine casuale (le nostre seconde letture sono state fatte in ordine mescolato).

## Categorie di esito

| Esito | Quando | Nomi usati nei nostri risultati |
|---|---|---|
| `ok` | Nessun problema. | `ok`, `ok_storico`, `ok_voluto` |
| `rinvio_abrogato` | Il rinvio punta a un articolo abrogato, o a un atto abrogato, e non c'è una clausola di corrispondenza che lo faccia valere per le norme nuove. | `rinvio_abrogato`, `rinvio_abrogato_atto`, `abrogato`, `conferma_errore`, `conferma_errore_atto` |
| `superato_salvato` | Il rinvio è a una norma abrogata, ma l'atto che l'ha abrogata dice che i rinvii valgono per le disposizioni nuove. Il rinvio è superato, non rotto. | `rinvio_superato_salvato`, `superato_salvato` |
| `rinvio_sbagliato` | Il rinvio punta a un articolo o comma che non esiste, o che non riguarda quella materia (per esempio dopo una rinumerazione), o è incompleto ("decreto legislativo." senza estremi). | `rinvio_sbagliato`, `rinvio_impreciso`, `errore_di_rinvio`, `nuovo_errore`, `errore` |
| `errore_data` | La data o il numero dell'atto citato non corrispondono all'atto (per esempio "31 ottobre" per una legge del 31 maggio) o la data non esiste. | `errore_data` |
| `refuso` | Parola ripetuta, lettera sbagliata o in più, sillabazione rimasta nel testo, trattino o punto spuri. | `refuso`, `refuso_tipografico`, `refuso_redazionale`, `nuovo_errore_refuso` |
| `obsolescenza` | Il testo cita una figura, un ente o un termine ormai superato (per esempio un concessionario che non esiste più). Non è un errore di rinvio. | `obsolescenza` |
| `numerazione` | Numerazione irregolare (articoli ripetuti o saltati) o numerazione ammessa da una nota ufficiale. | `numerazione` |
| `errore_banca_dati` | Il testo che vedi nel file è diverso dal testo di legge perché la banca dati ha un errore (testo mal trascritto, stato sbagliato). Il difetto non è nella legge. | `errore_banca_dati`, `stato_errato_banca_dati`, `rumore_dati`, `falso_positivo_dati` |
| `da_verificare` | Non riesci a decidere con le fonti a disposizione. | `da_verificare`, `dubbio`, `sospetto_abrogato` |

Nella stima pubblicata contano come errore i rinvii a norme abrogate senza clausola di corrispondenza, i rinvii sbagliati, le date errate, i refusi e la numerazione irregolare ammessa da una nota ufficiale. Non contano `superato_salvato`, `obsolescenza`, gli errori della banca dati e `ok`; i casi `da_verificare` si decidono uno a uno. Se segnali un comma in più categorie, indica la principale e scrivi le altre nella nota.

## Formato della risposta

Un file TSV con una riga per ogni comma che non è `ok` (i commi `ok` si possono omettere), tre colonne e intestazione:

```
n	esito	nota
```

- `n`: il numero del comma come nel file del campione.
- `esito`: uno dei nomi della prima colonna della tavola.
- `nota`: una riga con ciò che hai trovato, scritto in modo da poterlo verificare: la frase o le parole sbagliate tra virgolette, l'atto o l'articolo citato, e dove sta il riscontro (link o riferimento all'atto abrogante).

Esempi, dal formato dei nostri risultati:

```
n	esito	nota
97	refuso	"succes- sive": sillabazione rimasta nel testo
118	rinvio_abrogato	articolo di un decreto legislativo del 1997 abrogato da un decreto successivo
141	refuso	"All'articolo-2-bis": trattino spurio
```

Per confrontare le due letture si usano questi indicatori: accordo sui 200 commi (ogni comma è "con errore" o "senza errore") e coefficiente kappa di Cohen. Se vuoi usarli, va bene anche un file con tutti i 200 commi.
