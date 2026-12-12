"""Confronta i rinvii segnalati dalla lettura v2 con le decisioni della v1 (v2, stadio 2).

Uso: python3 -I confronta_v1.py <cartella dvns-law> <cartella lavoro>

Per ogni comma che Opus ha messo in rinvio_abrogato o superato_salvato cerca nella v1
(risultati/errori.json, più l'esito di contributi/clausole/clausole.tsv) un rinvio pubblicato
sullo stesso atto e nella stessa posizione (comma, oppure articolo quando la v1 indica solo l'articolo).
Scrive <lavoro>/rinvii_v1.jsonl con, per ogni comma, la decisione v1 trovata o "nessuna".
I commi con una decisione v1 non vanno rigiudicati: prepara_verifica.py li esclude dai candidati.
"""
import csv
import json
import os
import sys


def main():
    law, lavoro = sys.argv[1], sys.argv[2]
    v1 = json.load(open(os.path.join(law, "risultati", "errori.json"), encoding="utf-8"))
    clausole = {r["id"]: r["esito"] for r in csv.DictReader(open(os.path.join(law, "contributi", "clausole", "clausole.tsv"), encoding="utf-8"), delimiter="\t")}
    pos = {}
    for e in v1:
        if e["categoria"] != "rinvio_a_norma_abrogata" or not e.get("dove") or not e["dove"].startswith("art_"):
            continue
        cod = e["atto_citante"]["codice"]
        pos.setdefault((cod, e["dove"]), []).append(e)
    conta = {}
    with open(os.path.join(lavoro, "rinvii_v1.jsonl"), "w", encoding="utf-8") as f:
        for riga in open(os.path.join(lavoro, "risultati_opus.jsonl"), encoding="utf-8"):
            v = json.loads(riga)
            if v["esito"] not in ("rinvio_abrogato", "superato_salvato") or v["lotto"] == "C200":
                continue
            cod, dove = v["id"].split("#", 1)
            trovati = pos.get((cod, dove), []) + pos.get((cod, dove.split("__")[0]), [])
            dec = [{"id": e["id"], "classe_storica": e.get("classe_storica"), "grado": e["grado"],
                    "clausola": clausole.get(e["id"]), "rinvio": e.get("rinvio")} for e in trovati]
            f.write(json.dumps({"id": v["id"], "esito_opus": v["esito"], "v1": dec}, ensure_ascii=False) + "\n")
            k = (v["esito"], "v1:" + ("+".join(sorted({str(d["clausola"] or d["classe_storica"] or "pubblicato") for d in dec})) if dec else "nessuna"))
            conta[k] = conta.get(k, 0) + 1
    for (e, d), c in sorted(conta.items()):
        print(f"{e:18} {d:40} {c}")


if __name__ == "__main__":
    main()
