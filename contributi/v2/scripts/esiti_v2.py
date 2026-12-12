"""Esito finale di ogni candidato v2: unisce combina.py, verifica_rinvii.py e il giudizio sui rinvii (v2, stadio 3b).

Uso: python3 -I esiti_v2.py <cartella giudizio> <lettore dei rinvii>

Legge <cartella giudizio>/finale.jsonl, rinvii.jsonl e rinvii/decisioni_<lettore>.jsonl. Per i candidati
da_verificare:
- classe superato_sul_vigente: la citazione non è più nel testo in vigore, stato superato;
- classe salvato_da_clausola: ogni rinvio abrogato è coperto da una clausola di corrispondenza, non_errore;
- altrimenti la decisione del giudice: errore diventa confermato (rinvio_abrogato), storico e salvato
  diventano non_errore, da_verificare resta tale; un caso senza decisione resta da_verificare.
Per gli altri lo stato di finale.jsonl. La categoria dei refusi porta il tipo (refuso_trascrizione,
refuso_lingua). Scrive <cartella giudizio>/esiti.jsonl e stampa i conteggi.
"""
import json
import os
import sys


def main():
    cart, lettore = sys.argv[1], sys.argv[2]
    fin = [json.loads(r) for r in open(os.path.join(cart, "finale.jsonl"), encoding="utf-8")]
    classe = {x["id"]: x["classe"] for x in map(json.loads, open(os.path.join(cart, "rinvii.jsonl"), encoding="utf-8"))}
    p = os.path.join(cart, "rinvii", f"decisioni_{lettore}.jsonl")
    dec = {x["id"]: x["decisione"] for x in map(json.loads, open(p, encoding="utf-8"))} if os.path.exists(p) else {}
    conta, per_cat = {}, {}
    with open(os.path.join(cart, "esiti.jsonl"), "w", encoding="utf-8") as f:
        for x in fin:
            i, stato, cat = x["id"], x["stato"], x["esito"]
            if stato == "da_verificare":
                k = classe.get(i)
                cat = "rinvio_abrogato"
                if k == "superato_sul_vigente":
                    stato = "superato"
                elif k == "salvato_da_clausola":
                    stato = "non_errore"
                else:
                    d = dec.get(i)
                    stato = {"errore": "confermato", "storico": "non_errore", "salvato": "non_errore"}.get(d, "da_verificare")
            if cat == "refuso" and x.get("tipo_refuso"):
                cat = f"refuso_{x['tipo_refuso']}"
            f.write(json.dumps({"id": i, "stato": stato, "categoria": cat, "citazione": x.get("citazione"),
                                "lotto": x.get("lotto")}, ensure_ascii=False) + "\n")
            conta[stato] = conta.get(stato, 0) + 1
            if stato in ("confermato", "confermato_originale"):
                per_cat.setdefault(stato, {})
                per_cat[stato][cat] = per_cat[stato].get(cat, 0) + 1
    print("stati", dict(sorted(conta.items(), key=lambda kv: -kv[1])))
    for s, c in per_cat.items():
        print(s, dict(sorted(c.items(), key=lambda kv: -kv[1])))


if __name__ == "__main__":
    main()
