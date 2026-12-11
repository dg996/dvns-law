# Metodo e risultati in dettaglio

Questo documento descrive il metodo, i risultati e i limiti di **DVNS Law**. Il riassunto è nel [README](README.md). La data di riferimento è l'8 dicembre 2026. DVNS Law è un esperimento: i numeri vengono da controlli automatici e da letture a campione e possono contenere errori.

## Metodo

1. **Corpus.** Comprende tutti gli atti statali di Normattiva dal 1861 e 46.919 atti di 24 fonti regionali ufficiali. Per gli atti in vigore usiamo il testo vigente, per gli abrogati il testo del giorno prima dell'abrogazione.
2. **Rinvii.** Un parser per ogni fonte trova i rinvii ("articolo 13 del decreto legislativo 30 giugno 2003, n. 196") e li risolve sull'atto citato, con articolo e comma.
3. **Regole in Lean.** Le regole stanno in tre moduli:
   - [Model.lean](DvnsLean/Model.lean) controlla che un rinvio punti a una disposizione che esiste ed è in vigore.
   - [Storico.lean](DvnsLean/Storico.lean) applica la stessa regola a un giorno preciso, usando le date di abrogazione (`esitoAl`, `natoRotto`, `rottoInVita`).
   - [Testo.lean](DvnsLean/Testo.lean) controlla che una data citata esista nel calendario (`dataValida`), segnala come refuso due parole o due coppie uguali di seguito (`ripetute`, `coppieRipetute`) e segnala i termini già passati alla data di pubblicazione (`scadutoAllaPubblicazione`).
4. **Teoremi.** [DvnsLean/Reperti/](DvnsLean/Reperti) contiene 1.647 teoremi, uno per errore pubblicato, chiusi da `decide +kernel`. `lake build DvnsLeanReperti` li verifica tutti. Un caso che Lean rifiuta non viene pubblicato. È successo con "bail-in in", che non è una parola ripetuta.
5. **Verifica sul testo ufficiale.** Abbiamo ricontrollato la frase di ogni errore sul testo ufficiale. Per 1.092 errori la verifica è sulle pagine pubbliche di Normattiva o delle Regioni, per 540 sulla copia del testo ufficiale pubblicata dalla banca dati regionale, per 15 a mano. Per tutti i 446 rinvii regionali la norma citata risulta abrogata su Normattiva.
6. **Lettura a mano.** In questo giro abbiamo letto a mano 238 reperti, per misurare la precisione di ogni classe, e abbiamo letto due volte 200 commi regionali. Pubblichiamo solo le classi con precisione misurata alta. Le altre restano conteggi.
7. **Esclusioni.** Abbiamo escluso 14 rinvii in un preambolo ("Visto l'articolo..."), 2 date impossibili scritte in una nota redazionale della banca dati e non nella legge, 190 casi in cui la pagina ufficiale non permetteva una verifica conclusiva e 16 casi in cui l'abrogazione della norma citata non è confermata.

## Errori per categoria

| Categoria | Statale in vigore | Statale abrogato | Regionale | Precisione su campione letto a mano |
|---|---:|---:|---:|---|
| Rinvio a norma abrogata | 670 | 297 | 446 | 20/20 e 10/12 (statale); 15/15 (storico); 46/47 e 7/8 (regionale) |
| Rinvio a disposizione che non esiste | 3 | | | vedi giro statale |
| Data impossibile ("31 giugno", "30 febbraio") | 10 | 5 | 9 | lette tutte |
| Parola ripetuta ("di di", "di cui di cui") | 60 | | 120 | 20/22; 23/25 |
| Termine già scaduto alla pubblicazione | 17 | | | 16/22 |
| Rinvio che si romperà il 1° gennaio 2027 | 9 | | | lint sui nuovi testi unici fiscali |
| Due articoli con lo stesso numero | 1 | | | nota ufficiale |
| **Totale** | **770** | **302** | **575** | |

