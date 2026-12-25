# DVNS Law

DVNS Law studia i testi delle leggi italiane: cerca gli errori che contengono e ricostruisce come sono cambiati nel tempo.

Il progetto è nato come **analisi degli errori nei testi di legge**. Da quel lavoro è nata una seconda parte: **la storia delle leggi dello Stato, versione per versione**, dal 1861 a oggi. Per ogni modifica si vede che cosa è cambiato e quando. Se la fonte lo indica, si vede anche quale legge l'ha decisa.

| | Che cosa fa | Numeri principali | Stato |
|---|---|---|---|
| **1. Gli errori nelle leggi** | Cerca rinvii a norme che non esistono più, date e atti sbagliati, parole ripetute, e prova ogni errore in Lean 4 | 4.681 teoremi verificati | Codice e risultati in questo repository |
| **2. La storia delle leggi** | Ricostruisce ogni versione di ogni atto e confronta le versioni parola per parola | 205.125 atti, 351.421 versioni | Studio completato. Codice qui a gennaio 2027 |

[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-blue)](lean-toolchain)
[![Codice: AGPL-3.0](https://img.shields.io/badge/codice-AGPL--3.0-green)](LICENSE)
[![Dati: CC BY 4.0](https://img.shields.io/badge/dati-CC%20BY%204.0-lightgrey)](LICENSE-DATI)

> DVNS Law è un prototipo di ricerca di [Dove Vanno I Nostri Soldi](https://dovevannoinostrisoldi.com) e non ha valore di parere legale. Fa fede il testo pubblicato in Gazzetta Ufficiale. Gli errori «certi» sono confermati sul testo ufficiale. Quelli «probabili» vanno ancora verificati.

## Dove trovare i risultati

- La storia delle leggi: [dovevannoinostrisoldi.com/dvns-law/normativa](https://dovevannoinostrisoldi.com/dvns-law/normativa)
- Gli errori nelle leggi: [dovevannoinostrisoldi.com/studi/dvns-law](https://dovevannoinostrisoldi.com/studi/dvns-law)
- Report completo sugli errori: [dovevannoinostrisoldi.com/studi/dvns-law/report](https://dovevannoinostrisoldi.com/studi/dvns-law/report)
- Tutti gli errori in questo repository: [risultati/](risultati/)
- Avanzamento dell'analisi degli errori: [issue #995](https://github.com/Italian-Builders-Org/DoveVannoINostriSoldi/issues/995)
- Sito e codice del sito: [dovevannoinostrisoldi.com](https://dovevannoinostrisoldi.com) · [Italian-Builders-Org/DoveVannoINostriSoldi](https://github.com/Italian-Builders-Org/DoveVannoINostriSoldi)

## Da dove siamo partiti: gli errori nelle leggi

Questa parte rappresenta in Lean 4 il diritto italiano statale e regionale, in vigore e storico, e cerca gli errori nei testi di legge: rinvii a norme che non esistono più, date e atti citati in modo sbagliato, parole ripetute. Ogni errore pubblicato è confermato sul testo ufficiale e provato da un teorema che il kernel di Lean verifica.

L'analisi ha due versioni:

- **v1** ha analizzato 245.190 atti statali e regionali dal 1861 con controlli automatici e ha pubblicato 1.647 errori.
- **v2** ha controllato tutti i 116.748 commi statali su cui la v1 basava la stima e ha certificato un errore in 3.002 commi, nessuno dei quali era già tra i 1.647.

Ispirato a [Lexifina](https://github.com/lexifina/lean-us-law) e al suo articolo [Logical errors in US law](https://lexifina.com/blog/logical-errors-in-us-law). Data di riferimento: 8 dicembre 2026.

| Teoremi Lean | Commi statali con errore certificato (v2) | Commi in vigore con un errore (stima v1) | Anni da cui i rinvii sono rotti |
|---:|---:|---:|---:|
| **4.681** | **3.002** su 116.748 | **circa 17.400** | **12,7** (mediana) |
| 1.647 della v1 e 3.034 della v2 | il 2,57%, un limite inferiore | tra 9.000 e 32.900 | rinvii statali in vigore |

I 1.647 errori della v1 sono quelli che i controlli automatici riconoscono, in gran parte rinvii a norme abrogate. Ognuno è provato in Lean e confermato sul testo ufficiale. Sono quindi un limite inferiore. Il 96,9% è la quota del diritto passata da questi controlli. La stima di circa 17.400 commi viene da una misura diversa. Abbiamo letto due volte un campione casuale di 400 commi con rinvii (200 statali e 200 regionali) e trovato errori in 11 statali e 12 regionali, circa il 5,5% e il 6%. Applicata a tutti i commi in vigore con rinvii, quella quota dà circa 17.400. L'intervallo è ampio (9.000-32.900) perché il campione è piccolo.

## In che cosa si trasforma: la storia delle leggi

Per dire che un rinvio è rotto bisogna sapere quando la norma citata è cambiata e chi l'ha cambiata. Una fotografia delle leggi di oggi non basta, serve la loro storia. Per questo abbiamo ricostruito le versioni degli atti dello Stato pubblicate su Normattiva e le abbiamo messe in ordine, come fa GitHub con le versioni di un programma.

| GitHub | DVNS Law |
|---|---|
| File | Una legge |
| Commit | Una nuova versione della legge, con la data in cui entra in vigore |
| Diff | Le parole aggiunte e quelle tolte |
| Autore della modifica | La legge che ha deciso il cambiamento, quando la fonte la indica |

### I numeri

Dati al 23 dicembre 2026.

| Che cosa | Quanti |
|---|---:|
| Atti dello Stato, dal 1861 | 205.125 |
| Versioni ricostruite | 351.421 |
| Testi diversi di articoli, commi e altre parti | 2.001.023 |
| Modifiche a singole parti del testo | 1.075.295 |
| Collegamenti tra una modifica e la legge che l'ha decisa | 165.618 |

Il Codice penale è del 1930, ma il testo di oggi è il risultato di 346 modifiche. Il Codice civile ne ha avute 300, il Codice della strada 173. Contiamo solo le versioni in cui cambia almeno una parola o un numero.

### Un esempio

L'articolo 9 della Costituzione, in vigore in questa forma dal 9 marzo 2022, modificato dalla legge costituzionale 11 febbraio 2022, n. 1:

```diff
  La Repubblica promuove lo sviluppo della cultura e la ricerca scientifica e tecnica.
  Tutela il paesaggio e il patrimonio storico e artistico della Nazione.
+ Tutela l'ambiente, la biodiversità e gli ecosistemi, anche nell'interesse delle future generazioni.
+ La legge dello Stato disciplina i modi e le forme di tutela degli animali.
```

### Come è costruita

1. **Raccolta.** Partiamo dai testi pubblici di Normattiva, in formato Akoma Ntoso (XML).
2. **Scomposizione.** Ogni versione è divisa in articoli, commi e lettere. Le note della fonte sono separate dal testo di legge.
3. **Confronto.** Le versioni sono in ordine di data. Ogni parte è confrontata con la versione precedente, parola per parola.
4. **Collegamento.** Ogni modifica è collegata alla legge che l'ha decisa, quando la fonte la indica. Si può leggere anche al contrario: da una legge a tutti gli atti che ha modificato.
5. **Controllo.** Controlli automatici ricostruiscono le versioni passate a partire dalle modifiche e le confrontano con l'originale. Un campione è confrontato con il testo di Normattiva.

### Come sono organizzati i dati

I dati stanno in un database con sette tabelle:

| Tabella | Contenuto |
|---|---|
| `law_acts` | gli atti: tipo, numero, data, titolo, stato |
| `law_versions` | le versioni di ogni atto |
| `law_nodes` | i testi di articoli, commi e altre parti. Un testo identico è salvato una sola volta |
| `law_current_nodes` | la struttura dell'ultima versione di ogni atto |
| `law_commits` | la cronologia delle modifiche |
| `law_node_diffs` | che cosa cambia in ogni parte, parola per parola |
| `law_commit_sources` | le leggi che hanno deciso ogni modifica |

### Limiti di questa parte

- Ci sono solo gli atti dello Stato pubblicati su Normattiva. Le leggi regionali sono nell'analisi degli errori, ma non qui.
- La legge che ha deciso una modifica è indicata solo quando la fonte la riporta.
- Tra le modifiche contate può restare qualche riorganizzazione del testo fatta dalla fonte.
- Il totale degli atti è diverso da quello dell'analisi degli errori, perché i due lavori usano raccolte e date diverse.

### Che cosa arriva a gennaio 2027

Il codice che ricostruisce le versioni, le confronta e controlla il risultato, con i test e lo schema del database, sarà pubblicato in questo repository nella cartella `versioning/`. Fino ad allora i risultati si possono vedere [sul sito](https://dovevannoinostrisoldi.com/dvns-law/normativa).

## Contenuto

- [Da dove siamo partiti: gli errori nelle leggi](#da-dove-siamo-partiti-gli-errori-nelle-leggi)
- [In che cosa si trasforma: la storia delle leggi](#in-che-cosa-si-trasforma-la-storia-delle-leggi)

Il dettaglio dell'analisi degli errori:

- [La v2: tutti i commi statali](#la-v2-tutti-i-commi-statali)
- [Risultati della v1](#risultati-della-v1)
- [Classi di errore (v1)](#classi-di-errore-v1)
- [Come si prova un errore in Lean](#come-si-prova-un-errore-in-lean)
- [Come sono stati verificati](#come-sono-stati-verificati)
- [File dei risultati](#file-dei-risultati)
- [Cosa si potrebbe semplificare](#cosa-si-potrebbe-semplificare)
- [Costruire e verificare](#costruire-e-verificare)
- [Limiti](#limiti)
- [Licenza e fonti](#licenza-e-fonti)
- [English summary](#english-summary)

## La v2: tutti i commi statali

La stima statale della v1 veniva da un campione di 200 commi, estesa a 116.748 commi statali: 52.541 con testo consolidato e 64.207 con il solo testo originale. La v2 ha controllato tutti i 116.748.

| Tipo di errore | Teoremi |
|---|---:|
| Rinvio ad atto, articolo o comma abrogato | 2.177 |
| Data dell'atto citato sbagliata o inesistente | 750 |
| Parola ripetuta | 49 |
| Rinvio ad articolo o comma che non esiste | 47 |
| Atto citato che non esiste | 11 |
| **Totale** | **3.034 in 3.002 commi** |

Un esempio. Il [Codice dell'ambiente, art. 171](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-03;152~art171!vig=2026-12-08) cita la "legge 26 giugno 1990, n. 1651", che non esiste: l'atto vero è la [legge 26 giugno 1990, n. 165](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:legge:1990-06-26;165).

Come sono stati trovati:

- **Scansione di tutti i commi.** Una scansione senza modelli cerca i candidati per le regole che Lean può certificare. Ogni candidato si verifica sulle pagine di Normattiva.
- **Lettura di 29.813 commi.** Un modello ha letto 29.813 commi, e un secondo modello ha giudicato ogni segnalazione.
- **Rinvii abrogati.** Sono confermati solo se due modelli diversi, in modo indipendente, dicono che il rinvio è rotto. Sono esclusi 772 commi che non sono errori:
  - commi che modificano o convertono un altro atto;
  - deleghe;
  - rinvii coperti da una clausola dell'atto che abroga ("i richiami a ... si intendono riferiti a ...").
- **Niente doppioni con la v1.** I commi già pubblicati come errore nella v1 non sono contati.

I 3.002 commi sono un limite inferiore. Restano fuori:

- 3.766 rinvii che nessuna regola separa con sicurezza;
- gli errori confermati che Lean non può certificare, come i 1.150 refusi di lingua.

Metodo, esclusioni, limiti e comandi per riprodurre sono in [contributi/v2/REPORT.md](contributi/v2/REPORT.md). I teoremi sono in [DvnsLean/RepertiV2/](DvnsLean/RepertiV2) e gli script in [contributi/v2/scripts/](contributi/v2/scripts).

## Risultati della v1

| Blocco | Atti nel blocco | Analizzati | Quota | Errori pubblicati |
|---|---:|---:|---:|---:|
| Statale in vigore | 76.921 | 76.844 | 99,9% | 770 |
| Statale abrogato (analisi storica) | 123.235 | 123.234 | 100,0% | 302 |
| Regionale (leggi regionali e delle Province autonome) | circa 52.800 | 45.112 | 85,5% | 575 |
| **Totale** | **circa 252.900** | **245.190** | **96,9%** | **1.647** |

Degli errori pubblicati 1.588 sono certi e 59 probabili. L'11 dicembre 2026 abbiamo applicato due verifiche successive alla v1. La prima controlla sul testo vigente i 604 errori allora probabili ([contributi/verifica_probabili](contributi/verifica_probabili)). La seconda riguarda le clausole di corrispondenza ([contributi/clausole](contributi/clausole)). Gli 11 errori non più presenti nel testo vigente sono usciti dai pubblicati. Il dettaglio è in [risultati/riepilogo.json](risultati/riepilogo.json), alla voce `aggiornamenti`. La doppia lettura di 200 commi statali e 200 regionali trova errori nel 5,5% e nel 6,0% dei commi con rinvii, e la stima viene da queste quote. Per le Regioni la quota di copertura è un ordine di grandezza (i testi con articoli riconoscibili sono il 60,1%). I dettagli, le fonti dei totali e il metodo della stima sono in [METODO.md](METODO.md) e [risultati/copertura.json](risultati/copertura.json).

I 602 rinvii dello Stato in vigore che puntano a una norma abrogata, senza una clausola che li salvi, sono rotti in mediana da 12,7 anni (massimo 74,4; 466 sopra i 10 anni), contati dall'abrogazione del bersaglio all'8 dicembre 2026.

## Classi di errore (v1)

| Classe | Cosa vuol dire | Statale in vigore | Statale abrogato | Regionale |
|---|---|---:|---:|---:|
| Rinvio a norma abrogata | una norma rimanda a un articolo che non esiste più | 670 | 297 | 446 |
| Rinvio a disposizione inesistente | rimanda a un articolo o comma che non c'è | 3 | | |
| Data impossibile | "31 aprile", "30 febbraio" | 10 | 5 | 9 |
| Parola ripetuta | "di di", "di cui di cui" | 60 | | 120 |
| Termine già scaduto alla pubblicazione | un termine che non si poteva rispettare | 17 | | |
| Rinvio che si romperà nel 2027 | rimanda a una norma con abrogazione già programmata | 9 | | |
| Due articoli con lo stesso numero | numerazione doppia | 1 | | |
| **Totale** | | **770** | **302** | **575** |

Un esempio. L'[art. 32, comma 5, del d.lgs. 82/2005](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2005-03-07;82~art32!vig=2026-12-08) (Codice dell'amministrazione digitale) rimanda all'"informativa prevista dall'articolo 13 del decreto legislativo 30 giugno 2003, n. 196", ma l'[art. 13 del Codice privacy](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2003-06-30;196~art13!vig=2026-12-08) è stato abrogato dal [d.lgs. 101/2018](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2018-08-10;101). Altri esempi sono in [METODO.md](METODO.md). Quelli con la correzione proposta sono in [docs/primo-giro-statale.md](docs/primo-giro-statale.md).

## Come si prova un errore in Lean

Ogni disposizione diventa un valore Lean ([DvnsLean/Model.lean](DvnsLean/Model.lean)) e la regola è una funzione che controlla che un rinvio punti a una disposizione esistente e in vigore.

```lean
def esito (t : Atto) (r : Rinvio) : Esito :=
  if t.abrogato then .attoAbrogato else
  ...
  | some a =>
    if a.abrogato then .articoloAbrogato
    else ...
```

Per ogni errore pubblicato c'è un teorema che il kernel verifica con `decide +kernel`. Per esempio, nel Codice privacy (`b_003G0218`, d.lgs. 196/2003) l'articolo 13 risulta abrogato:

```lean
theorem privacy_art13_abrogato :
    esito b_003G0218 ⟨1, 1300, 0⟩ = .articoloAbrogato := by decide +kernel
```

Gli errori sulle leggi abrogate usano la stessa regola riferita a una data ([DvnsLean/Storico.lean](DvnsLean/Storico.lean)). Gli errori sul testo (date impossibili, parole ripetute, termini scaduti) usano le funzioni di [DvnsLean/Testo.lean](DvnsLean/Testo.lean). I 1.647 teoremi della v1 sono in [DvnsLean/Reperti/](DvnsLean/Reperti) e i 3.034 della v2 in [DvnsLean/RepertiV2/](DvnsLean/RepertiV2).

Un teorema prova un'affermazione sul testo così come è stato letto, per esempio che un rinvio punta a un articolo che il testo ufficiale dà per abrogato. La correttezza della lettura si controlla con la verifica descritta sotto.

## Come sono stati verificati

1. **Prova Lean** su fatti estratti dal testo ufficiale.
2. **Verifica sul testo ufficiale.** Ogni frase è stata ricontrollata sulle pagine pubbliche di Normattiva o delle Regioni (1.092 errori), sulla copia del testo ufficiale pubblicata dalla banca dati regionale (540) o a mano (15).
3. **Lettura a mano di campioni** per misurare la precisione di ogni classe. Si pubblicano solo le classi con precisione alta e le altre restano conteggi.
4. **Doppia lettura di 200 commi statali e 200 regionali** per stimare gli errori che i controlli automatici non vedono. Le due letture sono fatte dallo stesso agente AI, quindi sono poco indipendenti e l'accordo misurato è un limite superiore.
5. **Esclusioni.** I casi non conclusivi non sono pubblicati, per esempio 170 casi statali con verifica online non conclusiva e 750 casi regionali probabili tenuti solo come conteggio. Il dettaglio è in [risultati/riepilogo.json](risultati/riepilogo.json).

Un errore è certo se è provato da Lean, è verificato sul testo ufficiale e appartiene a una classe con precisione misurata alta. È probabile se supera gli stessi filtri ma la classe ha precisione più bassa o il testo citante è solo quello originale.

## File dei risultati

| File | Contenuto |
|---|---|
| [errori.csv](risultati/errori.csv) e [errori.json](risultati/errori.json) | tutti i 1.647 errori: id, blocco, categoria, grado, ente, atto citante, frase esatta, rinvio, link al testo che cita, alla norma citata e all'atto abrogante, tipo di verifica, teorema Lean |
| [riepilogo.json](risultati/riepilogo.json) | totali per blocco e categoria, esclusi, teoremi Lean |
| [copertura.json](risultati/copertura.json) | atti totali e analizzati, quote, stima a scala piena con metodo |
| [lettura_doppia.json](risultati/lettura_doppia.json) e [lettura_doppia_regioni.json](risultati/lettura_doppia_regioni.json) | le due letture dei 400 commi campione |
| [semplificazione.json](risultati/semplificazione.json) | 982 rinvii da correggere raggruppati per atto abrogante, articoli con soli termini scaduti |
| [peso_burocratico.json](risultati/peso_burocratico.json) | indicatori indiretti sul peso burocratico, con le misure ufficiali citate come contesto |
| [contributi/v2/REPORT.md](contributi/v2/REPORT.md) | la v2: metodo, conteggi per tipo, esclusioni, errori confermati ma non certificati, limiti |
| [DvnsLean/RepertiV2/](DvnsLean/RepertiV2) | i 3.034 teoremi della v2; il commento di ogni teorema riporta id del comma, tipo di errore e frase citata |
| [note_ufficiali.json](risultati/note_ufficiali.json) | 4 note ufficiali di Normattiva in cui il legislatore cita la norma sbagliata (non nel conteggio) |

Nei file, `grado` vale `certo` o `probabile` e `verifica` vale `online`, `copia_ufficiale` o `lettura_manuale`. I link a Normattiva portano all'articolo nella versione vigente all'8 dicembre 2026 (Normattiva non ha link ai singoli commi, quindi il comma è indicato in `dove`).

## Cosa si potrebbe semplificare

- **982 rinvii da correggere** nel diritto in vigore (605 statali, 377 regionali). Altri 137 (68 statali, 69 regionali) sono salvati da una clausola di corrispondenza e non vanno corretti. Molti si possono correggere in blocco, per esempio i 119 statali che puntano ad articoli abrogati dal d.lgs. 93/2016.
- **Circa 550 articoli in vigore con soli termini scaduti**, candidati all'abrogazione (654 candidati, precisione 17 su 20).
- **Catene di rinvii.** Per applicare un articolo statale si apre in mediana 1 atto, che diventa 2 seguendo i rinvii degli articoli citati. Il 12,6% degli articoli porta a più di 10 atti.
- **Peso burocratico.** È un'ipotesi e non attribuiamo cifre in euro agli errori trovati. Nella v1 un terzo dei rinvii rotti in vigore (371 su 1.130) stava in atti che toccano imprese e lavoro. L'indicatore va ricalcolato sul corpus dopo l'aggiornamento dell'11 dicembre 2026. Le misure ufficiali in euro sono citate solo come contesto, con la fonte, in [risultati/peso_burocratico.json](risultati/peso_burocratico.json).

## Costruire e verificare

```
lake build
```

Serve [elan](https://github.com/leanprover/elan). La versione di Lean è fissata in [lean-toolchain](lean-toolchain) (Lean 4.36.0, solo la libreria standard). Il comando verifica i modelli, gli esempi, i 1.647 teoremi della v1 e i 3.034 della v2, senza `sorry` e senza `native_decide`. Per compilare solo gli errori si usa `lake build DvnsLeanReperti` (v1) o `lake build DvnsLeanRepertiV2` (v2). Per rigenerare i dati dalle fonti vedi [RIPRODURRE.md](RIPRODURRE.md).

## Limiti

- La copertura regionale è parziale e cambia da Regione a Regione, quindi il numero di errori trovati non misura la qualità di un legislatore regionale. Le lacune note sono Bolzano (pagine non leggibili), Abruzzo (solo una copia archiviata del sito ufficiale), Campania (nessun link per articolo), Sardegna (stato vigente non affidabile), Toscana (molti testi solo originali).
- Per i testi solo originali (senza testo consolidato) gli errori sono "probabili", perché le modifiche successive possono non essere visibili.
- La classe più debole è "termine scaduto alla pubblicazione" (precisione 16 su 22 sul campione letto).
- Gli atti abrogati senza nota datata sfuggono ai controlli.
- La stima a scala piena è un'estrapolazione da 400 commi, con intervallo di confidenza ampio.
- La v2 copre solo i commi statali. Nella prima fase lettore e giudice sono modelli linguistici, e ogni errore contato è stato poi confermato su Normattiva. I modelli decidono anche quali rinvii abrogati sono errori: contano solo i casi su cui due modelli diversi concordano.
- I rinvii a fonti esterne (UE, codici non nel corpus) non sono controllati.

## Licenza e fonti

- Codice (Lean e script): **GNU Affero GPL v3** con condizioni aggiuntive, vedi [LICENSE](LICENSE). Per uso proprietario senza gli obblighi AGPL, vedi [COMMERCIAL.md](COMMERCIAL.md).
- Dati in `risultati/` (conteggi, classificazioni, teoremi): **CC BY 4.0**, vedi [LICENSE-DATI](LICENSE-DATI).
- I testi di legge sono atti ufficiali (art. 5, legge 633/1941). Le brevi frasi citate nei file restano soggette alle condizioni della fonte da cui provengono. Elenco e licenze sono in [FONTI.md](FONTI.md). Normattiva rilascia i suoi dati con licenza CC BY 4.0 dal 1° gennaio 2026.
- Il testo che fa fede è quello della Gazzetta Ufficiale.

## English summary

DVNS Law is an experiment by Dove Vanno I Nostri Soldi, inspired by [Lexifina's work on US law](https://github.com/lexifina/lean-us-law). It models Italian state and regional law in Lean 4 and looks for logical and formal faults, mostly cross-references to repealed provisions. As of 8 December 2026, it has analysed 245,190 acts (96.9% of all Italian law since 1861, 95.4% of law in force), 1,647 published faults (770 in state law in force, 302 in repealed state law, 575 in regional law), each backed by a Lean theorem checked by the kernel and by the official text. We estimate between about 9,000 and 32,900 subsections in force contain such a fault (central estimate 17,400, extrapolated from a sample). Version 2 checked all 116,748 state subsections behind that estimate and certified a fault in 3,002 of them (3,034 Lean theorems: repealed cross-references, wrong dates, references to articles or acts that do not exist, repeated words), none already among the 1,647. This is a lower bound; details are in [contributi/v2/REPORT.md](contributi/v2/REPORT.md). The project page and full report are on [dovevannoinostrisoldi.com/studi/dvns-law](https://dovevannoinostrisoldi.com/studi/dvns-law). Results are in [risultati/](risultati/). Build with `lake build`.

The project now has a second part: the full amendment history of Italian state law. As of 23 December 2026 it covers 205,125 acts since 1861 and 351,421 versions, compared word by word, with 165,618 links between changes and the laws that made them. The results are on [dovevannoinostrisoldi.com/dvns-law/normativa](https://dovevannoinostrisoldi.com/dvns-law/normativa). The code will be published in this repository in January 2027.
