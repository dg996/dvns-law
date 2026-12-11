"""Filtro finale dei rinvii a norme abrogate confermati (v2, prima fase e lettura completa).

Uso: python3 -I filtro_rinvii.py <commi.jsonl.gz> <cartella giudizio> <cartella completa> <cache>

I due giudici hanno confermato anche commi che non sono errori. Questo filtro, senza modelli, toglie:
- commi modificativi o di conversione: il comma modifica, sostituisce, inserisce, abroga o converte la norma
  citata ("sono apportate le seguenti modificazioni", "è sostituito dal seguente", "le parole: ...",
  "è convertito in legge"). Ha esaurito il suo effetto quando è entrato in vigore e non è un rinvio rotto;
- deleghe: il comma fissa "principi e criteri direttivi" di una delega, che si esaurisce con l'esercizio;
- clausola generale di corrispondenza: il testo completo dell'atto che abroga (export attoCompleto di
  Normattiva) contiene una frase del tipo "i richiami alla legge ... n. N, ovunque presenti, si intendono
  riferiti ..." che nomina l'atto citato (numero e anno). Per esempio l'art. 116 del d.lgs 159/2011 per le
  leggi 1423/1956 e 575/1965. Il rilevatore della verifica cercava la clausola solo vicino all'abrogazione.
Scrive <cartella completa>/rinvii_esclusi.json: {id: motivo}. gen_lean_v2.py non genera il teorema per
questi commi e non li conta.
"""
import collections
import gzip
import hashlib
import http.cookiejar
import json
import os
import re
import sys
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_normattiva import scarica  # noqa: E402
from verifica_rinvii import BASE, abrogante, testo  # noqa: E402

MOD = re.compile(r"sono apportate le seguenti modific|(?:e'|è|sono) (?:sostituit|inserit|aggiunt|abrogat|soppress|modificat)"
                 r"|le parole:|(?:e'|è) convertito in legge", re.I)
DELEGA = re.compile(r"principi e criteri direttivi", re.I)
CLAUSOLA = re.compile(r"si intendono (?:riferit|effettuat|fatt|operat)", re.I)
INIZIO_COMMA = re.compile(r"(?:^|\s)\d+(?:-[a-z]+)?\.\s+(?=[A-Z(])")


def clausole(tc):
    """Frasi "i richiami a ... si intendono riferiti a ...": dal comma che contiene la formula
    (inizio "N. " più vicino, al massimo 600 caratteri prima) fino a 200 caratteri dopo."""
    for m in CLAUSOLA.finditer(tc):
        prima = tc[max(0, m.start() - 600):m.start()]
        inizi = list(INIZIO_COMMA.finditer(prima))
        if inizi:
            prima = prima[inizi[-1].start():]
        s = prima + tc[m.start():m.end() + 200]
        if re.search(r"richiam|riferiment|rinvi", prima, re.I):
            yield s


def completo(ab, cache):
    """Testo completo dell'atto che abroga; l'export vuole la sessione aperta dalla pagina dell'atto."""
    urn = f"{BASE}/uri-res/N2Ls?urn:nir:stato:{ab['tipo']}:{ab['data']};{ab['numero']}"
    for tent in range(2):
        h = scarica(urn, cache, 0.8)
        m = re.search(r'href="(/esporta/attoCompleto\?[^"]+)"', h or "")
        if not m:
            return None
        url = BASE + m.group(1).replace("&amp;", "&")
        c = scarica(url, cache, 0.8)
        if c and "Normattiva - Errore" not in c and len(c) > 2000:
            return testo(c)
        for u in (urn, url):
            p = os.path.join(cache, hashlib.sha256(u.encode()).hexdigest()[:24] + ".html")
            if os.path.exists(p):
                os.remove(p)
    return None


def main():
    commi_gz, giud, compl, cache = sys.argv[1:5]
    urllib.request.install_opener(urllib.request.build_opener(
        urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())))
    conf = set()
    for c in (giud, compl):
        for x in map(json.loads, open(os.path.join(c, "esiti.jsonl"), encoding="utf-8")):
            if x["categoria"] == "rinvio_abrogato" and x["stato"] in ("confermato", "confermato_originale"):
                conf.add(x["id"])
    esclusi, testi, conta = {}, {}, {}
    coppie = collections.Counter()
    for riga in gzip.open(commi_gz, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] not in conf:
            continue
        t = r.get("testo") or ""
        if MOD.search(t):
            esclusi[r["id"]] = "comma modificativo o di conversione"
            continue
        if DELEGA.search(t):
            esclusi[r["id"]] = "principi e criteri direttivi di una delega"
            continue
        rotti, salvati = 0, 0
        for x in r.get("rinvii") or []:
            if x.get("esito") not in ("atto_abrogato", "art_abrogato", "comma_abrogato"):
                continue
            rotti += 1
            b = x.get("bersaglio") or {}
            nota = x.get("nota_ufficiale") or ""
            ab = abrogante(nota)
            if not ab:
                # come gen_lean_v2: senza nota nel rinvio, l'atto che abroga si legge nella pagina dell'atto citato
                url = b.get("link_normattiva_articolo") if x["esito"] != "atto_abrogato" else None
                url = url or b.get("link_normattiva")
                h = scarica(url, cache, 1.5) if url else None
                ab = abrogante(testo(h)) if h else None
            if not ab or not ab.get("tipo") or not b.get("numero") or not b.get("data"):
                continue
            k = (ab["tipo"], ab["data"], ab["numero"])
            if k not in testi:
                testi[k] = completo(ab, cache)
            tc = testi[k]
            if not tc:
                continue
            num, anno = str(b["numero"]), b["data"][:4]
            # numero e anno dello stesso atto, scritti insieme: "<anno>, n. <numero>"
            atto = re.compile(rf"\b{anno}\s*,\s*n\.\s*{num}\b")
            for s in clausole(tc):
                if atto.search(s):
                    salvati += 1
                    coppie[(f"{b.get('tipo')} {num}/{anno}", f"{ab['tipo']} {ab['numero']}/{ab['data'][:4]}")] += 1
                    break
        if rotti and salvati == rotti:
            esclusi[r["id"]] = "clausola generale di corrispondenza nell'atto che abroga"
    for v in esclusi.values():
        conta[v] = conta.get(v, 0) + 1
    json.dump(esclusi, open(os.path.join(compl, "rinvii_esclusi.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=0)
    print("confermati", len(conf), "esclusi", len(esclusi), conta, "atti abroganti letti", len(testi),
          "senza testo", sum(1 for v in testi.values() if not v), flush=True)
    for (citato, abrogante_), n in coppie.most_common():
        print(f"  {n:4d}  {citato}  coperto da  {abrogante_}")


if __name__ == "__main__":
    main()
