# Il primo giro: atti statali in vigore

> **Documento storico.** Descrive il primo giro di analisi (solo atti statali in vigore, 918 errori pubblicati allora). I numeri finali, che includono anche le leggi abrogate e le leggi regionali, sono nel [README](../README.md) e in [METODO.md](../METODO.md); alcune classi sono state riviste dopo questo primo giro, quindi i conteggi qui sotto non vanno sommati a quelli finali. La stima a scala piena è stata rifatta su tutto il diritto in vigore: vedi `risultati/copertura.json`.

## 1. Come abbiamo modellato la legge in Lean

- Ogni atto è un valore `Atto`: abrogato o no, un albero di ricerca di `Articolo` (designazione, abrogato, commi numerati, commi in vigore, commi abrogati), gli articoli negli allegati e due bandiere di prudenza (`verificabile`, `allegatiOpachi`).
- Una designazione è un numero: `numero*100 + suffisso` (bis=2, ter=3, ...), quindi "art. 2-quaterdecies" vale 214.
- Ogni rinvio è `⟨id, articolo, comma⟩`. La regola sta in una funzione, `esito`: un rinvio deve puntare a una disposizione che esiste ed è in vigore. Gli esiti sono `ok`, `attoAbrogato`, `articoloInesistente`, `articoloAbrogato`, `commaInesistente`, `commaAbrogato`, `nonVerificabile`.
- Per ogni atto citante il generatore scrive un teorema `guasti b_<atto> [rinvii] = [(id, esito) ...]` e Lean lo verifica con `decide +kernel`: il risultato non dipende dal nostro codice Python ma dal kernel.
- Numerazione: `duplicati`, `salti` e `duplicatiS` (su designazioni testuali).

Il modello è in [DvnsLean/Model.lean](DvnsLean/Model.lean), gli esempi in [DvnsLean/Esempi.lean](DvnsLean/Esempi.lean).

## 2. Tipi di errore

| Classe | Sottotipo | Certi | Probabili |
|---|---|---:|---:|
| Rinvio rotto | rinvio ad articolo abrogato | 171 | 491 |
| Rinvio rotto | rinvio a comma abrogato | 0 | 89 |
| Rinvio rotto | rinvio ad articolo che non esiste | 0 | 8 |
| Rinvio rotto | rinvio a comma che non esiste | 0 | 7 |
| Numerazione | due articoli con la stessa designazione | 1 | 0 |
| Nota ufficiale | l'atto modificante cita la norma sbagliata | 2 | 0 |
| Nota ufficiale | modifica o abrogazione applicata per errore | 2 | 0 |
| Testo | termine già scaduto alla pubblicazione | 0 | 26 |
| Testo | parola ripetuta ("di di", "la la") | 0 | 109 |
| Lint 2027 | rinvio a norma che sarà abrogata, senza articolo corrispondente | 0 | 12 |
| **Totale** | | **176** | **742** |

**Certo** vuol dire: provato da Lean sul testo vigente, confermato da una seconda lettura indipendente, verificato sul file XML ufficiale, in una classe con precisione misurata del 100% sul campione. **Probabile** vuol dire: superati gli stessi filtri ma (a) il testo citante su Normattiva è solo quello originale, quindi modifiche successive non sono visibili, oppure (b) la precisione misurata è sotto il 100%.

## 3. Come abbiamo trovato ogni errore

| Metodo | Errori | Precisione su campione letto a mano |
|---|---:|---|
| Prova Lean + seconda lettura indipendente + verifica sul testo XML | 766 rinvii | articolo abrogato, testo vigente: 20/20. Comma abrogato, testo vigente: 10/12. Articolo abrogato, solo originale: 11/12. Comma abrogato, solo originale: 9/10 |
| Prova Lean + nota ufficiale | 1 (doppio 298-bis) | confermato dalla nota |
| Nota ufficiale Normattiva letta a mano | 4 | 4/4 |
| Script + lettura a campione | 135 (26 termini scaduti, 109 parole ripetute) | 16/22 e 20/22 |
| Confronto con le versioni future + tabella di corrispondenza | 12 | da verificare a mano |

