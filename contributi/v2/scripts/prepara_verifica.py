"""Prepara il controllo della lettura Opus (v2, stadio 2).

Uso: python3 -I prepara_verifica.py <commi.jsonl.gz> <cartella lavoro> [--per-lotto 100] [--campione-ok 1000] [--seme 20261211]

Legge <lavoro>/risultati_opus.jsonl (prodotto da raccogli.py) e scrive due cartelle di lavoro:
- <lavoro>/giudizio/lotti/G<k>.json: candidati da giudicare, cioè i commi che Opus ha messo in una categoria che conta come
  errore o da verificare. Per ognuno: testo completo del comma, rinvii, esito, citazione e nota di Opus.
  Il giudice prova a smentire ogni candidato (vedi istruzioni_giudice.md).
- <lavoro>/cieco/lotti/K<k>.json: un campione casuale, con seme fisso, di commi che Opus ha giudicato ok,
  nella stessa forma dei lotti dello stadio 1, da rileggere alla cieca con istruzioni_lettore.md e da
  controllare con raccogli.py. Serve a stimare quanti errori Opus perde.
- <nome>.chiavi.json per ogni lotto e indice.json con conteggi, versione e SHA-256.
"""
import argparse
import gzip
import hashlib
import json
import os
import random
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from prepara_lotti import voce  # noqa: E402  stessa forma dei commi dello stadio 1

CANDIDATI = {"rinvio_abrogato", "rinvio_sbagliato", "errore_data", "refuso", "numerazione", "contraddizione",
             "da_verificare"}


def scrivi(cart, nome, chiave, voci, chiavi, versione, indice):
    corpo = json.dumps({chiave: voci}, ensure_ascii=False, indent=0)
    open(os.path.join(cart, f"{nome}.json"), "w", encoding="utf-8").write(corpo)
    json.dump(chiavi, open(os.path.join(cart, f"{nome}.chiavi.json"), "w"))
    indice[nome] = {"versione": versione, "commi": len(voci), "sha256": hashlib.sha256(corpo.encode()).hexdigest()}


def main():
    p = argparse.ArgumentParser()
    p.add_argument("commi")
    p.add_argument("lavoro")
    p.add_argument("--per-lotto", type=int, default=100)
    p.add_argument("--campione-ok", type=int, default=1000)
    p.add_argument("--seme", type=int, default=20261211)
    a = p.parse_args()
    letti = {}
    for riga in open(os.path.join(a.lavoro, "risultati_opus.jsonl"), encoding="utf-8"):
        v = json.loads(riga)
        if v["lotto"] != "C200":  # il lotto del campione v1 serve solo alla misura, non al conteggio
            letti[v["id"]] = v
    righe = {}
    for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in letti:
            righe[r["id"]] = r
    # i rinvii che hanno già una decisione pubblicata nella v1 (confronta_v1.py) non si rigiudicano
    gia_v1 = set()
    p_v1 = os.path.join(a.lavoro, "rinvii_v1.jsonl")
    if os.path.exists(p_v1):
        gia_v1 = {x["id"] for x in map(json.loads, open(p_v1, encoding="utf-8")) if x["v1"]}
    cand = sorted(i for i, v in letti.items() if v["esito"] in CANDIDATI and i not in gia_v1)
    ok = sorted(i for i, v in letti.items() if v["esito"] == "ok")
    rng = random.Random(a.seme)
    campione = sorted(rng.sample(ok, min(a.campione_ok, len(ok))))

    cart_g = os.path.join(a.lavoro, "giudizio", "lotti")
    cart_k = os.path.join(a.lavoro, "cieco", "lotti")
    for c in (cart_g, cart_k):
        os.makedirs(c, exist_ok=True)
    ind_g, ind_k = {}, {}
    for k in range(0, len(cand), a.per_lotto):
        ids = cand[k:k + a.per_lotto]
        voci = []
        for j, i in enumerate(ids, 1):
            v = voce(righe[i])
            v["testo"] = righe[i]["testo"]  # al giudice il testo intero, anche oltre il taglio dello stadio 1
            v.pop("troncato", None)
            v["lettura_opus"] = {"esito": letti[i]["esito"], "citazione": letti[i]["citazione"], "nota": letti[i]["nota"]}
            v["j"] = j
            voci.append(v)
        scrivi(cart_g, f"G{k // a.per_lotto:03d}", "voci", voci, ids, "misto", ind_g)
    for k in range(0, len(campione), 200):
        ids = campione[k:k + 200]
        voci = []
        for j, i in enumerate(ids, 1):
            v = voce(righe[i])
            v["i"] = j
            voci.append(v)
        scrivi(cart_k, f"K{k // 200:03d}", "commi", voci, ids, "misto", ind_k)
    for c, ind in ((cart_g, ind_g), (cart_k, ind_k)):
        json.dump(ind, open(os.path.join(c, "indice.json"), "w"), indent=1, sort_keys=True)
    print(f"commi letti {len(letti)}; con decisione v1 {len(gia_v1)}; candidati {len(cand)} in {len(ind_g)} lotti; campione ok {len(campione)} in {len(ind_k)} lotti")


if __name__ == "__main__":
    main()
