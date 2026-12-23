# Contribuire a DVNS Law

DVNS Law è un esperimento di ricerca e non ha valore di parere legale. Ogni numero proposto in un contributo deve arrivare con il metodo e lo script che servono a ricalcolarlo.

## Come proporre un contributo

1. Apri una issue che descrive il lavoro, i dati che userai e come misurerai il risultato.
2. Apri la PR solo dopo che la issue ha ricevuto la label `approvato`.
3. Lavora su un fork, in un branch dedicato. Ogni contributo ha la sua PR.
4. Nella PR collega la issue e indica le parti che non hai potuto controllare.

## Dove vanno i dati

- I risultati dei contributi vanno in una cartella sotto `contributi/`, finché non sono validati.
- La cartella `risultati/` è mantenuta dal progetto e le PR esterne non la modificano.
- Le classi a precisione bassa (parola ripetuta, termine scaduto alla pubblicazione) passano da «probabile» a «certo» solo caso per caso, con la verifica sul testo vigente. Per la verifica si usano le categorie già in uso nei file: `online`, `copia_ufficiale`, `lettura_manuale`.
- Il repository contiene solo brevi estratti dei testi di legge, con il link alla fonte, come spiegato in [FONTI.md](FONTI.md).

## Fonti

- Usa solo le fonti pubbliche ufficiali elencate in [FONTI.md](FONTI.md), nel rispetto delle loro note legali.
- Limita le richieste alle fonti. Tieni le pagine in cache, non scaricare due volte la stessa pagina e rispetta `robots.txt` (su Normattiva le pagine di ricerca sono escluse).
- Se aggiungi una fonte nuova, aggiungila a [FONTI.md](FONTI.md) con la licenza dichiarata e il link alle note legali.

## Controlli prima della PR

```
lake build
```

Serve [elan](https://github.com/leanprover/elan); la versione di Lean è in [lean-toolchain](lean-toolchain). La build deve passare senza `sorry`, `admit`, `native_decide` o assiomi nuovi. I teoremi possono usare solo `propext`, `Classical.choice` e `Quot.sound`. La stessa verifica gira in CI su ogni PR ([.github/workflows/lean.yml](.github/workflows/lean.yml)).

Per rigenerare i dati dalle fonti vedi [RIPRODURRE.md](RIPRODURRE.md).

## Licenza

Il codice è distribuito sotto GNU Affero GPL v3 ([LICENSE](LICENSE)), con licenza commerciale separata per alcuni usi ([COMMERCIAL.md](COMMERCIAL.md)). I dati in `risultati/` sono sotto licenza CC BY 4.0 ([LICENSE-DATI](LICENSE-DATI)).