Imbuto dei rinvii ad articolo abrogato: 7.261 esiti `articoloAbrogato` provati da Lean, 1.955 dopo la seconda lettura indipendente (il lettore deve ritrovare nel testo lo stesso atto e la stessa disposizione del link), 673 dopo i filtri sul contesto (testo tra virgolette, disposizioni di modifica, rinvii storici espliciti, articolo trovato nel testo grezzo), 662 dopo i filtri finali sulle note editoriali.

**Controlli scartati perché non robusti** (non pubblicati):
- conteggi annunciati ("i seguenti tre commi") contro gli elenchi: 0/7 veri;
- rinvii interni ("articolo N del presente decreto"): la maggior parte sono testi di altri atti citati tra virgolette o leggi di conversione; precisione bassa;
- salti di numerazione: 10 casi, tutti assenti anche nel file grezzo, ma senza la Gazzetta Ufficiale non si distingue un salto vero da un testo incompleto su Normattiva;
- importi in lire: 5.414 importi in 426 atti consolidati, ma il Reg. (CE) 974/98 e l'art. 51 del d.lgs. 213/1998 li convertono per legge in euro. È obsolescenza, non un errore logico.

## 4. Da dove vengono gli errori

Per i 171 errori certi l'atto che ha rotto il rinvio è indicato dalla nota ufficiale ("ARTICOLO ABROGATO DAL ...").
- **167 su 171 si sono rotti dopo**: il rinvio era giusto quando è stato scritto, poi un atto successivo ha abrogato il bersaglio senza aggiornare chi lo citava. Mediana: 9 anni tra la norma che cita e l'abrogazione.
- **4 erano già rotti alla nascita**: la norma citava un articolo già abrogato (per esempio il d.P.R. 23 maggio 2001, n. 316, art. 12, cita l'art. 44 del d.lgs. 80/1998, abrogato due mesi prima dal d.lgs. 165/2001).
- 59 atti diversi hanno rotto i 171 rinvii. I più frequenti: d.lgs. 93/2016 (18, art. 36 del R.D. 2440/1923 sulla contabilità di Stato), d.lgs. 101/2018 (14, articoli del Codice privacy), d.lgs. 267/2000 (11), L. 167/2025 (11, art. 20 della L. 59/1997), d.P.R. 322/1998 (9), d.lgs. 151/2001 (9).

## 5. Esempi

Per ogni esempio: il testo, l'errore, la correzione. I link portano all'articolo su Normattiva nella versione vigente all'8/12/2026 (Normattiva non ha link ai singoli commi, il comma è indicato).

1. **Codice dell'amministrazione digitale e privacy.** [D.lgs. 7 marzo 2005, n. 82, art. 32, comma 5](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2005-03-07;82~art32!vig=2026-12-08): "fornendo l'informativa prevista dall'articolo 13 del decreto legislativo 30 giugno 2003, n. 196".
   *Errore:* l'[art. 13 del Codice privacy](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2003-06-30;196~art13!vig=2026-12-08) è abrogato dal [d.lgs. 10 agosto 2018, n. 101](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2018-08-10;101). *Correzione:* rinviare all'art. 13 del Regolamento (UE) 2016/679. Prova Lean: `privacy_art13_abrogato` in `DvnsLean/Esempi.lean`.
2. **SISTRI.** [D.M. ambiente 30 marzo 2016, n. 78, art. 4, comma 1](https://www.normattiva.it/uri-res/N2Ls?urn:nir:ministero.ambiente.e.tutela.territorio.e.mare:decreto:2016-03-30;78~art4!vig=2026-12-08): "Sono tenuti ad aderire al SISTRI i soggetti indicati dall'articolo 188-ter, comma 1, del decreto legislativo 3 aprile 2006, n. 152".
   *Errore:* l'[art. 188-ter del Codice dell'ambiente](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-03;152~art188ter!vig=2026-12-08) è abrogato dal [d.lgs. 3 settembre 2020, n. 116](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2020-09-03;116). *Correzione:* abrogare la norma o riscriverla sul nuovo registro elettronico (RENTRI).
3. **Due articoli 298-bis.** Nel [Codice dell'ambiente](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-03;152~art298bis!vig=2026-12-08) ci sono due articoli 298-bis. Nota ufficiale: "il D.Lgs. 4 marzo 2014, n. 46 ha introdotto l'art. 298-bis senza tener conto che la L. 6 agosto 2013, n. 97 aveva gia' introdotto un articolo con la medesima numerazione".
   *Correzione:* rinumerare uno dei due (per esempio 298-ter). Prova Lean: `tua_duplicati` in `DvnsLean/Gen/Numerazione.lean`.
4. **Il legislatore cita l'articolo sbagliato.** [D.P.R. 24 aprile 1982, n. 335](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:1982-04-24;335!vig=2026-12-08), nota ufficiale: "Il D.Lgs. 28 febbraio 2001, n. 53, citando erroneamente l'art. 24-sexies, anziche' l'art. 24-quinquies.1 del presente D.P.R., ha disposto ... la modifica dell'art. 24-sexies".
   *Correzione:* una norma di interpretazione che riferisca la modifica al 24-quinquies.1.
5. **Contabilità di Stato.** [D.P.R. 20 gennaio 1973, n. 116, art. 34](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:1973-01-20;116~art34!vig=2026-12-08): "somme mantenute nel conto dei residui ai sensi dell'articolo 36 del regio decreto 18 novembre 1923, n. 2440".
   *Errore:* l'[art. 36 del R.D. 2440/1923](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:regio.decreto:1923-11-18;2440~art36!vig=2026-12-08) è abrogato dal [d.lgs. 12 maggio 2016, n. 93](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2016-05-12;93). Altri 17 testi vigenti hanno lo stesso rinvio. Molti sono norme transitorie esaurite: errore vero, impatto basso.
6. **Libro e titolo invertiti** (trovato solo dalla lettura a mano). [D.P.R. 5 ottobre 2010, n. 207, art. 93, comma 1](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:2010-10-05;207~art93!vig=2026-12-08): "ai sensi del libro V del titolo V, capi 3 e seguenti del codice civile".
   *Errore:* nel codice civile i titoli stanno dentro i libri; le società sono nel titolo V del libro V. *Correzione:* "del titolo V del libro V, capi III e seguenti".
7. **Rinvio a un articolo rinumerato** (trovato solo dalla lettura a mano). [D.lgs. 24 giugno 1998, n. 213, art. 18, comma 10](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:1998-06-24;213~art18!vig=2026-12-08): "Relativamente alle stabili organizzazioni all'estero continua ad applicarsi il secondo comma, secondo periodo, dell'articolo 76 del decreto del Presidente della Repubblica 22 dicembre 1986, n. 917".
   *Errore:* dopo la riforma del 2004 l'[art. 76 del TUIR](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:1986-12-22;917~art76!vig=2026-12-08) si intitola "Periodo d'imposta" e non parla di stabili organizzazioni: il rinvio esiste ma punta al contenuto sbagliato, e Lean lo considera valido. *Correzione:* rinviare all'articolo che oggi contiene la regola (art. 110 TUIR).
8. **Refuso.** [L. 23 dicembre 2000, n. 388, art. 50, comma 8](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:legge:2000-12-23;388~art50!vig=2026-12-08): "Resta fermo quanto previsto dall'articolo 19. comma 4, della legge 23 dicembre 1999, n. 488". Il punto al posto della virgola rende il rinvio illeggibile per una macchina.

**Verifica dei link.** Per 10 errori presi a caso abbiamo aperto i due link (norma che cita e norma citata): 20 link su 20 portano all'articolo giusto e mostrano il testo atteso. Abbiamo aperto anche i link degli esempi 6, 7 e 8. Il CSV e il JSON contengono per ogni errore: `link_citante`, `link_bersaglio`, `link_abrogante` e `citazione` (la frase esatta).

## 6. Lint: cosa si rompe il 1° gennaio 2027

Su Normattiva ci sono già 122 atti con una versione che entrerà in vigore entro il 1° gennaio 2027. Ricontrollando i rinvii oggi validi contro quelle versioni:
- 2.255 rinvii in testi vigenti punteranno a norme abrogate (1.537 al vecchio TUIR, d.P.R. 917/1986, sostituito dal d.lgs. 19 giugno 2026, n. 117; 243 al d.lgs. 241/1997; altri a d.lgs. 218/1997, 472/1997, 545/1992).
- I nuovi testi unici fiscali contengono una clausola: il rinvio a una disposizione abrogata "si intende alle corrispondenti disposizioni del presente testo unico, come riportate da ciascun articolo". Abbiamo ricostruito la tabella di corrispondenza dalle rubriche (per il TUIR 200 articoli). 1.534 rinvii all'atto intero e 703 rinvii ad articoli hanno un corrispondente.
- **12 rinvii non hanno un corrispondente nelle rubriche** (per esempio art. 25 del d.lgs. 241/1997, art. 5-ter del d.lgs. 218/1997, art. 168-bis del TUIR): da verificare prima del 2027.

## 7. Limiti

- **Copertura.** Solo 4.917 dei 76.844 atti vigenti hanno su Normattiva il testo consolidato; per gli altri 71.927 vediamo solo il testo originale. Per questo gli errori in quei testi sono "probabili".
- **Leggi regionali.** Non incluse in questa versione.
- **Clausole di rinvio generali.** Un rinvio ad articolo abrogato può essere salvato da una clausola dell'atto abrogante ("i riferimenti a ... si intendono a ..."). L'abbiamo controllato solo per i testi unici fiscali del 2027.
- **Norme esaurite.** Alcuni rinvii rotti stanno in norme transitorie già esaurite: l'errore formale c'è, l'effetto pratico no.
- **Rinvii non controllati.** 75.601 rinvii a fonti esterne (UE, codici non nel corpus), 36.605 ad atti non presenti nel corpus, 1.783 a file ufficiali illeggibili, 3.026 frammenti non interpretabili, 7.177 dentro testo tra virgolette.
- **Designazioni decimali** (art. 35.1, 25-bis.1) escluse dal controllo numerico dei duplicati.
- **Lettura a mano** solo su un campione di 200 commi (vedi sezione 8).

**Cause note di falsi positivi** (tutte gestite da un filtro, salvo dove indicato): link di Normattiva sbagliati (atto o articolo diverso dal testo); note editoriali e "AGGIORNAMENTO"; rinvii alla legge di conversione; codici e articoli negli allegati; commi non numerati; commi accorpati o testo perso nel formato Akoma Ntoso; testo di modifica tra virgolette; disposizioni di modifica già eseguite; atti che abrogano se stessi; versioni future scambiate per vigenti; testi solo originali (non gestibile, da qui "probabile"); file ufficiali troncati; rinvii impliciti ("la legge citata", non gestiti); tabelle e testo da OCR (parole ripetute).

## 8. Doppia lettura a mano di 200 commi

Campione: 200 commi estratti a caso (seme fisso) tra i 52.541 commi vigenti con testo consolidato e almeno un rinvio. Due letture fatte da un agente AI:
- **Lettura 1:** in ordine, con l'esito dei controlli automatici accanto a ogni rinvio.
- **Lettura 2:** ordine mescolato, senza esiti automatici e senza le note della lettura 1, solo testo e rubrica dell'articolo citato.

| | Lettura 2: problema | Lettura 2: nessun problema |
|---|---:|---:|
| **Lettura 1: problema** | 19 | 3 |
| **Lettura 1: nessun problema** | 3 | 175 |

Accordo 97% (194 su 200), kappa di Cohen 0,85. Attenzione: le due letture sono dello stesso agente, quindi l'indipendenza è limitata; il kappa è un limite superiore.

Problemi su cui le due letture concordano (19 commi):
- 6 rinvii a norme abrogate (per esempio IRRE soppressi, art. 76 d.lgs. 300/1999; L. 675/1996; D.P.R. 318/1997; art. 25 L. 468/1978);
- 5 rinvii superati ma salvati da una clausola di corrispondenza (d.lgs. 29/1993, legge fallimentare, vecchio codice appalti);
- 4 refusi (3 nel testo di legge, 1 in una nota di Normattiva);
- 2 errori di rinvio che nessun controllo automatico vede (esempi 6 e 7);
- 1 nome superato (EMEA, oggi EMA).

Cosa ci dice sui controlli automatici:
- dei 6 rinvii a norme abrogate, 3 erano già tra i 918 errori pubblicati; gli altri 3 rinviano ad atti interi abrogati, una classe che non pubblichiamo perché ha troppi falsi positivi;
- falsi positivi trovati: articoli o commi aggiunti dalla legge di conversione e assenti dal testo del decreto-legge; atti segnati come abrogati nei dati ma abrogati solo dal 2027; atti che non sono nel nostro corpus (d.lgs. 165/2001, TUB, TUF, Codice delle assicurazioni);
- la lettura a mano trova errori di tipo diverso (rinvio al contenuto sbagliato, libro e titolo invertiti, refusi) che un controllo di esistenza non può trovare.