Tra i rinvii a norme abrogate, 68 statali in vigore, 69 regionali e 79 storici sono "salvati da una clausola". In questi casi l'atto che ha abrogato la norma stabilisce che i rinvii valgono per le nuove disposizioni. Li consideriamo rinvii superati e nei file li contiamo a parte. Le 4 note ufficiali di Normattiva in cui il legislatore cita la norma sbagliata sono in [risultati/note_ufficiali.json](risultati/note_ufficiali.json). Non entrano nel conteggio perché non sono provate in Lean.

### Esempi

1. **Il Codice dell'amministrazione digitale cita un articolo abrogato del Codice privacy.** Il [D.lgs. 82/2005, art. 32, comma 5](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2005-03-07;82~art32!vig=2026-12-08) dice "fornendo l'informativa prevista dall'articolo 13 del decreto legislativo 30 giugno 2003, n. 196". L'[art. 13](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2003-06-30;196~art13!vig=2026-12-08) è abrogato dal [d.lgs. 101/2018](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2018-08-10;101). Teorema `r_E00471`.
2. **Una legge regionale approva un programma ai sensi del vecchio codice appalti.** La [L.R. Marche 49/2013, art. 33, comma 1](https://www.consiglio.marche.it/banche_dati_e_documentazione/leggi/dettaglio.php?norm=v1819) dice "Ai sensi dell'articolo 128 del decreto legislativo 12 aprile 2006, n. 163 ... sono approvati il programma triennale 2014/2016". Il [d.lgs. 163/2006](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-12;163~art128!vig=2026-12-08) è abrogato dal [d.lgs. 50/2016](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2016-04-18;50). Teorema `r_R00795`.
3. **Servizi per l'impiego.** La [L.R. Basilicata 29/1998, art. 14, comma 5](http://atticonsiglio.consiglio.basilicata.it/ad_elenco_leggi?codice=428) rinvia all'art. 7 del [d.lgs. 469/1997](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:1997-12-23;469~art7!vig=2026-12-08), abrogato dal [d.lgs. 150/2015](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2015-09-14;150). Con 56 rinvii, è il bersaglio rotto più citato dalle Regioni. Teorema `r_R00120`.
4. **Un rinvio rotto per 54 anni.** Il [R.D. 767/1939, art. 3](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:regio.decreto:1939-05-05;767~art3!vig=2010-12-12) deroga "all'ultimo comma dell'art. 21 del Regio decreto 30 dicembre 1923, n. 2960". Quell'[articolo](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:regio.decreto:1923-12-30;2960~art21!vig=2010-12-12) è stato abrogato dal [d.P.R. 3/1957](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:1957-01-10;3). Il rinvio è rimasto nel testo fino all'abrogazione del regio decreto, nel dicembre 2010. Teorema `r_S00196`.
5. **Il 31 giugno.** Il [d.P.R. 396/2000, art. 109](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:2000-11-03;396~art109!vig=2026-12-08), sullo stato civile, cita "art. 7 della legge 31 giugno 1912, n. 555". La legge sulla cittadinanza è del 13 giugno 1912. Teorema `r_D001`, con `dataValida 31 6 1912 = false`.
6. **Il 30 febbraio.** La [L.R. Friuli-Venezia Giulia 24/2016](https://lexview-int.regione.fvg.it/fontinormative/xml/Federata/DettaglioURN.aspx?urn=urn:nir:regione.friuli.venezia.giulia:legge:2016-12-29;24) cita la "legge regionale 30 febbraio 2015, n. 3". Teorema `r_RD013`.
7. **Due articoli 298-bis** nel [Codice dell'ambiente](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-03;152~art298bis!vig=2026-12-08), come riporta la nota ufficiale. Teorema `tua_duplicati`.

## Blocco 1: la storia degli errori nelle leggi abrogate

Nei 123.234 atti statali abrogati abbiamo controllato 250.630 rinvii, nel testo vigente il giorno prima dell'abrogazione. 297 rinvii si sono rotti durante la vita dell'atto, perché il bersaglio è stato abrogato e l'atto che lo citava no. La tabella mostra come si sono chiusi.

| Come si è chiuso | Rinvii |
|---|---:|
| Mai corretto: il rinvio è rimasto rotto fino all'abrogazione dell'atto che citava | 79 |
| Salvato da una clausola di corrispondenza nell'atto abrogante | 79 |
| L'atto che ha abrogato il bersaglio è fuori dal corpus controllato | 77 |
| Risolto dai "taglia-leggi" del 2008-2010, che hanno abrogato in blocco gli atti vecchi | 62 |

Il tempo tra la rottura e l'abrogazione dell'atto citante ha mediana 2,3 anni, media 6,7 e massimo 53,9. 60 rinvii sono rimasti rotti più di 10 anni. Questi numeri riguardano solo i 297 rinvii scomparsi insieme all'atto abrogato. Per i 602 rinvii a norme abrogate ancora presenti nel diritto statale in vigore e non salvati da una clausola, contando dall'abrogazione del bersaglio all'8 dicembre 2026, la mediana è 12,7 anni (massimo 74,4; 466 sopra i 10 anni). 173 rotture risalgono agli anni 2000, quando il d.lgs. 165/2001 (pubblico impiego), il d.lgs. 66/2010 (ordinamento militare) e il d.l. 112/2008 hanno abrogato molti atti citati da norme antiche. La precisione è 15 su 15, su un campione letto dopo la verifica online.

## Blocco 2: le leggi regionali

Abbiamo scritto un parser per ogni fonte regionale. Abbiamo letto 45.112 atti, 703.292 commi e 53.347 rinvii a norme statali, di cui 47.918 risolti. Pubblichiamo solo i casi **certi**, cioè quelli con testo consolidato e in vigore oppure con testo originale e norma citata già abrogata. Ogni caso pubblicato è stato letto. I casi incerti (Campania senza link per articolo, Sardegna con stato non affidabile, copie archiviate) restano un conteggio di 750 probabili.

Rinvii rotti per ente: Molise 74, Veneto 63, Lazio 61, Basilicata 45, Friuli-Venezia Giulia 38, Piemonte 36, Marche 31, Emilia-Romagna 30, Puglia 23, Calabria 19, Valle d'Aosta 15, Lombardia 9, Bolzano 1, Campania 1. I bersagli più frequenti sono il d.lgs. 469/1997 (56, abrogato dal d.lgs. 150/2015), il codice appalti 2006 (47), il decreto Ronchi sui rifiuti (37), il d.lgs. 29/1993 (20) e il Codice privacy (13).

La doppia lettura di 200 commi regionali ha trovato 12 errori, con accordo 195/200 e kappa 0,72. Sono 7 refusi ("agggiunto", "di cui di cui", "dalla seguenti"), 2 rinvii a norme abrogate, 1 data sbagliata, 1 rinvio impreciso e 1 numerazione ammessa da una nota ufficiale. Nessuno dei 12 era tra gli errori certi trovati dai controlli automatici. I controlli automatici trovano soprattutto i rinvii rotti, mentre la lettura trova gli altri tipi di errore.

## Cosa si potrebbe semplificare

Ogni proposta ha l'elenco dei casi in [risultati/semplificazione.json](risultati/semplificazione.json).

1. **Correggere o cancellare 982 rinvii a norme abrogate o inesistenti** nel diritto in vigore (605 statali, 377 regionali). Non contiamo i 137 rinvii salvati da una clausola. Molti si possono correggere in blocco. 119 rinvii statali puntano ad articoli abrogati dal d.lgs. 93/2016, quasi tutti della legge di contabilità (R.D. 2440/1923) e citati dalle leggi di bilancio. 61 puntano a norme abrogate dal d.lgs. 150/2015, 16 al Codice privacy prima del d.lgs. 101/2018 (gli altri sono salvati dalla clausola dell'art. 22, comma 6, dello stesso decreto), 47 al codice appalti 2006. Una norma di coordinamento per ciascuna di queste abrogazioni chiuderebbe centinaia di casi.
2. **Abrogare circa 550 articoli in vigore che contengono solo termini già scaduti** (654 candidati, precisione 17 su 20). Sono per esempio autorizzazioni di spesa per il 1947, bilanci del 2019-2021 e proroghe per un solo anno. Sono norme a efficacia esaurita e toglierle accorcia i testi senza cambiarne gli effetti.
3. **Accorciare le catene di rinvii.** Per applicare un articolo statale in vigore bisogna aprire in mediana 1 atto (90° percentile 5). Se si seguono anche i rinvii degli articoli citati, la mediana sale a 2, il 90° percentile a 14 e il 99° a 590. Il 12,6% degli articoli porta a più di 10 atti. I casi estremi sono articoli che elencano decine di norme da abrogare o modificare.
4. **Atti mai consolidati.** Questo dato non è misurato in modo affidabile, perché la nostra copia non indica se la banca dati ufficiale offre il testo aggiornato. Lo segnaliamo come limite.

## Peso burocratico: una stima indiretta

> Questa sezione propone un'ipotesi. Non attribuiamo nessuna cifra in euro agli errori trovati.

- **Indicatori nostri.** Nella v1, prima dell'aggiornamento dell'11 dicembre 2026, un terzo dei rinvii rotti in vigore (371 su 1.130) stava in atti che riguardano lavoro e previdenza (132), imprese, commercio, agricoltura e turismo (129), ambiente e rifiuti (91), fisco (74), edilizia (15) e appalti (10). Ogni rinvio rotto obbliga chi applica la norma a cercare la disposizione che la sostituisce.
- **Misure ufficiali.** Il Piano per la semplificazione amministrativa 2010-2012 del Governo indica oltre 21,5 miliardi di euro annui di oneri amministrativi misurati sulle imprese nelle materie statali e tagli per 5,5 miliardi ([Funzione pubblica](https://www.funzionepubblica.gov.it/it/il-dipartimento/area-di-interesse/semplificazione/la-misurazione-degli-oneri/)). La misurazione MOA su 93 aree arriva a 30,98 miliardi annui per le PMI, con lavoro e previdenza a 9,94 e ambiente a 3,41 (dati della Presidenza del Consiglio riportati da [CGIA](https://www.diarioditalia.it/economia/burocrazia-alle-pmi-un-costo-improprio-per-31-miliardi-di-euro/)). Il progetto Voci della Funzione pubblica (2026) stima 826 milioni annui per le imprese turistiche, pari a 3.613 euro per impresa, di cui il 73% per consulenti esterni ([fonte](https://www.osservatoriorecovery.it/burocrazia-e-imprese-con-voci-la-pa-misura-gli-oneri-amministrativi/)).
- **Ipotesi.** Le materie con più oneri misurati sono anche quelle con più rinvii rotti. Il dato è coerente con l'idea che i rinvii rotti aumentino il lavoro di consulenza, ma non la dimostra e non ne misura il costo.

## Limiti

- Alcune fonti regionali hanno lacune. Le pagine di Bolzano non sono leggibili. Per l'Abruzzo c'è solo una copia archiviata del sito ufficiale. La Campania non ha link per articolo. In Sardegna lo stato "vigente" della banca dati non è affidabile (una legge del 2007 risulta vigente ma è abrogata dal 2018). In Toscana molti testi sono solo originali.
- Gli atti abrogati senza nota datata (per esempio L. 183/1989) sfuggono ai controlli e sono una causa nota di errori mancati.
- La verifica online non è stata conclusiva per 190 casi, che non pubblichiamo. Per 540 casi, quasi tutti regionali, la verifica è stata fatta sulla copia del testo ufficiale pubblicata dalla banca dati invece che sulla pagina.
- Le due letture a mano sono dello stesso agente, quindi il kappa è un limite superiore.
- Le stime a scala piena sono estrapolazioni da 400 commi.

Il primo giro di analisi, sui soli atti statali in vigore, è descritto in [docs/primo-giro-statale.md](docs/primo-giro-statale.md).
