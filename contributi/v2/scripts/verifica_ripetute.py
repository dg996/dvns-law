"""Verifica delle parole ripetute trovate dalla scansione (v2, lettura completa).

Uso: python3 -I verifica_ripetute.py <commi.jsonl.gz> <cartella uscita> <cartella giudizio> [--pausa 1.5]

Per ogni candidato parola_ripetuta di scansione_lean.py:
1. cerca la ripetizione nella pagina Normattiva dell'articolo in vigore (per i commi letti nella versione
   originale anche nella pagina originale), senza spazi e punteggiatura: deve esserci davvero;
2. fa decidere a due modelli serviti da Regolo (qwen3.5-122b e mistral-small-4-119b, gli stessi del doppio
   controllo sui rinvii) se è un refuso o una ripetizione voluta (tabelle, nomi scientifici come "gallus
   gallus", locuzioni come "di volta in volta", elenchi di gradi o qualifiche).
3. sui casi giudicati refuso da entrambi chiede un terzo parere a gpt-oss-120b, il più prudente nella
   taratura sui rinvii;
4. scarta, senza modelli, due forme che i modelli prendono per refusi: le due parole scritte con maiuscole
   diverse nel testo ufficiale ("Incrementi dal Dal 1° gennaio", intestazione di tabella) e la ripetizione che
   comincia subito dopo il numero o la lettera di un punto ("2. Agenti biologici Agenti biologici dei
   gruppi", titolo del punto seguito dal testo).
È confermato solo un caso presente su Normattiva, giudicato refuso dai tre modelli e non scartato al punto 4.
Scrive <cartella uscita>/ripetute.jsonl.
"""
import argparse
import gzip
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from giudice_regolo import chiama  # noqa: E402
import riscontro_assenti  # noqa: E402,F401  (apertura con sessione per Normattiva)
from verifica_normattiva import scarica, testo_pagina  # noqa: E402

ISTR = """Sei un revisore di testi normativi italiani. Per ogni voce ricevi il testo di un comma e una
sequenza in cui una parola o una coppia di parole compare due volte di seguito. Decidi se è un refuso
(la ripetizione è un errore di scrittura: "della legge della legge", "per la per la", "e' punito e' punito")
oppure una ripetizione voluta o legittima: righe o intestazioni di tabelle ("lire lire", "euro euro",
"anno anno"), nomi scientifici ("gallus gallus"), locuzioni ("di volta in volta", "caso per caso"),
elenchi di gradi o qualifiche, sigle ripetute in elenchi. Nel dubbio rispondi legittima.
Rispondi solo con JSON: {"giudizi":[{"j":1,"decisione":"refuso"|"legittima","motivo":"breve"}]}"""
MODELLI = [("qwen3.5-122b", "qwen122b"), ("mistral-small-4-119b", "mistral")]
TERZO = ("gpt-oss-120b", "gptoss")


def ripetizione(cit):
    """La parola o la coppia ripetuta nella sequenza della scansione."""
    ws = cit.split()
    for k in range(len(ws) - 1):
        if ws[k] == ws[k + 1] and re.match(r"[a-zà-ù']+$", ws[k]):
            return [ws[k]]
    for k in range(len(ws) - 3):
        if ws[k] == ws[k + 2] and ws[k + 1] == ws[k + 3]:
            return ws[k:k + 2]
    return None


def stessa_scrittura(t, rip):
    """Vero se nel testo ufficiale la ripetizione compare con le stesse maiuscole."""
    g = r"\s+".join(f"({re.escape(w)})" for w in rip)
    n = len(rip)
    for m in re.finditer(r"(?<![\w'])" + g + r"\s+" + g + r"(?![\w'])", t, re.I):
        if all(m.group(i + 1) == m.group(i + 1 + n) for i in range(n)):
            return True
    return False


def dopo_un_punto(t, rip):
    """Vero se la ripetizione comincia subito dopo "2." o "b." (titolo del punto seguito dal testo)."""
    for m in re.finditer(r"(?<![\w'])" + re.escape(rip[0]) + r"\s", t, re.I):
        if re.search(r'(?:^|[\s"«(])[a-z0-9]{1,3}\s*\.\s*$', t[:m.start()], re.I):
            return True
    return False


