"""Prepara per il doppio giudizio i rinvii verificati sulla lettura completa (v2, lettura completa).

Uso: python3 -I prepara_completa.py <commi.jsonl.gz> <cartella uscita> [--tutto]

Legge <cartella uscita>/rinvii/verifica_*.jsonl (verifica_rinvii_completa.py) e prende i commi delle classi rotto e
abrogante_non_trovato. Senza modelli scarta prima i commi che appartengono proprio all'atto abrogante: sono
le norme che abrogano la norma citata, e il rinvio è voluto (classe abroga_essa_stessa, scritta in
<cartella uscita>/rinvii/scartati.jsonl). Gli altri vanno in pezzi da 10 (<cartella uscita>/rinvii/R<k>.json)
nello stesso formato di giudice_rinvii.py, che li fa decidere ai due modelli (regolo) e raccoglie le
decisioni (raccogli). Lo script si può rilanciare mentre la verifica procede: aggiunge pezzi solo per i
commi nuovi, e tiene da parte un pezzo incompleto finché non c'è --tutto (a verifica finita).
"""
import gzip
import json
import os
import sys

PEZZO = 10


def main():
    commi, cart = sys.argv[1:3]
    tutto = "--tutto" in sys.argv[3:]
    base = os.path.join(cart, "rinvii")
    ver = {}
    for f in sorted(os.listdir(base)):
        if f.startswith("verifica_") and f.endswith(".jsonl"):
            for riga in open(os.path.join(base, f), encoding="utf-8"):
                if riga.strip():
                    x = json.loads(riga)
                    ver[x["id"]] = x
    gia = set()
    pezzi = sorted(f for f in os.listdir(base) if f.startswith("R") and f.endswith(".json"))
    for f in pezzi:
        gia.update(json.load(open(os.path.join(base, f), encoding="utf-8"))["ids"])
    ps = os.path.join(base, "scartati.jsonl")
    if os.path.exists(ps):
        gia.update(json.loads(r)["id"] for r in open(ps, encoding="utf-8"))
    nuovi = {i for i, x in ver.items() if x["classe"] in ("rotto", "abrogante_non_trovato") and i not in gia}
    casi, scartati = [], []
    for riga in gzip.open(commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] not in nuovi:
            continue
        x = ver[r["id"]]
        a = r["atto"]
        stesso = [f for f in x["fatti"] if f.get("abrogante") and f["abrogante"]["data"] == a["data"]
                  and f["abrogante"]["numero"] == a["numero"]]
        if stesso and len(stesso) == len(x["fatti"]):
            scartati.append({"id": r["id"], "classe": "abroga_essa_stessa"})
            continue
        fatti = [{"rinvio": f["rinvio"], "norma_citata": f["citato"], "abrogata_da": (f["abrogante"] or {}).get("nota"),
                  "clausola_nell_abrogante": f.get("clausola"),
                  "comma_scritto_dopo_l_abrogazione": f.get("scritto_dopo_abrogante")} for f in x["fatti"]]
        casi.append({"id": r["id"], "voce": {"atto": f"{a['tipo']} {a['data']} n. {a['numero']}", "articolo": r["articolo"],
                                             "comma": r["comma"], "testo": r.get("testo"), "nota_primo_lettore": None,
                                             "rinvii_abrogati": fatti}})
    with open(ps, "a", encoding="utf-8") as f:
        for s in scartati:
            f.write(json.dumps(s, ensure_ascii=False) + "\n")
    casi.sort(key=lambda c: c["id"])
    primo = len(pezzi)
    resto = 0 if tutto else len(casi) % PEZZO
    for k in range(0, len(casi) - resto, PEZZO):
        pezzo = casi[k:k + PEZZO]
        json.dump({"ids": [c["id"] for c in pezzo], "voci": [dict(c["voce"], j=j) for j, c in enumerate(pezzo, 1)]},
                  open(os.path.join(base, f"R{primo + k // PEZZO:04d}.json"), "w"), ensure_ascii=False)
    print("nuovi", len(casi) + len(scartati), "scartati", len(scartati), "pezzi", (len(casi) - resto + PEZZO - 1) // PEZZO,
          "in attesa", resto)


if __name__ == "__main__":
    main()
