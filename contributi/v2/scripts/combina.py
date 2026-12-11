"""Unisce lettura, giudizio e verifica su Normattiva in un esito finale per candidato (v2, stadio 2).

Uso: python3 -I combina.py <cartella giudizio> <lettore preferito> [<altro lettore> ...]

Per ogni candidato usa il giudizio del primo lettore della lista che ha giudicato quel lotto
(raccogli_giudizi.py deve aver scritto giudizi_<lettore>.jsonl) e l'esito di verifica_normattiva.py.
Stato finale:
- confermato: il giudice conferma o riclassifica verso una categoria di errore, e la citazione è nel testo
  ufficiale su Normattiva;
- confermato_senza_riscontro: come sopra, ma la citazione non si trova su Normattiva o la pagina non è stata
  raggiunta; serve un controllo a mano prima di pubblicarlo;
- da_verificare: il giudice chiede il testo ufficiale (soprattutto rinvii a norme abrogate);
- punteggiatura: refuso confermato che riguarda solo la punteggiatura (virgole, punti); è contato a parte,
  perché non cambia il senso della norma;
- non_errore: il giudice respinge, oppure riclassifica verso una categoria che non è un errore della norma
  (superato_salvato, errore_banca_dati, obsolescenza).
Scrive <cartella giudizio>/finale.jsonl e stampa i conteggi per stato e per categoria.
"""
import json
import os
import re
import sys

ERRORI = {"rinvio_abrogato", "rinvio_sbagliato", "errore_data", "refuso", "numerazione", "contraddizione"}
PUNT = re.compile(r"virgol|punto|due punti|punteggiatur", re.I)
NON_PUNT = re.compile(r"sillab|fus[ea]|spazio|lettera|parola|accent|trattino|manca(?:nte)? (?:il|la|l'|un|una) (?!virgola|punto)", re.I)


def solo_punteggiatura(nota):
    return bool(PUNT.search(nota or "")) and not NON_PUNT.search(nota or "")


def main():
    cart, lettori = sys.argv[1], sys.argv[2:]
    giudizi = {}
    for lettore in reversed(lettori):  # il primo della lista vince
        p = os.path.join(cart, f"giudizi_{lettore}.jsonl")
        if os.path.exists(p):
            for x in map(json.loads, open(p, encoding="utf-8")):
                x["giudice"] = lettore
                giudizi[x["id"]] = x
    nrm = {}
    p = os.path.join(cart, "normattiva.jsonl")
    if os.path.exists(p):
        nrm = {x["id"]: x["esito"] for x in map(json.loads, open(p, encoding="utf-8"))}
    conta, per_cat = {}, {}
    with open(os.path.join(cart, "finale.jsonl"), "w", encoding="utf-8") as f:
        for i, g in sorted(giudizi.items()):
            esito = g["esito"]
            if g["verdetto"] == "respinge" or (esito not in ERRORI and esito != "da_verificare"):
                stato = "non_errore"
            elif esito == "da_verificare":
                stato = "da_verificare"
            elif esito == "refuso" and solo_punteggiatura(g.get("nota_opus")):
                stato = "punteggiatura"
            elif nrm.get(i) == "presente":
                stato = "confermato"
            else:
                stato = "confermato_senza_riscontro"
            r = {**g, "normattiva": nrm.get(i, "non_controllato"), "stato": stato}
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
            conta[stato] = conta.get(stato, 0) + 1
            if stato == "confermato":
                per_cat[esito] = per_cat.get(esito, 0) + 1
    print("candidati", sum(conta.values()), dict(sorted(conta.items(), key=lambda kv: -kv[1])))
    print("confermati per categoria", dict(sorted(per_cat.items(), key=lambda kv: -kv[1])))


if __name__ == "__main__":
    main()
