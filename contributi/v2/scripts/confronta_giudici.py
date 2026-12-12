"""Confronta i giudizi di due lettori sugli stessi lotti di candidati (v2, stadio 2).

Uso: python3 -I confronta_giudici.py <cartella giudizio> <lettore di riferimento> <lettore> [<lettore> ...]

Per ogni lettore usa solo i lotti che hanno sia il riferimento sia quel lettore. Ogni giudizio diventa una
classe: conferma, respinge, da_verificare (riclassifica come da_verificare) o riclassifica (verso un'altra
categoria). Stampa accordo, kappa di Cohen e la tabella di confusione.
"""
import json
import os
import sys
from collections import Counter

CLASSI = ["conferma", "respinge", "da_verificare", "riclassifica"]


def classe(g):
    if g["verdetto"] == "riclassifica":
        return "da_verificare" if g.get("esito") == "da_verificare" else "riclassifica"
    return g["verdetto"]


def carica(cart, lettore):
    d = os.path.join(cart, "risposte", lettore)
    out = {}
    for f in sorted(os.listdir(d)) if os.path.isdir(d) else []:
        if f.endswith(".json"):
            out[f[:-5]] = [classe(g) for g in json.load(open(os.path.join(d, f), encoding="utf-8"))["giudizi"]]
    return out


def kappa(a, b):
    n = len(a)
    po = sum(x == y for x, y in zip(a, b)) / n
    ca, cb = Counter(a), Counter(b)
    pe = sum(ca[k] * cb[k] for k in CLASSI) / n / n
    return po, (po - pe) / (1 - pe) if pe < 1 else 1.0


def main():
    cart, rif = sys.argv[1], sys.argv[2]
    r = carica(cart, rif)
    for lettore in sys.argv[3:]:
        x = carica(cart, lettore)
        lotti = sorted(set(r) & set(x))
        a = [c for k in lotti for c in r[k]]
        b = [c for k in lotti for c in x[k]]
        if not a:
            print(lettore, "nessun lotto in comune")
            continue
        po, k = kappa(a, b)
        print(f"\n{lettore} contro {rif}: lotti {lotti}, voci {len(a)}, accordo {po:.3f}, kappa {k:.3f}")
        print(f"{'':16}" + "".join(f"{c[:12]:>14}" for c in CLASSI))
        conf = Counter(zip(a, b))
        for ca in CLASSI:
            print(f"{rif + ':' + ca[:10]:16}" + "".join(f"{conf[(ca, cb)]:>14}" for cb in CLASSI))


if __name__ == "__main__":
    main()
