"""Unisce lettura, giudizio e verifica su Normattiva in un esito finale per candidato (v2, stadio 2).

Uso: python3 -I combina.py <cartella giudizio> <lettore preferito> [<altro lettore> ...]

Per ogni candidato usa il giudizio del primo lettore della lista che ha giudicato quel lotto
(raccogli_giudizi.py deve aver scritto giudizi_<lettore>.jsonl) e l'esito di verifica_normattiva.py, corretto
da riscontro_assenti.py (normattiva_bis.jsonl) quando c'è.
Stato finale:
- confermato: il giudice conferma o riclassifica verso una categoria di errore, e la citazione è nel testo
  ufficiale su Normattiva;
- confermato_originale: come sopra, ma la citazione è solo nel testo originale pubblicato e il comma è stato
  poi modificato: l'errore c'era alla pubblicazione e oggi non è più nel testo in vigore;
- confermato_senza_riscontro: come sopra, ma la citazione non si trova su Normattiva o la pagina non è stata
  raggiunta; serve un controllo a mano prima di pubblicarlo;
- da_verificare: il giudice chiede il testo ufficiale (soprattutto rinvii a norme abrogate);
- punteggiatura: refuso confermato che riguarda solo la punteggiatura (virgole, punti); è contato a parte,
  perché non cambia il senso della norma;
- non_errore: il giudice respinge, oppure riclassifica verso una categoria che non è un errore della norma
  (superato_salvato, errore_banca_dati, obsolescenza).
Per i refusi confermati annota il tipo: trascrizione (sillabazione rimasta, parole unite, spazi spuri, lettera
"l" al posto della cifra 1) oppure lingua (parola sbagliata, mancante o in più, concordanza). I refusi di
trascrizione sono difetti del testo pubblicato nella banca dati e si contano a parte.
Scrive <cartella giudizio>/finale.jsonl e stampa i conteggi per stato e per categoria.
"""
import json
import os
import re
import sys

ERRORI = {"rinvio_abrogato", "rinvio_sbagliato", "errore_data", "refuso", "numerazione", "contraddizione"}
PUNT = re.compile(r"virgol|punto|due punti|punteggiatur", re.I)
NON_PUNT = re.compile(r"sillab|fus[ea]|spazio|lettera|parola|accent|trattino|manca(?:nte)? (?:il|la|l'|un|una) (?!virgola|punto)", re.I)


TRASCR_NOTA = re.compile(r"sillab|spezzat|parol[ea] (?:fus|unit|attaccat)|fus[ea]\b|unit[ea]\b|attaccat|"
                         r"manca(?:nte|no)? (?:lo |uno |gli )?spazi|spazi[oi] (?:spuri|in pi|mancant|di troppo)|"
                         r"senza spazio|'l'.{0,25}(?:cifra|1)|lettera 'l'|\bl\b.{0,15}invece di.{0,5}1", re.I)
TRASCR_CIT = re.compile(r"[a-zà-ù]- [a-zà-ù]|\bcomma l\b|\bn\. ?l\d|[a-z]{4,}\d")


def tipo_refuso(g):
    if TRASCR_NOTA.search(g.get("nota_opus") or "") or TRASCR_CIT.search(g.get("citazione") or ""):
        return "trascrizione"
    return "lingua"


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
    p = os.path.join(cart, "normattiva_bis.jsonl")
    if os.path.exists(p):
        bis = {"presente_vigente": "presente", "presente_originale": "presente_originale"}
        for x in map(json.loads, open(p, encoding="utf-8")):
            nrm[x["id"]] = bis.get(x["esito"], x["esito"])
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
            elif nrm.get(i) == "presente_originale":
                stato = "confermato_originale"
            else:
                stato = "confermato_senza_riscontro"
            r = {**g, "normattiva": nrm.get(i, "non_controllato"), "stato": stato}
            if esito == "refuso" and stato.startswith("confermato"):
                r["tipo_refuso"] = tipo_refuso(g)
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
            conta[stato] = conta.get(stato, 0) + 1
            if stato == "confermato":
                k = f"refuso_{r['tipo_refuso']}" if esito == "refuso" else esito
                per_cat[k] = per_cat.get(k, 0) + 1
    print("candidati", sum(conta.values()), dict(sorted(conta.items(), key=lambda kv: -kv[1])))
    print("confermati per categoria", dict(sorted(per_cat.items(), key=lambda kv: -kv[1])))


if __name__ == "__main__":
    main()
