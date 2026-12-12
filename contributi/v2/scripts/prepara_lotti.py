"""Divide il file dei commi in lotti da far leggere ai lettori (v2, stadio 1).

Uso:
  python3 -I prepara_lotti.py <commi.jsonl.gz> <cartella lavoro> [--commi 200] [--caratteri 240000]
  python3 -I prepara_lotti.py <commi.jsonl.gz> <cartella lavoro> --campione <risultati/lettura_doppia.json> --nome C

Scrive <lavoro>/lotti/<nome>.json (commi da leggere, con campo "i") e <lavoro>/lotti/<nome>.chiavi.json
(id del comma per ogni "i"), piu' <lavoro>/lotti/indice.json con versione, numero di commi e SHA-256.
Il file dei commi non va nel repository: i lotti restano nella cartella di lavoro.

Regole:
- vigenti (VIGENZA) e originali (ORIGINALE) vanno in lotti separati, ordinati per id: l'esito e' riproducibile.
- un comma piu' lungo di TAGLIO caratteri viene tagliato e marcato "troncato": true; il lettore lo sa
  e non deve segnalare come errore la fine mancante. Questi commi si rileggono a parte.
- un lotto si chiude a --commi commi o a --caratteri caratteri di testo, quello che arriva prima.
"""
import argparse
import gzip
import hashlib
import json
import os

TAGLIO = 8000


def voce(r):
    rin = []
    for x in r.get("rinvii") or []:
        b = x.get("bersaglio") or {}
        v = {"testo": x.get("testo"), "esito": x.get("esito")}
        if b.get("stato"):
            v["stato_atto_citato"] = b["stato"]
        if x.get("nota_ufficiale"):
            v["nota_ufficiale"] = str(x["nota_ufficiale"])[:300]
        rin.append(v)
    a = r["atto"]
    t = r["testo"] or ""
    out = {"atto": f"{a['tipo']} {a['data']} n. {a['numero']}", "articolo": r["articolo"],
           "comma": r["comma"], "testo": t[:TAGLIO], "rinvii": rin}
    if len(t) > TAGLIO:
        out["troncato"] = True
    return out


def scrivi(cart, nome, righe, versione, indice):
    commi = []
    for i, r in enumerate(righe, 1):
        v = voce(r)
        v["i"] = i
        commi.append(v)
    corpo = json.dumps({"commi": commi}, ensure_ascii=False, indent=0)
    open(os.path.join(cart, f"{nome}.json"), "w", encoding="utf-8").write(corpo)
    json.dump([r["id"] for r in righe], open(os.path.join(cart, f"{nome}.chiavi.json"), "w"))
    indice[nome] = {"versione": versione, "commi": len(righe), "caratteri": sum(len(v["testo"]) for v in commi),
                    "sha256": hashlib.sha256(corpo.encode()).hexdigest()}


def main():
    p = argparse.ArgumentParser()
    p.add_argument("commi")
    p.add_argument("lavoro")
    p.add_argument("--commi", type=int, default=200, dest="n")
    p.add_argument("--caratteri", type=int, default=240000)
    p.add_argument("--campione")
    p.add_argument("--nome", default="C")
    a = p.parse_args()
    cart = os.path.join(a.lavoro, "lotti")
    os.makedirs(cart, exist_ok=True)
    p_ind = os.path.join(cart, "indice.json")
    indice = json.load(open(p_ind)) if os.path.exists(p_ind) else {}

    if a.campione:
        # Lotto di prova: i commi del campione v1, nell'ordine del campione (n = 1..200).
        cam = json.load(open(a.campione, encoding="utf-8"))
        if isinstance(cam, dict):  # risultati/lettura_doppia.json: elenco in "campione" (n, atto, dove)
            cam = cam["campione"]
        chiavi = {}
        for c in cam:
            dove = c.get("dove")
            if dove:
                chiavi[f"{c['atto']}#{dove}"] = int(c["n"])
        trovati = {}
        for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
            r = json.loads(riga)
            if r["id"] in chiavi:
                trovati[chiavi[r["id"]]] = r
        mancano = sorted(set(chiavi.values()) - set(trovati))
        if mancano:
            raise SystemExit(f"commi del campione non trovati: {mancano}")
        righe = [trovati[n] for n in sorted(trovati)]
        scrivi(cart, a.nome, righe, "campione", indice)
    else:
        per = {"VIGENZA": [], "ORIGINALE": []}
        for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
            r = json.loads(riga)
            per[r["atto"]["versione"]].append(r)
        for versione, sigla in (("VIGENZA", "V"), ("ORIGINALE", "O")):
            righe = sorted(per[versione], key=lambda r: r["id"])
            k, cur, car = 0, [], 0
            for r in righe:
                c = min(len(r["testo"] or ""), TAGLIO)
                if cur and (len(cur) >= a.n or car + c > a.caratteri):
                    scrivi(cart, f"{sigla}{k:04d}", cur, versione, indice)
                    k, cur, car = k + 1, [], 0
                cur.append(r)
                car += c
            if cur:
                scrivi(cart, f"{sigla}{k:04d}", cur, versione, indice)
    json.dump(indice, open(p_ind, "w"), indent=1, sort_keys=True)
    tot = sum(v["commi"] for v in indice.values() if v["versione"] != "campione")
    print(f"lotti: {len(indice)}; commi nei lotti del corpus: {tot}")


if __name__ == "__main__":
    main()
