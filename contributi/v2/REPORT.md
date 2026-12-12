# DVNS Law v2: errori certificati nei 116.748 commi statali

Un esperimento, non un parere legale. Una parte delle letture e dei giudizi è fatta da modelli linguistici. Nel conteggio finale entra solo un errore che soddisfa tre condizioni:

- è confermato sul testo pubblicato su Normattiva;
- ha un teorema Lean;
- il teorema è compilato nella CI del repository e supera il controllo degli assiomi.

## In breve

- **Corpus.** 116.748 commi di 10.427 atti statali. È la stessa base su cui la v1 stimava gli errori statali: 52.541 commi con testo consolidato e 64.207 con il solo testo originale.
- **Risultato.** 3.002 commi hanno almeno un errore certificato, il 2,57% del corpus. I teoremi sono 3.034, perché alcuni commi contengono due errori di tipo diverso.
- **Niente doppioni con la v1.** 88 commi avevano già un errore pubblicato nella v1, nello stesso atto e nella stessa posizione. Non sono contati.
- **Confronto con la stima.** La v1 stimava 6.421 commi statali con errore, con intervallo 2.623-14.258 (`contributi/lettura_indipendente/REPORT.md`). Le due cose vanno lette insieme:
  - i 3.002 commi sono un conteggio, non una stima;
  - restano fuori i tipi di errore che Lean non può certificare e 3.766 rinvii che nessuna regola automatica separa con sicurezza.

| Tipo di errore | Teoremi | Cosa dice il teorema |
|---|---:|---|
| Rinvio ad atto, articolo o comma abrogato | 2.177 | All'8 dicembre 2026 il rinvio punta a una norma già abrogata (regola `esitoAl`, la stessa della v1) |
| Data dell'atto citato sbagliata | 750 | La data citata è diversa da quella ufficiale dell'atto con lo stesso numero, oppure non esiste nel calendario |
| Parola ripetuta | 49 | Il testo contiene due parole o due coppie di parole uguali di seguito |
| Rinvio ad articolo o comma che non esiste | 47 | Il numero citato non è nell'elenco degli articoli o dei commi dell'atto |
| Atto citato che non esiste | 11 | Il numero o l'anno citato è diverso da quello dell'atto vero |
| **Totale** | **3.034** | **3.002 commi** |

## Esempi

Ogni esempio si può controllare sulla pagina Normattiva indicata.

1. **Codice dell'ambiente, atto citato che non esiste.** Il [d.lgs. 152/2006, art. 171](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2006-04-03;152~art171!vig=2026-12-08) cita la "legge 26 giugno 1990, n. 1651". Una legge con quel numero e quella data non c'è. L'atto vero è la [legge 26 giugno 1990, n. 165](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:legge:1990-06-26;165). Teorema `v2_006G0171_art_171__para_1_atto`.
2. **Accordo sindacale delle Forze di polizia, data sbagliata.** Il [d.P.R. 164/2002, art. 12](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:2002-06-18;164~art12!vig=2026-12-08) cita la legge "26 giugno 1975, n. 354". La legge n. 354, sull'ordinamento penitenziario, è del [26 luglio 1975](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:legge:1975-07-26;354). Teorema `v2_002G0177_art_12__para_3_data`.
3. **Codice dell'amministrazione digitale, parola ripetuta.** Il [d.lgs. 82/2005, art. 1](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.legislativo:2005-03-07;82~art1!vig=2026-12-08), comma 1, scrive "firma qualificata basata su un su un sistema di chiavi". Teorema `v2_005G0104_art_1__para_1_ripetuta`.
4. **Vittime del terrorismo, rinvio a una legge abrogata.** Il [d.P.R. 510/1999, art. 4](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:decreto.del.presidente.della.repubblica:1999-07-28;510~art4!vig=2026-12-08), comma 6, rinvia all'articolo 20 della [legge 4 gennaio 1968, n. 15](https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:legge:1968-01-04;15). Quella legge è stata abrogata da un atto del 28 dicembre 2000, la data che il teorema usa. Teorema `v2_000G0001_art_4__para_6_rinvio`.

## Come è stato fatto

Il lavoro ha due fasi. La prima è una lettura con modelli su una parte del corpus. La seconda è una scansione senza modelli di tutti i commi, per le regole che Lean può certificare.

### Fase 1: lettura con modelli (29.813 commi)

- **Lotti.** `prepara_lotti.py` divide il corpus in lotti da 200 commi, ordinati per id, separando testo vigente e testo originale. Un comma troppo lungo viene tagliato e segnato: la fine mancante non conta come errore.
- **Lettura.** Un modello ha letto 29.813 commi (20.133 nel testo originale, 9.680 nel testo vigente) con `istruzioni_lettore.md` e `rubrica.txt`, senza accesso a fonti esterne. `raccogli.py` scarta un lotto se:
  - manca una voce;
  - un esito non è nella rubrica;
  - una citazione non compare nel testo del comma.
