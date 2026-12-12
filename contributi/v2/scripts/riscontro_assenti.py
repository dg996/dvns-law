"""Secondo controllo su Normattiva per i candidati la cui citazione non era stata trovata (v2, stadio 2b).

Uso: python3 -I riscontro_assenti.py <commi.jsonl.gz> <cartella giudizio> [--pausa 2]

Un controllo a mano su 20 casi "assente" di verifica_normattiva.py ha mostrato due cause tecniche:
- la pagina Normattiva scrive "all' articolo" e "n. 5 ," con spazi che la nostra copia non ha;
- negli articoli molto lunghi (le leggi di bilancio hanno centinaia di commi nell'articolo 1) la pagina
  dell'articolo non contiene tutti i commi.
Per ogni candidato con esito assente in normattiva.jsonl, senza modelli:
1. confronta citazione e pagina già scaricata togliendo tutti gli spazi;
2. se manca ancora, cerca nel testo completo dell'atto (esportazione "atto completo");
3. per i commi letti nella versione originale, cerca nella pagina dell'articolo in versione originale
   (suffisso @originale); non nel testo completo, perché l'esportazione ha lo stesso indirizzo per le due
   versioni e restituisce il testo in vigore.
Esiti: presente_vigente (la citazione è nel testo in vigore), presente_originale (è nel testo originale
pubblicato, poi modificato), assente (non trovata in nessuna delle due), errore.
Scrive <cartella giudizio>/normattiva_bis.jsonl. Le pagine restano in <cartella giudizio>/normattiva/.
"""
import argparse
import gzip
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_normattiva import norm, scarica, testo_pagina  # noqa: E402
import http.cookiejar  # noqa: E402
import urllib.request  # noqa: E402

# l'esportazione dell'atto completo richiede la sessione aperta dalla pagina dell'atto
urllib.request.install_opener(urllib.request.build_opener(urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())))
BASE = "https://www.normattiva.it"


def compatto(s):
    return re.sub(r"\s+", "", s)


def completo(h, cart, pausa):
    m = re.search(r'href="(/esporta/attoCompleto\?[^"]+)"', h or "")
    if not m:
        return None
    return scarica(BASE + m.group(1).replace("&amp;", "&"), cart, pausa)


def cerca(cit, url, cart, pausa, con_completo=True):
    """Cerca la citazione nella pagina dell'articolo e poi nel testo completo dell'atto."""
    h = scarica(url, cart, pausa)
    if h is None:
        return None
    if cit in compatto(testo_pagina(h)):
        return True
    if not con_completo:
        return False
    c = completo(h, cart, pausa)
    return bool(c) and cit in compatto(testo_pagina(c))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("commi")
    ap.add_argument("giudizio")
    ap.add_argument("--pausa", type=float, default=2.0)
    a = ap.parse_args()
    cand = {x["id"]: x for x in map(json.loads, open(os.path.join(a.giudizio, "finale.jsonl"), encoding="utf-8"))}
    assenti = [x["id"] for x in map(json.loads, open(os.path.join(a.giudizio, "normattiva.jsonl"), encoding="utf-8"))
               if x["esito"] == "assente"]
    ids = set(assenti)
    info = {}
    for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in ids:
            info[r["id"]] = (r.get("link_normattiva"), r["atto"].get("versione"))
    cart = os.path.join(a.giudizio, "normattiva")
    conta = {}
    with open(os.path.join(a.giudizio, "normattiva_bis.jsonl"), "w", encoding="utf-8") as f:
        for n, i in enumerate(assenti, 1):
            url, versione = info.get(i, (None, None))
            cit = compatto(norm(cand[i]["citazione"]))
            esito = "errore"
            if url and cit:
                v = cerca(cit, url, cart, a.pausa)
                if v:
                    esito = "presente_vigente"
                elif versione == "ORIGINALE":
                    o = cerca(cit, re.sub(r"!vig=[\d-]+$", "", url) + "@originale", cart, a.pausa,
                              con_completo=False)
                    esito = "presente_originale" if o else ("assente" if o is not None and v is not None else "errore")
                elif v is not None:
                    esito = "assente"
            conta[esito] = conta.get(esito, 0) + 1
            f.write(json.dumps({"id": i, "versione": versione, "esito": esito}, ensure_ascii=False) + "\n")
            if n % 100 == 0:
                print(n, conta, flush=True)
    print("fine", conta, flush=True)


if __name__ == "__main__":
    main()
