# Contribuire a DVNS Law

DVNS Law è un esperimento, non un parere legale e non un elenco ufficiale. Un contributo è benvenuto se si può ricontrollare: ogni numero nuovo arriva con il metodo e lo script per rifarlo.

## Prima una issue, poi la PR

1. Apri una issue che descrive il lavoro: cosa vuoi fare, su quali dati, come misuri il risultato.
2. Aspetta la label `approvato`. Nessuna PR prima di quella label.
3. Lavora su un fork, su un branch dedicato. Una PR per ogni contributo: non mettere insieme lavori diversi.
4. Nella PR collega la issue e scrivi cosa non hai potuto controllare.

## Dove vanno i dati

- I risultati dei contributi vanno in una cartella sotto `contributi/`, finché non sono validati.
- `risultati/` è mantenuta dal progetto: una PR esterna non la cambia.
- Le classi a precisione bassa (parola ripetuta, termine scaduto alla pubblicazione) passano da «probabile» a «certo» solo caso per caso, con la verifica sul testo vigente. Per la verifica si usano le categorie già in uso nei file: `online`, `copia_ufficiale`, `lettura_manuale`.
- Il repository non ridistribuisce i testi interi delle leggi: solo brevi estratti con il link alla fonte, come spiegato in [FONTI.md](FONTI.md).

## Fonti

- Usa solo le fonti pubbliche ufficiali elencate in [FONTI.md](FONTI.md), nel rispetto delle loro note legali.
- Scarica poco e piano: tieni le pagine in cache, non riscaricare quello che hai già, rispetta `robots.txt` (su Normattiva le pagine di ricerca sono escluse).
- Se aggiungi una fonte nuova, aggiungila a [FONTI.md](FONTI.md) con la licenza dichiarata e il link alle note legali.

## Controlli prima della PR

```
lake build
```

Serve [elan](https://github.com/leanprover/elan); la versione di Lean è in [lean-toolchain](lean-toolchain). La build deve passare senza `sorry`, `admit`, `native_decide` o assiomi nuovi: i teoremi possono usare solo `propext`, `Classical.choice` e `Quot.sound`. La stessa verifica gira in CI su ogni PR ([.github/workflows/lean.yml](.github/workflows/lean.yml)).

Per rigenerare i dati dalle fonti vedi [RIPRODURRE.md](RIPRODURRE.md).

## Licenza

Il codice è distribuito con licenza MIT ([LICENSE](LICENSE)), i dati in `risultati/` con licenza CC BY 4.0 ([LICENSE-DATI](LICENSE-DATI)).
