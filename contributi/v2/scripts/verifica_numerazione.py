"""Numerazione: salti e doppioni, su tutti gli atti del corpus.

Due controlli, con le funzioni `salti` e `duplicati` di `DvnsLean/Model.lean`:

* articoli: l'indice Normattiva dell'atto elenca ogni articolo mai esistito (anche abrogato o
  inserito dopo). Un numero base che manca nell'indice, o un articolo elencato due volte,
  è un candidato;
* commi: per gli articoli in cui la numerazione dei commi nel corpus ha un salto, la pagina
  dell'articolo nel testo originale. Il salto conta solo se c'è anche lì: un comma abrogato
  dopo non è un errore.

Esiti in `<uscita>/numerazione/verifica_<k>.jsonl`.
uso: FETTA=k/n verifica_numerazione.py commi.jsonl.gz uscita cache
"""
import gzip
import hashlib
import http.cookiejar
import json
import os
import re
import sys
import urllib.request
import html as htmlmod
from collections import defaultdict

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_inesistenti import articolo_mostrato, desig  # noqa: E402
from verifica_normattiva import scarica  # noqa: E402


def salti(ds):
    """Stessa definizione di `Dvns.salti`: dopo n arriva un numero base maggiore di n+1."""
    return [(a, b) for a, b in zip(ds, ds[1:]) if b // 100 > a // 100 + 1]


def duplicati(ds):
    return [a for k, a in enumerate(ds) if a in ds[k + 1:]]


def voci_indice(h):
    """Designazioni dell'indice per gruppo (articolato dell'atto, allegati, testo approvato...),
    nell'ordine della pagina e senza le voci di versione. Un numero ripetuto in gruppi diversi
    (l'articolo 1 del decreto e l'articolo 1 del testo unico allegato) non è un doppione."""
    gruppi, altre, viste = {}, 0, set()
    for path, v in re.findall(r"showArticle\('(/atto/caricaArticolo\?[^']+)'[^>]*class=\"numero_articolo\">([^<]*)<", h):
        v = v.strip()
        if v in ("orig.", "") or re.fullmatch(r"agg\.\s*\d+", v):
            continue
        q = dict(re.findall(r"art\.(\w+)=([^&]*)", htmlmod.unescape(path)))
        d = desig(v)
        voce = (q.get("idGruppo"), q.get("idArticolo"), q.get("idSottoArticolo"))
        if d is None:
            altre += 1
        elif voce not in viste:
            # la stessa voce può comparire più volte, una per versione: conta una sola volta
            viste.add(voce)
            gruppi.setdefault(q.get("flagTipoArticolo", "") + "/" + q.get("idSottoArticolo1", ""), []).append(d)
    return gruppi, altre


def main():
    commi_gz, usc, cache = sys.argv[1:4]
    k, n = map(int, os.environ.get("FETTA", "0/1").split("/"))
    os.makedirs(os.path.join(usc, "numerazione"), exist_ok=True)
    os.makedirs(cache, exist_ok=True)
    out_p = os.path.join(usc, "numerazione", f"verifica_{k}.jsonl")
    fatti = set()
    cart_out = os.path.join(usc, "numerazione")
    for f in os.listdir(cart_out):
        if f.startswith("verifica_") and f.endswith(".jsonl"):
            fatti |= {(x["codice"], x["articolo"]) for x in map(json.loads, open(os.path.join(cart_out, f), encoding="utf-8"))}
    urllib.request.install_opener(urllib.request.build_opener(
        urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())))
    atti, arts = {}, defaultdict(list)
    for riga in gzip.open(commi_gz, "rt", encoding="utf-8"):
        r = json.loads(riga)
        a = r["atto"]
        if int(hashlib.sha256(a["codice"].encode()).hexdigest(), 16) % n != k:
            continue
        atti.setdefault(a["codice"], (a, r["link_normattiva"].split("~")[0]))
        d = desig((r.get("comma") or "").replace("-", " "))
        arts[(a["codice"], r["articolo"])].append((d, r["link_normattiva"].split("!")[0]))
    out = open(out_p, "a", encoding="utf-8")

    def scrivi(rec):
        out.write(json.dumps(rec, ensure_ascii=False) + "\n")
        out.flush()

    print("atti", len(atti), flush=True)
    for cod, (a, url) in sorted(atti.items()):
        if (cod, "") in fatti:
            continue
        rec = {"codice": cod, "articolo": "", "regola": "articoli", "atto": f"{a.get('tipo')} {a.get('data')} n. {a.get('numero')}",
               "link": url}
        h = scarica(url, cache, 1.0)
        gruppi, altre = voci_indice(h or "")
        rec["gruppi"], rec["altre_voci"] = gruppi, altre
        if not gruppi:
            rec["esito"] = "pagina_non_raggiunta"
        else:
            rec["salti"] = {g: salti(sorted(set(ds))) for g, ds in gruppi.items() if salti(sorted(set(ds)))}
            rec["duplicati"] = {g: duplicati(ds) for g, ds in gruppi.items() if duplicati(ds)}
            rec["esito"] = "candidato" if (rec["salti"] or rec["duplicati"]) else "regolare"
        scrivi(rec)
    for (cod, art), cs in sorted(arts.items()):
        if (cod, art) in fatti:
            continue
        ds = sorted({d for d, _ in cs if d})
        if not salti(ds) or ds[0] // 100 != 1:
            continue
        link = cs[0][1]
        rec = {"codice": cod, "articolo": art, "regola": "commi", "atto": atti[cod][0].get("tipo"),
               "link": link, "commi_corpus": ds, "salti_corpus": salti(ds)}
        ho = scarica(link + "@originale", cache, 1.0)
        a_d = desig(art.replace("-", " "))
        if a_d is None or articolo_mostrato(ho) != a_d:
            rec["esito"] = "originale_non_raggiunto"
        else:
            co = [d for d in (desig(x.replace("-", " ")) for x in re.findall(r'comma-num-akn">([^<]*)<', ho)) if d]
            rec["commi_originale"] = co
            if len(co) < 2:
                rec["esito"] = "originale_senza_numeri"
            else:
                so = salti(co)
                rec["salti_originale"], rec["duplicati_originale"] = so, duplicati(co)
                rec["esito"] = "candidato" if so else "salto_solo_vigente"
        scrivi(rec)
    print("fine", flush=True)


if __name__ == "__main__":
    main()
