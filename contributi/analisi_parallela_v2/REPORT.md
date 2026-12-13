# DVNS Law v2: verifica completa (3.034 teoremi) e scansione dei 116.748 commi

Data di riferimento 8 dicembre 2026. Repository dg996/dvns-law a 0c65246. Le citazioni sono state controllate sulle pagine Normattiva dei singoli articoli nella versione vigente all'8 dicembre 2026 (parametro `vig=2026-12-08`). Le date degli atti sono lette dal titolo della pagina, non dal solo esito della richiesta, perché Normattiva risolve anche gli URN con data sbagliata verso l'atto reale. Circa 6.000 pagine consultate; una sola (d.P.R. 395/1992, art. 2) non è stata scaricata per timeout e resta `non verificabile` dove serve. Gli script di verifica non fanno parte di questa PR: ogni riga del file `audit_3034_completo.tsv` riporta il link Normattiva della pagina controllata, per ripetere il controllo a mano. Solo Lean 4.36.0.

## Parte A. Tutti i 3.034 teoremi (`audit_3034_completo.tsv`)

| File | Teoremi | Confermati | Falsi positivi | Condizionati da clausola | Dubbi | Non trovati nel vigente o superati | Non verificabili |
|---|---:|---:|---:|---:|---:|---:|---:|
| Rinvii | 2.177 | 1.751 | 0 | 290 | 111 | 25 | 0 |
| Date | 750 | 596 | 0 | 0 | 0 | 154 | 0 |
| Atti | 11 | 6 | 0 | 0 | 0 | 3 | 2 |
| Inesistenti | 47 | 13 | 31 | 0 | 3 | 0 | 0 |
| Ripetute | 49 | 30 | 1 | 0 | 0 | 12 | 6 |
| Totale | 3.034 | 2.396 | 32 | 290 | 114 | 194 | 8 |

Rinvii:
- Condizionati 290: d.lgs. 36/2023 art. 226 c. 5 (149), d.lgs. 101/2018 art. 22 c. 6 "in quanto compatibili" (69), d.lgs. 184/2025 art. 25 c. 3 (38), d.lgs. 101/2020 clausole di ambito ristretto (34). Fra i 20 atti abroganti più frequenti non ci sono altre clausole generali (nessuna per d.lgs. 163/2006 nel d.lgs. 50/2016, nessuna per legge 15/1968 nel d.P.R. 445/2000).
- Dubbi 111: 65 la pagina del bersaglio non mostra la nota di abrogazione in testa, 32 termine esplicito passato nel comma, 14 marcatore storico o delega.
- Issue #16 su tutti: 2.175 teoremi con data confrontabile, tutti diversi dal primo giorno della versione Normattiva con la nota; mediana 49 giorni, 11 casi con data effettiva anteriore, 222 oltre un anno. Nessuna abrogazione efficace dopo il 2026-12-08.
- Date impossibili: 23 teoremi usano una data di abrogazione anteriore alla data dell'atto citato. Esempi: legge 6 febbraio 1992, n. 180 con data 19670105 (10 teoremi, abrogazione in vigore dal 1-1-2019); d.lgs. 268/1992 con 19720831 (2); 5 teoremi con 19920430 per un atto del 2002-01-18.

Date: 596 confermate con titolo della pagina dell'atto vero; 154 citazioni non sono più nel testo vigente (146 da commi letti nel testo originale): l'errore c'era alla pubblicazione ma il vigente al 2026-12-08 non lo contiene o la pagina e divisa. 0 casi in cui l URN con la data citata porta a un atto con quella data e quel numero.

Atti, Inesistenti, Ripetute: come nell'audit precedente (31 falsi positivi per legge di conversione, 1 ripetuta voluta).

## Parte B. Scansione dei 116.748 commi

| Classe | Candidati | Verificati su Normattiva | Confermati |
|---|---:|---|---:|
| Rinvii interni espliciti ("articolo N del presente decreto/legge/codice") | 2.906 (1.220 verso articoli senza commi nel corpus) | 1.220 pagine bersaglio: 484 in vigore, 699 non trovati (Normattiva torna all'art. 1, da verificare sull'originale), 37 abrogati | 15 rinvii interni ad articoli abrogati presenti nel vigente (4 non più nel vigente, 18 citanti non scaricati) |
| Numero o data che non corrispondono, fuori da Date.lean e Atti.lean | 168 (121 data, 47 numero) | 135 non modificativi | 52 coerenti con l'atto collegato, di cui 12 con tipo di atto coerente (certi); 40 falsi positivi perché esiste un atto con il numero citato; 41 non più nel vigente |
| Rinvii circolari fra articoli (operativi) | 82 cicli di 2, 192 di 3 | 25 cicli di 2 | 20 cicli presenti nel vigente (strutturali, non errori per se) |
| Termini anteriori alla pubblicazione | 278 | 244 dopo esclusione di proroghe e sanatorie | 197 presenti nel vigente: candidati, non errori certi (molti sono condizioni retroattive, serve lettura come in #3) |

Esempi confermati:
- d.P.R. 290/2001, art. 24: rinvia all'art. 26 "del presente regolamento", abrogato dal d.lgs. 150/2012 (dal 14-9-2012); il testo dell'art. 24 è in vigore dal 26-11-2015.
- legge 183/2011, art. 14 rinvia all'art. 7 del medesimo decreto, abrogato dal d.l. 1/2012.
- legge 36/2001, art. 4, c. 2: "decreto legislativo 29 agosto 1997, n. 281"; l'atto è del 28 agosto 1997.
- ciclo: d.lgs. 267/2000 art. 154 e d.lgs. 118/2011 art. 3-bis si richiamano a vicenda.

## Parte C. Lean

ProposteV2.lean: 24 teoremi, compilazione con `lake env lean` senza errori e senza prove incomplete; `#print axioms` mostra al più propext, Classical.choice e Quot.sound. Nuovi esempi reali: ciclo_reale_tuel_154_dlgs118_3bis (affianca il ciclo sintetico con un caso reale), dpr290_art24_rinvia_26_abrogato, dpr290_art24_rotto_dopo_riscrittura, l36_2001_data_errata.

## Issue

| Issue | Esito |
|---|---|
| #19 | Integrata: 149 teoremi di Rinvii.lean coperti dalla clausola di corrispondenza dell'art. 226 c. 5 del d.lgs. 36/2023. Il filtro v2 gestisce solo il plurale "si intendono" e il pattern con il punto di "n." non funziona. |
| #16 | Integrata: differenza fra data della nota e data di efficacia su 2.175 teoremi, mediana 49 giorni, 23 date impossibili. Formalizzata in `esitoAlV3`. |
| #9 | Parzialmente integrata: punti 2 e 3 coperti su tutto il corpus (32 dubbi per termine passato, 15 rinvii interni ad articoli abrogati); resta il punto 4 (2027). Resta aperta. |
| #12 | Parzialmente integrata: classe 1 scansionata (12 certi, 52 coerenti), classe 2 (atti UE) non coperta. Resta aperta. |
| #11 | Fuori perimetro. |

Il codice Lean è in `ProposteV2.lean` (stessa cartella).
