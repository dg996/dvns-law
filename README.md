# DVNS Law

**Il diritto italiano in Lean 4.** Il diritto statale e regionale, in vigore e storico, scritto in modo che Lean possa controllare cosa dice di se stesso e trovare dove sbaglia: soprattutto rinvii a norme che non esistono più.

[![Lean 4.36.0](https://img.shields.io/badge/Lean-4.36.0-blue)](lean-toolchain)
[![Codice: MIT](https://img.shields.io/badge/codice-MIT-green)](LICENSE)
[![Dati: CC BY 4.0](https://img.shields.io/badge/dati-CC%20BY%204.0-lightgrey)](LICENSE-DATI)

> **Esperimento.** Prototipo di ricerca di [Dove Vanno I Nostri Soldi](https://dovevannoinostrisoldi.com), non un parere legale e non un elenco ufficiale. Gli errori «certi» sono confermati sul testo ufficiale. Quelli «probabili» vanno ancora verificati.

**Dove trovare i risultati**

- Pagina del progetto: [dovevannoinostrisoldi.com/studi/dvns-law](https://dovevannoinostrisoldi.com/studi/dvns-law) (in arrivo)
- Report completo: [dovevannoinostrisoldi.com/studi/dvns-law/report](https://dovevannoinostrisoldi.com/studi/dvns-law/report) (in arrivo)
- Avanzamento: [issue #995](https://github.com/Italian-Builders-Org/DoveVannoINostriSoldi/issues/995)
- Sito e codice del sito: [dovevannoinostrisoldi.com](https://dovevannoinostrisoldi.com) · [Italian-Builders-Org/DoveVannoINostriSoldi](https://github.com/Italian-Builders-Org/DoveVannoINostriSoldi)
- Tutti gli errori in questo repository: [risultati/](risultati/)

Ispirato a [Lexifina](https://github.com/lexifina/lean-us-law) e al suo articolo [Logical errors in US law](https://lexifina.com/blog/logical-errors-in-us-law). Data di riferimento: 8 dicembre 2026.

| Errori pubblicati | Diritto italiano analizzato | Commi in vigore con un errore | Anni da cui i rinvii sono rotti |
|---:|---:|---:|---:|
| **1.658** | **96,9%** | **circa 17.400** (stima) | **12,7** (mediana) |
| ognuno con un teorema Lean | dal 1861; 95,4% di quello in vigore | tra 9.000 e 32.900 | rinvii statali in vigore |

**Come si leggono questi numeri.** I 1.658 errori sono quelli che i controlli automatici sanno riconoscere (soprattutto rinvii a norme abrogate), provati in Lean e confermati uno per uno sul testo ufficiale: sono un minimo, non il totale. Il 96,9% dice quanta parte del diritto è passata da questi controlli. La stima di circa 17.400 commi viene da un'altra misura: abbiamo letto per intero, due volte, un campione casuale di 400 commi con rinvii (200 statali e 200 regionali) e trovato errori in 11 statali e 12 regionali, cioè circa il 5,5% e il 6%. Applicata a tutti i commi in vigore con rinvii, quella quota dà circa 17.400, con un intervallo ampio (9.000-32.900) perché il campione è piccolo.

## Contenuto

- [Risultati in breve](#risultati-in-breve)
- [Classi di errore](#classi-di-errore)
- [Come si prova un errore in Lean](#come-si-prova-un-errore-in-lean)
- [Come sono stati verificati](#come-sono-stati-verificati)
- [File dei risultati](#file-dei-risultati)
- [Cosa si potrebbe semplificare](#cosa-si-potrebbe-semplificare)
- [Costruire e verificare](#costruire-e-verificare)
- [Limiti](#limiti)
- [Licenza e fonti](#licenza-e-fonti)
- [English summary](#english-summary)

## Risultati in breve

| Blocco | Atti nel blocco | Analizzati | Quota | Errori pubblicati |
|---|---:|---:|---:|---:|
| Statale in vigore | 76.921 | 76.844 | 99,9% | 781 |
| Statale abrogato (analisi storica) | 123.235 | 123.234 | 100,0% | 302 |
| Regionale (leggi regionali e delle Province autonome) | circa 52.800 | 45.112 | 85,5% | 575 |
| **Totale** | **circa 252.900** | **245.190** | **96,9%** | **1.658** |

Degli errori pubblicati 1.054 sono certi e 604 probabili. Gli errori pubblicati sono un limite inferiore: una doppia lettura di 200 commi statali e 200 regionali ne trova nel 5,5% e nel 6,0% dei commi con rinvii, e da lì viene la stima. Per le Regioni la quota di copertura è un ordine di grandezza (i testi con articoli riconoscibili sono il 60,1%). Dettagli, fonti dei totali e metodo della stima: [METODO.md](METODO.md) e [risultati/copertura.json](risultati/copertura.json).

I 681 rinvii dello Stato in vigore che puntano a una norma abrogata sono rotti, in mediana, da 12,7 anni (massimo 74,4; 510 sopra i 10 anni), contati dall'abrogazione del bersaglio all'8 dicembre 2026.

## Classi di errore

| Classe | Cosa vuol dire | Statale in vigore | Statale abrogato | Regionale |
|---|---|---:|---:|---:|
| Rinvio a norma abrogata | una norma rimanda a un articolo che non esiste più | 681 | 297 | 446 |
| Rinvio a disposizione inesistente | rimanda a un articolo o comma che non c'è | 3 | | |
| Data impossibile | "31 aprile", "30 febbraio" | 10 | 5 | 9 |
| Parola ripetuta | "di di", "di cui di cui" | 60 | | 120 |
| Termine già scaduto alla pubblicazione | un termine che non si poteva rispettare | 17 | | |
| Rinvio che si romperà nel 2027 | rimanda a una norma con abrogazione già programmata | 9 | | |
| Due articoli con lo stesso numero | numerazione doppia | 1 | | |
| **Totale** | | **781** | **302** | **575** |

Esempio: l'[art. 32, comma 5, del d.lgs. 82/2005](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2005-03-07;82~art32!vig=2026-12-08) (Codice dell'amministrazione digitale) rimanda all'"informativa prevista dall'articolo 13 del decreto legislativo 30 giugno 2003, n. 196", ma l'[art. 13 del Codice privacy](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2003-06-30;196~art13!vig=2026-12-08) è stato abrogato dal [d.lgs. 101/2018](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2018-08-10;101). Altri esempi in [METODO.md](METODO.md); quelli con la correzione proposta sono in [docs/primo-giro-statale.md](docs/primo-giro-statale.md).

## Come si prova un errore in Lean

Ogni disposizione diventa un valore Lean ([DvnsLean/Model.lean](DvnsLean/Model.lean)) e la regola è una funzione: un rinvio deve puntare a una disposizione che esiste ed è in vigore.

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

Gli errori sulle leggi abrogate usano la stessa regola riferita a una data ([DvnsLean/Storico.lean](DvnsLean/Storico.lean)), quelli sul testo (date impossibili, parole ripetute, termini scaduti) le funzioni di [DvnsLean/Testo.lean](DvnsLean/Testo.lean). I 1.658 teoremi, uno per errore, sono in [DvnsLean/Reperti/](DvnsLean/Reperti).

Un teorema prova un'affermazione sul testo *come è stato letto* (per esempio: "questo rinvio punta a un articolo che il testo ufficiale dà per abrogato"). Non prova che la lettura sia giusta: per questo c'è il passo successivo.

## Come sono stati verificati

1. **Prova Lean** su fatti estratti dal testo ufficiale.
2. **Verifica sul testo ufficiale**: ogni frase è stata ricontrollata sulle pagine pubbliche di Normattiva o delle Regioni (1.103 errori), sulla copia del testo ufficiale pubblicata dalla banca dati regionale (540) o a mano (15).
3. **Lettura a mano di campioni** per misurare la precisione di ogni classe: si pubblicano solo le classi con precisione alta, le altre restano conteggi.
4. **Doppia lettura di 200 commi statali e 200 regionali** per stimare gli errori che i controlli automatici non vedono. Le due letture sono fatte dallo stesso agente AI, quindi l'indipendenza è limitata e l'accordo è un limite superiore.
5. **Esclusioni prudenti**: quello che non era conclusivo non è pubblicato (per esempio 170 casi statali con verifica online non conclusiva; 750 casi regionali probabili tenuti solo come conteggio). Il dettaglio è in [risultati/riepilogo.json](risultati/riepilogo.json).

**Certo** vuol dire provato da Lean, verificato sul testo ufficiale e in una classe con precisione misurata alta. **Probabile** vuol dire superati gli stessi filtri ma con una precisione misurata più bassa o con testo citante solo originale.

## File dei risultati

| File | Contenuto |
|---|---|
| [errori.csv](risultati/errori.csv) e [errori.json](risultati/errori.json) | tutti i 1.658 errori: id, blocco, categoria, grado, ente, atto citante, frase esatta, rinvio, link al testo che cita, alla norma citata e all'atto abrogante, tipo di verifica, teorema Lean |
| [riepilogo.json](risultati/riepilogo.json) | totali per blocco e categoria, esclusi, teoremi Lean |
| [copertura.json](risultati/copertura.json) | atti totali e analizzati, quote, stima a scala piena con metodo |
| [lettura_doppia.json](risultati/lettura_doppia.json) e [lettura_doppia_regioni.json](risultati/lettura_doppia_regioni.json) | le due letture dei 400 commi campione |
| [semplificazione.json](risultati/semplificazione.json) | 1.130 rinvii da correggere raggruppati per atto abrogante, articoli con soli termini scaduti |
| [peso_burocratico.json](risultati/peso_burocratico.json) | indicatori indiretti sul peso burocratico, con le misure ufficiali citate come contesto |
| [note_ufficiali.json](risultati/note_ufficiali.json) | 4 note ufficiali di Normattiva in cui il legislatore cita la norma sbagliata (non nel conteggio) |

Nei file, `grado` vale `certo` o `probabile` e `verifica` vale `online`, `copia_ufficiale` o `lettura_manuale`. I link a Normattiva portano all'articolo nella versione vigente all'8 dicembre 2026 (Normattiva non ha link ai singoli commi: il comma è indicato in `dove`).

## Cosa si potrebbe semplificare

- **1.130 rinvii da correggere** nel diritto in vigore (684 statali, 446 regionali). Molti si chiudono in blocco: 119 statali puntano ad articoli abrogati dal d.lgs. 93/2016.
- **Circa 550 articoli in vigore con soli termini scaduti**, candidati all'abrogazione (654 candidati, precisione 17 su 20).
- **Catene di rinvii**: per applicare un articolo statale si apre in mediana 1 atto, che diventa 2 seguendo i rinvii degli articoli citati; il 12,6% degli articoli porta a più di 10 atti.
- **Peso burocratico: ipotesi, non misura.** Non attribuiamo nessuna cifra in euro agli errori trovati. Un terzo dei rinvii rotti in vigore (371 su 1.130) sta in atti che toccano imprese e lavoro; le misure ufficiali in euro sono citate solo come contesto, con la fonte, in [risultati/peso_burocratico.json](risultati/peso_burocratico.json).

## Costruire e verificare

```
lake build
```

Serve [elan](https://github.com/leanprover/elan); la versione di Lean è fissata in [lean-toolchain](lean-toolchain) (Lean 4.36.0, solo la libreria standard). Il comando verifica i modelli, gli esempi e tutti i 1.658 teoremi; nessun `sorry`, nessun `native_decide`. Per i soli errori: `lake build DvnsLeanReperti`. Come rigenerare i dati dalle fonti: [RIPRODURRE.md](RIPRODURRE.md).

## Limiti

- La copertura regionale è parziale e diversa da Regione a Regione: più errori trovati non vuol dire un legislatore peggiore. Lacune note: Bolzano (pagine non leggibili), Abruzzo (solo una copia archiviata del sito ufficiale), Campania (nessun link per articolo), Sardegna (stato vigente non affidabile), Toscana (molti testi solo originali).
- Per i testi solo originali (senza testo consolidato) gli errori sono "probabili": modifiche successive possono non essere visibili.
- La classe più debole è "termine scaduto alla pubblicazione" (precisione 16 su 22 sul campione letto).
- Gli atti abrogati senza nota datata sfuggono ai controlli.
- La stima a scala piena è un'estrapolazione da 400 commi, con intervallo di confidenza ampio.
- I rinvii a fonti esterne (UE, codici non nel corpus) non sono controllati.

## Licenza e fonti

- Codice (Lean e script): **MIT**, vedi [LICENSE](LICENSE).
- Dati in `risultati/` (conteggi, classificazioni, teoremi): **CC BY 4.0**, vedi [LICENSE-DATI](LICENSE-DATI).
- I testi di legge sono atti ufficiali (art. 5, legge 633/1941). Le brevi frasi citate nei file restano soggette alle condizioni della fonte da cui provengono: elenco e licenze in [FONTI.md](FONTI.md). Normattiva rilascia i suoi dati con licenza CC BY 4.0 dal 1° gennaio 2026.
- Il testo che fa fede è quello della Gazzetta Ufficiale.

## English summary

**DVNS Law: Italian law in Lean 4.** An experiment by Dove Vanno I Nostri Soldi, inspired by [Lexifina's work on US law](https://github.com/lexifina/lean-us-law). It models Italian state and regional law in Lean 4 and looks for logical and formal faults, mostly cross-references to repealed provisions. As of 8 December 2026: 245,190 acts analysed (96.9% of all Italian law since 1861, 95.4% of law in force), 1,658 published faults (781 in state law in force, 302 in repealed state law, 575 in regional law), each backed by a Lean theorem checked by the kernel and by the official text. We estimate between about 9,000 and 32,900 subsections in force contain such a fault (central estimate 17,400; an estimate, not a measurement). The project page and full report are coming soon on [dovevannoinostrisoldi.com/studi/dvns-law](https://dovevannoinostrisoldi.com/studi/dvns-law). Results: [risultati/](risultati/). Build: `lake build`.
