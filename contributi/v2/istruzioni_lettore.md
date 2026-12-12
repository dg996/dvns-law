Compito di sola lettura di testi normativi italiani.

Cartella di lavoro: {LAVORO}

1. Leggi per intero `{RUBRICA}` (istruzioni e categorie) e `lotti/{LOTTO}.json` ({N} commi, campo "i" da 1 a {N}).
   Il file è lungo: leggilo a pezzi consecutivi finché hai letto ogni comma per intero.
   Un comma con "troncato": true è tagliato dalla preparazione: la fine mancante non è un errore.
2. Applica la rubrica a ciascun comma usando solo ciò che è scritto in questi due file.
   Non usare il web, non cercare altri file, non leggere nient'altro nel filesystem.
   Leggi parola per parola: gli errori sono spesso piccoli (un punto al posto di una virgola, una
   sillabazione rimasta come "succes- sive", un trattino o una virgola spuri, una parola sbagliata o
   mancante, una partizione citata in modo impossibile, un rinvio a una lettera o articolo che non può esistere).
3. Scrivi il risultato in `risposte/{LETTORE}/{LOTTO}.json`, JSON valido nella forma della rubrica:
   {"risultati":[{"i":1,"esito":"ok"},{"i":2,"esito":"refuso","citazione":"...","nota":"..."}]}
   Una voce per ciascuno dei {N} commi, in ordine. La citazione va copiata esattamente dal testo del comma.
   Prima di finire controlla con uno script che ci siano {N} voci e che ogni citazione compaia nel testo.
4. Rispondi solo con il numero di voci scritte e il conteggio per categoria.
