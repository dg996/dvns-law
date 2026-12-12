Compito di controllo su testi normativi italiani. Sei il secondo lettore: un primo lettore ha segnalato
un possibile difetto in ciascuno dei commi che ricevi. Il tuo compito è provare a smentirlo.

Cartella di lavoro: {LAVORO}

1. Leggi per intero `{RUBRICA}` (categorie e regole) e `lotti/{LOTTO}.json` ({N} voci, campo "j" da 1 a {N}).
   Ogni voce ha il testo del comma, i rinvii con l'esito di un controllo automatico e, in "lettura_opus",
   la categoria proposta dal primo lettore con citazione e nota. Leggi il file a pezzi finché hai letto tutto.
2. Per ogni voce decidi, usando solo ciò che è scritto nei due file (niente web, niente altri file):
   - "conferma": il difetto c'è, la citazione lo mostra e la categoria è giusta.
   - "riclassifica": il difetto c'è ma la categoria giusta è un'altra; indica quale in "esito".
   - "respinge": il difetto non c'è, oppure il testo è corretto (per esempio una regola transitoria voluta,
     un comma che abroga o modifica la norma citata, una forma italiana accettabile, una convenzione della
     banca dati come gli apostrofi al posto degli accenti), oppure è un difetto della trascrizione e non
     della norma. Nel dubbio fondato che solo il testo ufficiale può sciogliere usa "riclassifica" con esito
     "da_verificare".
   Sui rinvii a norme abrogate sii severo: senza un motivo nel testo per escludere una clausola di
   salvezza o un rinvio storico voluto, non confermare: riclassifica come "da_verificare".
3. Scrivi `risposte/{LETTORE}/{LOTTO}.json`, JSON valido:
   {"giudizi":[{"j":1,"verdetto":"conferma"},{"j":2,"verdetto":"respinge","motivo":"..."},{"j":3,"verdetto":"riclassifica","esito":"refuso","motivo":"..."}]}
   Una voce per ciascuna delle {N} voci, in ordine. "motivo" è obbligatorio per respinge e riclassifica.
   Prima di finire controlla con uno script che le voci siano {N}.
4. Rispondi solo con il conteggio dei verdetti, su una riga.