- **Giudizio.** I 3.579 candidati sono passati a un secondo modello come giudice, con `istruzioni_giudice.md` (`giudice_regolo.py`, `raccogli_giudizi.py`).
- **Normattiva.** `verifica_normattiva.py` e `riscontro_assenti.py` cercano la citazione sulla pagina ufficiale: articolo in vigore, testo completo dell'atto o versione originale.
- **Esito.** `combina.py` e `esiti_v2.py` uniscono lettura, giudizio e riscontro. I rinvii abrogati incerti passano dalle stesse verifiche della fase 2.

### Fase 2: scansione di tutti i 116.748 commi, senza modelli

`scansione_lean.py` cerca quattro regole e trova 27.016 candidati in 17.400 commi:

| Regola | Candidati |
|---|---:|
| Rinvio a norma abrogata | 25.953 |
| Data diversa da quella ufficiale | 914 |
| Parola ripetuta | 143 |
| Data che non esiste nel calendario | 6 |

I commi già esaminati nella fase 1 non vengono riesaminati. Ogni regola ha poi la sua verifica.

- **Rinvii abrogati** (`verifica_rinvii_completa.py`). Per ogni comma, senza modelli:
  1. il testo del rinvio deve essere ancora nella pagina dell'articolo in vigore (altrimenti il comma è già cambiato e il rinvio è "superato");
  2. si trova l'atto che abroga, dalla nota ufficiale o dalla pagina della norma citata;
  3. nel testo completo di quell'atto si cerca una clausola di corrispondenza ("i riferimenti a ... si intendono fatti a ...").

  I casi rimasti li decidono due modelli in modo indipendente, qwen3.5-122b e mistral-small-4-119b (`prepara_completa.py`, `giudice_rinvii.py`). Un comma è confermato solo se tutti e due dicono "errore". Se ne basta uno, o uno non risponde, resta "da verificare" e non si conta. Su 15.016 commi esaminati:

  | Esito | Commi |
  |---|---:|
  | Non errore | 7.410 |
  | Superato | 1.462 |
  | Da verificare | 3.766 |
  | Confermato | 2.378 |

- **Date** (`verifica_date.py`). Il tipo di atto scritto nel comma deve essere lo stesso dell'atto collegato dalla banca dati. Normattiva, interrogata con la data citata, non deve trovare un atto con quella data. La citazione deve comparire nel testo ufficiale.
- **Parole ripetute** (`verifica_ripetute.py`). La ripetizione deve comparire su Normattiva e tre modelli devono giudicarla un refuso. Sono escluse le forme che i modelli scambiano per refusi:
  - le intestazioni di tabella con maiuscole diverse;
  - il titolo di un punto seguito dal testo.
- **Articoli e commi che non esistono** (`verifica_inesistenti.py`, `filtro_inesistenti.py`, `verifica_commi_data.py`, `verifica_elenchi.py`). Le condizioni:
  - la citazione deve nominare l'atto e la disposizione con la forma "articolo N del ..." e il tipo di atto giusto;
  - per un articolo, il testo completo dell'atto non deve avere l'intestazione "Art. N", in nessuna versione;
  - per un comma, l'etichetta non deve comparire in nessuna versione dell'articolo e la numerazione deve essere continua da 1;
  - i commi dubbi si rileggono sul testo in vigore alla data dell'atto che cita;
  - quattro casi sono stati esclusi dopo un controllo a mano su Normattiva, e sono elencati nel codice (`ESCLUSI`).
- **Atti che non esistono** (`verifica_atti.py`, `verifica_atti_2.py`). Si parte dai 722 atti statali citati che la banca dati non trova. Restano solo le citazioni scritte per intero ("26 giugno 1990, n. 1651") per cui Normattiva conferma che l'atto citato non esiste. Poi si cerca l'atto vero cambiando una sola cifra del numero o dell'anno, con stesso tipo, giorno e mese. Se una delle varianti non si legge, il caso è ambiguo e non si conta. Risultato:
  - 15 atti trovati;
  - 4 erano già contati come errore di data nello stesso comma;
  - restano 11.

### Filtro finale dei rinvii abrogati

Una lettura a campione dei rinvii confermati ha mostrato tre gruppi di commi che non sono errori. `filtro_rinvii.py` li toglie:

| Escluso | Commi | Perché |
|---|---:|---|
| Commi che modificano o convertono un altro atto | 619 | Citano la norma per cambiarla o per convertirla, non per applicarla |
| Principi e criteri direttivi di una delega | 39 | Delega esaurita, il rinvio descrive il mandato |
| Rinvio coperto da una clausola dell'atto che abroga | 114 | L'atto che abroga dice che i richiami alla vecchia norma valgono per la nuova |

Le clausole si cercano nel testo completo dell'atto che abroga. Il numero e l'anno dell'atto citato devono stare nello stesso comma della clausola.

Le clausole principali trovate:

| Atto citato | Atto che lo abroga, con la clausola |
|---|---|
| L. 575/1965 (103 rinvii) | d.lgs. 159/2011, art. 116 |
| L. 1423/1956 (30 rinvii) | d.lgs. 159/2011, art. 116 |
| d.lgs. 109/1992 | d.lgs. 231/2017 |
| d.lgs. 7/1997 | d.lgs. 81/2016 |
| d.P.R. 246/1993 | d.lgs. 106/2017 |
| d.lgs. 626/1994 | d.lgs. 81/2008 |
| d.lgs. 179/2007 | d.lgs. 129/2017 |

Le clausole del d.lgs. 231/2017 e del d.lgs. 129/2017 coprono solo alcuni articoli: escludere quei commi è la scelta prudente.

### Teoremi Lean

`gen_lean_v2.py` scrive un teorema per ogni errore confermato, in `DvnsLean/RepertiV2/`. Usa le regole dei moduli `Storico` e `Testo` della v1 e i fatti registrati nel file dei commi. Ogni teorema si chiude con `decide +kernel`. Non ci sono `sorry` e non c'è `native_decide`.

Un teorema prova un'affermazione sui fatti così come sono stati letti, per esempio che 1651 è diverso da 165, o che una data di abrogazione precede l'8 dicembre 2026. Che i fatti siano giusti lo dicono le verifiche su Normattiva descritte sopra.

## Cosa è stato provato e scartato

- **Un terzo giudice sui rinvii contesi.** gpt-oss-120b sembrava affidabile nella taratura: 29 "errore" su 60 casi in cui gli altri due concordavano sull'errore, 1 su 60 dove concordavano sul contrario. Sui casi contesi, però, una lettura a mano di 26 suoi "errore" ha trovato soprattutto falsi positivi:
  - commi che modificano altri atti;
  - richiami storici;
  - riferimenti generici al codice dei contratti pubblici;
  - rinvii coperti dalla clausola antimafia.

  Non entra nel conteggio.
- **Una regola di data per i 3.766 rinvii da verificare.** Non è stata applicata: non separa con sicurezza i rinvii rotti da quelli voluti.
- **Numerazione.** Salti e doppioni nella numerazione di articoli e commi (`verifica_numerazione.py`). Nessun caso ha superato il controllo sul testo completo dell'atto: 206 articoli originali non si raggiungono su Normattiva.

## Errori confermati ma non contati

Questi errori sono confermati sul testo ufficiale, ma nessuna regola Lean li certifica. Per questo non entrano nel totale.

| Tipo | Commi |
|---|---:|
| Refusi di lingua (accordi, preposizioni, parole sbagliate) | 1.150 |
| Refusi di trascrizione | 240 |
| Rinvio alla norma sbagliata | 80 |
| Rinvio abrogato senza data leggibile dell'atto che abroga | 56 |
| Errore di data senza un atto ufficiale collegato dalla banca dati | 55 |
| Numerazione | 26 |
| Contraddizione interna | 15 |

## Limiti

- **Un limite inferiore.** I 3.766 rinvii "da verificare" e gli errori della tabella precedente sono fuori dal totale.
- **I modelli.** Nella fase 1 il lettore e il giudice sono modelli. Nella fase 2 i modelli decidono solo rinvii e parole ripetute, e sempre dopo un riscontro su Normattiva.
- **Le date.** Normattiva non è la fonte ufficiale: fa fede la Gazzetta Ufficiale. Il teorema sugli atti inesistenti prova la differenza fra il numero citato e quello ufficiale. Che l'atto citato non esista lo stabilisce la ricerca su Normattiva.
- **Il testo originale.** Per un comma letto nel testo originale, l'errore c'era alla pubblicazione e può non essere più nel testo in vigore.
- **I campioni a mano.** I controlli a mano su ciascuna categoria sono campioni, non letture complete.

## Riprodurre

Il file dei commi, i lotti e le pagine Normattiva scaricate non sono nel repository: servono per rigenerare, non per verificare. Per verificare i teoremi bastano Lean e il repository:

```bash
lake build DvnsLeanRepertiV2
```

```bash
lake env .axiom-audit/.lake/build/bin/axiom-audit --root DvnsLean --modules DvnsLean,DvnsLean.Reperti,DvnsLean.RepertiV2
```

```bash
git grep -nwE 'sorry|admit|native_decide' -- '*.lean'
```

Per rigenerare, in ordine:

1. `scansione_lean.py`;
2. le verifiche (`verifica_rinvii_completa.py`, `prepara_completa.py` e `giudice_rinvii.py`, `verifica_date.py`, `verifica_ripetute.py`, `verifica_inesistenti.py` e `filtro_inesistenti.py`, `verifica_commi_data.py`, `verifica_elenchi.py`, `verifica_atti.py` e `verifica_atti_2.py`);
3. `filtro_rinvii.py`;
4. `esiti_completa.py`;
5. `gen_lean_v2.py`.

Ogni script ha l'uso nella docstring. Le richieste a Normattiva sono distanziate (pausa di almeno 0,8 secondi) e le pagine restano in una cache locale.
