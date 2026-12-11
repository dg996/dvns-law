"""Verifica senza modelli delle date citate diverse da quelle ufficiali (v2, lettura completa).

Uso: python3 -I verifica_date.py <commi.jsonl.gz> <cartella uscita> <cartella giudizio> [--pausa 1.5]

Per ogni candidato data_diversa e data_inesistente di scansione_lean.py, esclusi i commi in cui il giudizio v2
ha già confermato un errore di data (nessun doppio conteggio):
1. il tipo di atto scritto prima della data nel comma (legge, decreto legislativo, decreto-legge, decreto del
   Presidente della Repubblica, regio decreto) deve essere lo stesso dell'atto collegato dalla banca dati;
   altrimenti il collegamento della banca dati può essere sbagliato e il caso si scarta;
2. Normattiva viene interrogata con l'identificativo dell'atto alla data citata (tipo, data citata, numero):
   se risponde con un atto che ha proprio quella data, l'atto citato esiste e il caso si scarta; se risponde
   con l'atto ufficiale (stesso numero, data diversa), un atto con la data citata non c'è;
3. la citazione deve essere nel testo su Normattiva: nella pagina dell'articolo in vigore (o nel testo
   completo dell'atto) oppure, per i commi letti nella versione originale, nella pagina originale.
Esiti: confermato (vigente o originale), esiste_atto_citato, tipo_diverso, citazione_assente, errore.
Scrive <cartella uscita>/date.jsonl.
"""
import argparse
import gzip
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from riscontro_assenti import cerca, compatto  # noqa: E402
from verifica_normattiva import norm, scarica  # noqa: E402
from verifica_rinvii import MESI  # noqa: E402

TIPI = [("decreto del presidente della repubblica", "decreto.del.presidente.della.repubblica",
         "DECRETO DEL PRESIDENTE DELLA REPUBBLICA"),
        ("d.p.r.", "decreto.del.presidente.della.repubblica", "DECRETO DEL PRESIDENTE DELLA REPUBBLICA"),
        ("decreto legislativo", "decreto.legislativo", "DECRETO LEGISLATIVO"),
        ("d.lgs.", "decreto.legislativo", "DECRETO LEGISLATIVO"),
        ("decreto-legge", "decreto.legge", "DECRETO-LEGGE"), ("decreto legge", "decreto.legge", "DECRETO-LEGGE"),
        ("regio decreto-legge", "regio.decreto.legge", "REGIO DECRETO-LEGGE"),
        ("regio decreto", "regio.decreto", "REGIO DECRETO"), ("r.d.", "regio.decreto", "REGIO DECRETO"),
        ("legge", "legge", "LEGGE")]
TITOLO = re.compile(r"<title>\s*(.*?)\s+(\d{1,2})[°o]?\s+(\w+)\s+(\d{4}),\s*n\.\s*(\d+)", re.S | re.I)


def tipo_prima(t, cit):
    i = t.find(cit)
    if i < 0:
        return None
    prima = t[max(0, i - 70):i].lower()
    best = None
    for parola, urn, nome in TIPI:
        j = prima.rfind(parola)
        # a parità di fine vince la frase più lunga: "regio decreto-legge" su "decreto-legge" e "legge"
        if j >= 0 and (best is None or (j + len(parola), len(parola)) > (best[0], best[3])):
            best = (j + len(parola), urn, nome, len(parola))
    return best


def data_titolo(h):
    m = TITOLO.search(h or "")
    if not m or m.group(3).lower() not in [x.lower() for x in MESI]:
        return None
    return f"{int(m.group(4)):04d}-{[x.lower() for x in MESI].index(m.group(3).lower()) + 1:02d}-{int(m.group(2)):02d}", m.group(5)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("commi")
    ap.add_argument("uscita")
    ap.add_argument("giudizio")
    ap.add_argument("--pausa", type=float, default=1.5)
    a = ap.parse_args()
    gia = {x["id"] for x in map(json.loads, open(os.path.join(a.giudizio, "esiti.jsonl"), encoding="utf-8"))
           if x["stato"].startswith("confermato") and x["categoria"] == "errore_data"}
    cand = [x for x in map(json.loads, open(os.path.join(a.uscita, "scansione.jsonl"), encoding="utf-8"))
            if x["regola"] in ("data_diversa", "data_inesistente") and x["id"] not in gia]
    ids = {x["id"] for x in cand}
    righe = {}
    for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in ids:
            righe[r["id"]] = r
    cart = os.path.join(a.giudizio, "normattiva")
    conta = {}
    with open(os.path.join(a.uscita, "date.jsonl"), "w", encoding="utf-8") as f:
        for x in cand:
            r = righe[x["id"]]
            esito, dettagli = "errore", {}
            if x["regola"] == "data_diversa":
                fx = x["fatti"]
                tp = tipo_prima(r.get("testo") or "", x["citazione"])
                if not tp or tp[2] != (fx["tipo"] or "").upper():
                    esito = "tipo_diverso"
                else:
                    h = scarica(f"https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:{tp[1]}:{fx['citata']};{fx['numero']}",
                                cart, a.pausa)
                    dt = data_titolo(h)
                    dettagli["risposta_normattiva"] = dt
                    if dt is None:
                        esito = "errore"
                    elif dt[0] == fx["citata"]:
                        esito = "esiste_atto_citato"
                    elif dt != (fx["ufficiale"], fx["numero"]):
                        esito = "risposta_diversa"
                    else:
                        esito = None
            else:
                esito = None
            if esito is None:
                cit = compatto(norm(x["citazione"]))
                v = cerca(cit, r["link_normattiva"], cart, a.pausa)
                if v:
                    esito = "confermato_vigente"
                elif r["atto"]["versione"] == "ORIGINALE":
                    o = cerca(cit, re.sub(r"!vig=[\d-]+$", "", r["link_normattiva"]) + "@originale", cart, a.pausa,
                              con_completo=False)
                    esito = "confermato_originale" if o else "citazione_assente"
                else:
                    esito = "citazione_assente" if v is not None else "errore"
            conta[esito] = conta.get(esito, 0) + 1
            f.write(json.dumps({**x, "esito": esito, **dettagli}, ensure_ascii=False) + "\n")
            f.flush()
    print("fine", conta, flush=True)


if __name__ == "__main__":
    main()
