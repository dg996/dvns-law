# Metodo e risultati in dettaglio

Questo documento descrive in dettaglio il metodo, i risultati e i limiti di **DVNS Law**. Il riassunto è nel [README](README.md). Data di riferimento: 8 dicembre 2026. È un esperimento: i numeri vengono da controlli automatici e da letture a campione e possono contenere errori.

## Metodo

1. **Corpus.** Tutti gli atti statali di Normattiva dal 1861 (testo vigente, e per gli abrogati il testo del giorno prima dell'abrogazione) e 46.919 atti di 24 fonti regionali ufficiali.
2. **Rinvii.** Un parser per fonte trova i rinvii ("articolo 13 del decreto legislativo 30 giugno 2003, n. 196") e li risolve sull'atto citato, con articolo e comma.
3. **Regole in Lean.** Tre moduli:
   - [Model.lean](DvnsLean/Model.lean): un rinvio deve puntare a una disposizione che esiste ed è in vigore;
   - [Storico.lean](DvnsLean/Storico.lean): la stessa regola in un giorno preciso, con le date di abrogazione (`esitoAl`, `natoRotto`, `rottoInVita`);
   - [Testo.lean](DvnsLean/Testo.lean): una data citata deve esistere nel calendario (`dataValida`), due parole o due coppie uguali di seguito sono un refuso (`ripetute`, `coppieRipetute`), un termine già passato alla pubblicazione non si può rispettare (`scadutoAllaPubblicazione`).
4. **Un teorema per errore.** [DvnsLean/Reperti/](DvnsLean/Reperti) contiene 1.658 teoremi, uno per errore pubblicato, chiusi da `decide +kernel`. `lake build DvnsLeanReperti` li verifica tutti. Un caso che Lean rifiuta non si pubblica: è successo con "bail-in in", che non è una parola ripetuta.
5. **Verifica sul testo ufficiale.** Per ogni errore abbiamo ricontrollato la frase sul testo ufficiale: 1.103 sulle pagine pubbliche di Normattiva o delle Regioni, 540 sulla copia del testo ufficiale pubblicata dalla banca dati regionale (testo ufficiale pubblicato dalla banca dati regionale), 15 a mano. Per i rinvii regionali la norma citata è confermata abrogata su Normattiva in tutti i 446 casi.
6. **Lettura a mano.** In questo giro abbiamo letto a mano 238 reperti per misurare la precisione di ogni classe e 200 commi regionali due volte. Si pubblicano solo le classi con precisione misurata alta; le altre restano conteggi.
7. **Esclusioni prudenti.** 14 rinvii in un preambolo ("Visto l'articolo..."), 2 date impossibili scritte in una nota redazionale della banca dati e non nella legge, 190 casi in cui la pagina ufficiale non permetteva una verifica conclusiva, 16 casi con la norma citata non confermata abrogata.

## Errori per categoria

| Categoria | Statale in vigore | Statale abrogato | Regionale | Precisione su campione letto a mano |
|---|---:|---:|---:|---|
| Rinvio a norma abrogata | 681 | 297 | 446 | 20/20 e 10/12 (statale); 15/15 (storico); 46/47 e 7/8 (regionale) |
| Rinvio a disposizione che non esiste | 3 | | | vedi giro statale |
| Data impossibile ("31 giugno", "30 febbraio") | 10 | 5 | 9 | lette tutte |
| Parola ripetuta ("di di", "di cui di cui") | 60 | | 120 | 20/22; 23/25 |
| Termine già scaduto alla pubblicazione | 17 | | | 16/22 |
| Rinvio che si romperà il 1° gennaio 2027 | 9 | | | lint sui nuovi testi unici fiscali |
| Due articoli con lo stesso numero | 1 | | | nota ufficiale |
| **Totale** | **781** | **302** | **575** | |

Dei rinvii a norme abrogate, 34 regionali e 79 storici sono "salvati da una clausola": l'atto che ha abrogato la norma dice che i rinvii valgono per le nuove disposizioni. Sono rinvii superati, non rotti, e li contiamo a parte nei file. Le 4 note ufficiali di Normattiva in cui il legislatore cita la norma sbagliata sono in [risultati/note_ufficiali.json](risultati/note_ufficiali.json) ma non nel conteggio, perché non sono provate in Lean.

### Esempi

1. **Il Codice dell'amministrazione digitale cita un articolo abrogato del Codice privacy.** [D.lgs. 82/2005, art. 32, comma 5](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2005-03-07;82~art32!vig=2026-12-08): "fornendo l'informativa prevista dall'articolo 13 del decreto legislativo 30 giugno 2003, n. 196". L'[art. 13](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2003-06-30;196~art13!vig=2026-12-08) è abrogato dal [d.lgs. 101/2018](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2018-08-10;101). Teorema `r_E00471`.
2. **Una legge regionale approva un programma ai sensi del vecchio codice appalti.** [L.R. Marche 49/2013, art. 33, comma 1](https://www.consiglio.marche.it/banche_dati_e_documentazione/leggi/dettaglio.php?norm=v1819): "Ai sensi dell'articolo 128 del decreto legislativo 12 aprile 2006, n. 163 ... sono approvati il programma triennale 2014/2016". Il [d.lgs. 163/2006](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-12;163~art128!vig=2026-12-08) è abrogato dal [d.lgs. 50/2016](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2016-04-18;50). Teorema `r_R00795`.
3. **Servizi per l'impiego.** [L.R. Basilicata 29/1998, art. 14, comma 5](http://atticonsiglio.consiglio.basilicata.it/ad_elenco_leggi?codice=428) rinvia all'art. 7 del [d.lgs. 469/1997](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:1997-12-23;469~art7!vig=2026-12-08), abrogato dal [d.lgs. 150/2015](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2015-09-14;150). È il bersaglio rotto più citato dalle Regioni: 56 rinvii. Teorema `r_R00120`.
4. **Un rinvio rimasto rotto per 54 anni.** Il [R.D. 767/1939, art. 3](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:regio.decreto:1939-05-05;767~art3!vig=2010-12-12) deroga "all'ultimo comma dell'art. 21 del Regio decreto 30 dicembre 1923, n. 2960", [articolo](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:regio.decreto:1923-12-30;2960~art21!vig=2010-12-12) abrogato dal [d.P.R. 3/1957](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:1957-01-10;3). Il rinvio è rimasto nel testo fino all'abrogazione del regio decreto, nel dicembre 2010. Teorema `r_S00196`.
5. **Il 31 giugno.** Il [d.P.R. 396/2000, art. 109](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:2000-11-03;396~art109!vig=2026-12-08), sullo stato civile, cita "art. 7 della legge 31 giugno 1912, n. 555". La legge sulla cittadinanza è del 13 giugno 1912. Teorema `r_D001`: `dataValida 31 6 1912 = false`.
6. **Il 30 febbraio.** La [L.R. Friuli-Venezia Giulia 24/2016](https://lexview-int.regione.fvg.it/fontinormative/xml/Federata/DettaglioURN.aspx?urn=urn:nir:regione.friuli.venezia.giulia:legge:2016-12-29;24) cita la "legge regionale 30 febbraio 2015, n. 3". Teorema `r_RD013`.
7. **Due articoli 298-bis** nel [Codice dell'ambiente](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-03;152~art298bis!vig=2026-12-08), come dice la nota ufficiale. Teorema `tua_duplicati`.

## Blocco 1: la storia degli errori nelle leggi abrogate

Nei 123.234 atti statali abrogati abbiamo controllato 250.630 rinvii nel testo vigente il giorno prima dell'abrogazione. 297 rinvii si sono rotti durante la vita dell'atto: il bersaglio è stato abrogato e chi lo citava no. Come sono finiti:

| Come si è chiuso | Rinvii |
|---|---:|
| Mai corretto: il rinvio è rimasto rotto fino all'abrogazione dell'atto che citava | 79 |
| Salvato da una clausola di corrispondenza nell'atto abrogante | 79 |
| L'atto che ha abrogato il bersaglio è fuori dal corpus controllato | 77 |
| Risolto dai "taglia-leggi" del 2008-2010, che hanno abrogato in blocco gli atti vecchi | 62 |

Tempo tra la rottura e l'abrogazione dell'atto citante: mediana 2,3 anni, media 6,7, massimo 53,9; 60 rinvii sono rimasti rotti più di 10 anni. Questi numeri riguardano solo i 297 rinvii poi scomparsi con l'atto abrogato. Per i 681 rinvii a norme abrogate che sono ancora nel diritto statale in vigore, contando dalla data di abrogazione del bersaglio all'8 dicembre 2026, la mediana è 12,7 anni (massimo 74,4; 510 sopra i 10 anni). 173 rotture risalgono agli anni 2000, quando d.lgs. 165/2001 (pubblico impiego), d.lgs. 66/2010 (ordinamento militare) e d.l. 112/2008 hanno abrogato molti atti citati da norme antiche. Precisione: 15 su 15 su un campione letto dopo la verifica online.

## Blocco 2: le leggi regionali

Per ogni fonte regionale abbiamo scritto un parser: 45.112 atti letti, 703.292 commi, 53.347 rinvii a norme statali, di cui 47.918 risolti. Pubblichiamo solo i casi **certi**: testo consolidato e in vigore, oppure testo originale con la norma citata già abrogata, letti uno per uno. I casi incerti (Campania senza link per articolo, Sardegna con stato non affidabile, copie archiviate) restano conteggi: 750 probabili.

Rinvii rotti per ente: Molise 74, Veneto 63, Lazio 61, Basilicata 45, Friuli-Venezia Giulia 38, Piemonte 36, Marche 31, Emilia-Romagna 30, Puglia 23, Calabria 19, Valle d'Aosta 15, Lombardia 9, Bolzano 1, Campania 1. Bersagli più frequenti: d.lgs. 469/1997 (56, abrogato dal d.lgs. 150/2015), codice appalti 2006 (47), decreto Ronchi sui rifiuti (37), d.lgs. 29/1993 (20), Codice privacy (13).

Doppia lettura di 200 commi regionali: 12 errori, accordo 195/200, kappa 0,72; 7 sono refusi ("agggiunto", "di cui di cui", "dalla seguenti"), 2 rinvii a norme abrogate, 1 data sbagliata, 1 rinvio impreciso, 1 numerazione ammessa da una nota ufficiale. Nessuno dei 12 era tra quelli trovati dai controlli automatici certi: la macchina trova bene i rinvii rotti, la lettura trova il resto.

## Cosa si potrebbe semplificare

Proposte concrete, ognuna con l'elenco dei casi in [risultati/semplificazione.json](risultati/semplificazione.json).

1. **Correggere o cancellare 1.130 rinvii a norme abrogate o inesistenti** nel diritto in vigore (684 statali, 446 regionali). Molti si correggono in blocco: 119 statali puntano ad articoli abrogati dal d.lgs. 93/2016, quasi tutti della legge di contabilità (R.D. 2440/1923) e citati dalle leggi di bilancio, 61 a norme abrogate dal d.lgs. 150/2015, 58 al Codice privacy prima del d.lgs. 101/2018, 47 al codice appalti 2006. Una norma di coordinamento per ciascuna di queste abrogazioni chiuderebbe centinaia di casi.
2. **Abrogare circa 550 articoli in vigore che contengono solo termini già scaduti** (654 candidati, precisione 17 su 20): autorizzazioni di spesa per il 1947, bilanci del 2019-2021, proroghe per un solo anno. Sono norme a efficacia esaurita: toglierle non cambia nulla e accorcia i testi.
3. **Accorciare le catene di rinvii.** Per applicare un articolo statale in vigore bisogna aprire in mediana 1 atto (90° percentile 5). Seguendo anche i rinvii degli articoli citati, la mediana sale a 2, il 90° percentile a 14 e il 99° a 590; il 12,6% degli articoli porta a più di 10 atti. I casi estremi sono articoli che elencano decine di norme da abrogare o modificare.
4. **Atti mai consolidati.** Non lo abbiamo misurato in modo affidabile: la nostra copia non dice se la banca dati ufficiale offre il testo aggiornato. È un limite, non un risultato.

## Peso burocratico: una stima indiretta

> **Ipotesi, non misura.** Non attribuiamo nessuna cifra in euro agli errori trovati.

- **Indicatori nostri.** Un terzo dei rinvii rotti in vigore (371 su 1.130) sta in atti che riguardano lavoro e previdenza (132), imprese, commercio, agricoltura e turismo (129), ambiente e rifiuti (91), fisco (74), edilizia (15) e appalti (10). Ogni rinvio rotto obbliga chi applica la norma a cercare quale disposizione la sostituisce.
- **Misure ufficiali.** Il Piano per la semplificazione amministrativa 2010-2012 del Governo indica oltre 21,5 miliardi di euro annui di oneri amministrativi misurati sulle imprese nelle materie statali e tagli per 5,5 miliardi ([Funzione pubblica](https://www.funzionepubblica.gov.it/it/il-dipartimento/area-di-interesse/semplificazione/la-misurazione-degli-oneri/)). La misurazione MOA su 93 aree arriva a 30,98 miliardi annui per le PMI, con lavoro e previdenza a 9,94 e ambiente a 3,41 (dati della Presidenza del Consiglio riportati da [CGIA](https://www.diarioditalia.it/economia/burocrazia-alle-pmi-un-costo-improprio-per-31-miliardi-di-euro/)). Il progetto Voci della Funzione pubblica (2026) stima 826 milioni annui per le imprese turistiche, 3.613 euro per impresa, il 73% per consulenti esterni ([fonte](https://www.osservatoriorecovery.it/burocrazia-e-imprese-con-voci-la-pa-misura-gli-oneri-amministrativi/)).
- **Ipotesi.** Le materie con più oneri misurati sono anche quelle con più rinvii rotti. È coerente con l'idea che i rinvii rotti aumentino il lavoro di consulenza, ma non lo dimostra e non ne misura il costo.

## Limiti

- Bolzano: pagine non leggibili; Abruzzo: solo una copia archiviata del sito ufficiale; Campania: niente link per articolo; Sardegna: lo stato "vigente" della banca dati non è affidabile (una legge del 2007 risulta vigente ma è abrogata dal 2018); Toscana: molti testi solo originali.
- Atti abrogati senza nota datata (per esempio L. 183/1989) sfuggono ai controlli: è una fonte nota di errori mancati.
- La verifica online non è stata conclusiva per 190 casi, che non pubblichiamo; per 540 casi (quasi tutti regionali) abbiamo verificato sulla copia del testo ufficiale pubblicata dalla banca dati, invece che sulla pagina.
- Le due letture a mano sono dello stesso agente, quindi il kappa è un limite superiore.
- Le stime a scala piena sono estrapolazioni da 400 commi.


Il primo giro di analisi, sui soli atti statali in vigore, è descritto in [docs/primo-giro-statale.md](docs/primo-giro-statale.md).
