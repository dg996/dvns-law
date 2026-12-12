"""Controlla su Normattiva che la citazione di ogni candidato compaia nel testo ufficiale (v2, stadio 2).

Uso: python3 -I verifica_normattiva.py <commi.jsonl.gz> <cartella giudizio> [--pausa 2]

Per ogni voce dei lotti in <cartella giudizio>/lotti scarica la pagina dell'articolo su Normattiva (il link
del comma nel file dei commi, testo vigente alla data del corpus) e cerca la citazione del primo lettore dopo
una normalizzazione: minuscole, accenti resi come apostrofi (la banca dati scrive e', puo'), spazi, trattini
e doppie parentesi (( )) uniformati. Non usa modelli. Esiti per voce:
- presente: la citazione è nel testo ufficiale dell'articolo, quindi il difetto non è della nostra copia;
- assente: la citazione non c'è (testo modificato dopo la versione letta, difetto della copia, oppure una
  pagina che Normattiva divide in più parti): il candidato non si pubblica senza un controllo a mano;
- errore: pagina non raggiunta.
Le pagine scaricate restano in <cartella giudizio>/normattiva/ (non vanno nel repository) e il lavoro
riprende da quelle già presenti. Scrive <cartella giudizio>/normattiva.jsonl.
"""
import argparse
import gzip
import hashlib
import html
import json
import os
import re
import time
import unicodedata
import urllib.request

ACCENTI = {"à": "a'", "è": "e'", "é": "e'", "ì": "i'", "ò": "o'", "ù": "u'"}


def norm(s):
    s = (s or "").lower()
    s = "".join(ACCENTI.get(c, c) for c in s)
    s = unicodedata.normalize("NFKC", s)
    s = s.replace("’", "'").replace("‘", "'").replace("`", "'").replace("«", '"').replace("»", '"')
    s = s.replace("((", " ").replace("))", " ")
    s = re.sub(r"[‐-―−-]", "-", s)
    s = re.sub(r"\s+", " ", s)
    return s.strip()


def testo_pagina(h):
    t = re.sub(r"<script.*?</script>|<style.*?</style>", " ", h, flags=re.S | re.I)
    t = html.unescape(re.sub(r"<[^>]*>", " ", t))
    return norm(t)


def scarica(url, cart, pausa):
    p = os.path.join(cart, hashlib.sha256(url.encode()).hexdigest()[:24] + ".html")
    if os.path.exists(p):
        return open(p, encoding="utf-8", errors="replace").read()
    for tent in range(3):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0 (verifica testi normativi)"})
            with urllib.request.urlopen(req, timeout=60) as f:
                h = f.read().decode("utf-8", errors="replace")
            open(p, "w", encoding="utf-8").write(h)
            time.sleep(pausa)
            return h
        except Exception as e:  # noqa: BLE001
            print("errore", url, type(e).__name__, str(e)[:120], flush=True)
            time.sleep(10 * (tent + 1))
    return None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("commi")
    ap.add_argument("giudizio")
    ap.add_argument("--pausa", type=float, default=2.0)
    a = ap.parse_args()
    cart_l = os.path.join(a.giudizio, "lotti")
    voci = []
    for nome in sorted(json.load(open(os.path.join(cart_l, "indice.json")))):
        lotto = json.load(open(os.path.join(cart_l, f"{nome}.json"), encoding="utf-8"))["voci"]
        chiavi = json.load(open(os.path.join(cart_l, f"{nome}.chiavi.json")))
        for v, i in zip(lotto, chiavi):
            voci.append((i, v["lettura_opus"]["citazione"]))
    ids = {i for i, _ in voci}
    link = {}
    for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in ids:
            link[r["id"]] = r.get("link_normattiva")
    cart_p = os.path.join(a.giudizio, "normattiva")
    os.makedirs(cart_p, exist_ok=True)
    conta = {}
    with open(os.path.join(a.giudizio, "normattiva.jsonl"), "w", encoding="utf-8") as f:
        for n, (i, cit) in enumerate(voci, 1):
            url = link.get(i)
            h = scarica(url, cart_p, a.pausa) if url else None
            if h is None:
                esito = "errore"
            else:
                esito = "presente" if norm(cit) and norm(cit) in testo_pagina(h) else "assente"
            conta[esito] = conta.get(esito, 0) + 1
            f.write(json.dumps({"id": i, "link": url, "esito": esito}, ensure_ascii=False) + "\n")
            if n % 200 == 0:
                print(n, conta, flush=True)
    print("fine", conta, flush=True)


if __name__ == "__main__":
    main()