def leggi(contenuto, n):
    s = (contenuto or "").strip()
    a, b = s.find("{"), s.rfind("}")
    try:
        g = json.loads(s[a:b + 1])["giudizi"]
    except Exception:  # noqa: BLE001
        return None
    out = {x.get("j"): x for x in g if x.get("decisione") in ("refuso", "legittima")}
    return out if set(out) == set(range(1, n + 1)) else None


def compatta(s):
    return re.sub(r"[\W_]+", "", (s or "").lower())


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("commi")
    ap.add_argument("uscita")
    ap.add_argument("giudizio")
    ap.add_argument("--pausa", type=float, default=1.5)
    a = ap.parse_args()
    cand = [x for x in map(json.loads, open(os.path.join(a.uscita, "scansione.jsonl"), encoding="utf-8"))
            if x["regola"] == "parola_ripetuta"]
    ids = {x["id"] for x in cand}
    righe = {}
    for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in ids:
            righe[r["id"]] = r
    cart = os.path.join(a.giudizio, "normattiva")
    for x in cand:
        r = righe[x["id"]]
        cit = compatta(x["citazione"])
        # la pagina va confrontata senza punteggiatura: la sequenza della scansione non ha virgole né apostrofi
        h = scarica(r["link_normattiva"], cart, a.pausa)
        v = cit in compatta(testo_pagina(h)) if h else None
        if not v and r["atto"]["versione"] == "ORIGINALE":
            h = scarica(re.sub(r"!vig=[\d-]+$", "", r["link_normattiva"]) + "@originale", cart, a.pausa)
            x["normattiva"] = "originale" if h and cit in compatta(testo_pagina(h)) else ("assente" if h else "errore")
        else:
            x["normattiva"] = "vigente" if v else ("assente" if v is not None else "errore")
    for k in range(0, len(cand), 10):
        pezzo = cand[k:k + 10]
        voci = [{"j": j, "testo": righe[x["id"]].get("testo"), "sequenza": x["citazione"]} for j, x in enumerate(pezzo, 1)]
        for modello, nome in MODELLI:
            d = None
            for _ in range(4):
                try:
                    risp = chiama(modello, ISTR, voci)
                    d = leggi(risp["choices"][0]["message"].get("content"), len(voci))
                except Exception as e:  # noqa: BLE001
                    print("errore", nome, k, type(e).__name__, flush=True)
                if d:
                    break
            for j, x in enumerate(pezzo, 1):
                x[nome] = (d or {}).get(j, {}).get("decisione", "nessuna")
                x[nome + "_motivo"] = (d or {}).get(j, {}).get("motivo")
        print(k + len(pezzo), "di", len(cand), flush=True)
    doppi = [x for x in cand if x["normattiva"] in ("vigente", "originale") and all(x[n] == "refuso" for _, n in MODELLI)]
    for k in range(0, len(doppi), 10):
        pezzo = doppi[k:k + 10]
        voci = [{"j": j, "testo": righe[x["id"]].get("testo"), "sequenza": x["citazione"]} for j, x in enumerate(pezzo, 1)]
        d = None
        for _ in range(4):
            try:
                d = leggi(chiama(TERZO[0], ISTR, voci)["choices"][0]["message"].get("content"), len(voci))
            except Exception as e:  # noqa: BLE001
                print("errore", TERZO[1], k, type(e).__name__, flush=True)
            if d:
                break
        for j, x in enumerate(pezzo, 1):
            x[TERZO[1]] = (d or {}).get(j, {}).get("decisione", "nessuna")
            x[TERZO[1] + "_motivo"] = (d or {}).get(j, {}).get("motivo")
    conta = {}
    with open(os.path.join(a.uscita, "ripetute.jsonl"), "w", encoding="utf-8") as f:
        for x in cand:
            t, rip = righe[x["id"]].get("testo") or "", ripetizione(x["citazione"])
            if x not in doppi:
                x["esito"] = "non_confermato"
            elif x.get(TERZO[1]) != "refuso":
                x["esito"] = "non_confermato_terzo_giudice"
            elif not rip or not stessa_scrittura(t, rip):
                x["esito"] = "non_confermato_maiuscola"
            elif dopo_un_punto(t, rip):
                x["esito"] = "non_confermato_titolo"
            else:
                x["esito"] = "confermato_" + x["normattiva"]
            conta[x["esito"]] = conta.get(x["esito"], 0) + 1
            f.write(json.dumps(x, ensure_ascii=False) + "\n")
    print("fine", conta, flush=True)


if __name__ == "__main__":
    main()
