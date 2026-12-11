"""Verifica deterministica dei rinvii a norme abrogate rimasti da verificare (v2, stadio 3).

Uso: python3 -I verifica_rinvii.py <commi.jsonl.gz> <cartella giudizio> [--pausa 2]

Legge <cartella giudizio>/finale.jsonl (combina.py) e prende i candidati con stato da_verificare. Per ognuno,
senza modelli:
1. se la citazione non è nel testo vigente su Normattiva (normattiva.jsonl e normattiva_bis.jsonl), il comma è già cambiato:
   classe superato_sul_vigente;
2. per ogni rinvio che il controllo automatico dà come abrogato, trova l'atto che lo abroga: dalla nota
   ufficiale nel file dei commi o, se manca, dalla pagina Normattiva della norma citata;
3. scarica il testo completo dell'atto abrogante (esportazione "atto completo" di Normattiva) e cerca una
   clausola di corrispondenza ("i riferimenti a ... si intendono fatti a ..."), con la stessa espressione
   regolare della v1 (scripts/classify_storico.py);
4. annota le date: un comma scritto dopo l'atto abrogante rinviava già a una norma abrogata.
Classi: superato_sul_vigente, salvato_da_clausola (tutti i rinvii abrogati hanno un abrogante con clausola),
rotto (almeno un rinvio senza clausola), abrogante_non_trovato, nessun_rinvio_abrogato.
Le classi rotto, abrogante_non_trovato e nessun_rinvio_abrogato passano al giudizio con i fatti raccolti.
Scrive <cartella giudizio>/rinvii.jsonl. Le pagine restano in <cartella giudizio>/normattiva/.
"""
import argparse
import gzip
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_normattiva import scarica  # noqa: E402
import http.cookiejar  # noqa: E402
import urllib.request  # noqa: E402

# l'esportazione dell'atto completo richiede la sessione aperta dalla pagina dell'atto
urllib.request.install_opener(urllib.request.build_opener(urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())))

MESI = ["GENNAIO", "FEBBRAIO", "MARZO", "APRILE", "MAGGIO", "GIUGNO", "LUGLIO", "AGOSTO", "SETTEMBRE",
        "OTTOBRE", "NOVEMBRE", "DICEMBRE"]
ABROG = re.compile(r"ABROGAT[OAIE]\s+(?:DALLA|DALLO|DALL'|DAL|DA)\s*(?P<tipo>[A-Z][A-Z.\s'-]{0,40}?)\s+"
                   r"(?P<g>\d{1,2})[°O]?\s+(?P<m>[A-Z]+)\s+(?P<a>\d{4}),?\s*N\.\s*(?P<n>\d+)", re.I)
TIPI = {"DLGS": "decreto.legislativo", "DECRETOLEGISLATIVO": "decreto.legislativo",
        "DPR": "decreto.del.presidente.della.repubblica",
        "DECRETODELPRESIDENTEDELLAREPUBBLICA": "decreto.del.presidente.della.repubblica",
        "L": "legge", "LEGGE": "legge", "DL": "decreto.legge", "DECRETOLEGGE": "decreto.legge",
        "RD": "regio.decreto", "REGIODECRETO": "regio.decreto", "RDL": "regio.decreto.legge",
        "REGIODECRETOLEGGE": "regio.decreto.legge"}
# la clausola della v1 (scripts/classify_storico.py), con in più "presente regolamento": la v1 la mancava
# per esempio nel d.P.R. 322/1998, art. 9, comma 10, riconosciuto poi a mano in #9
CLAUS = re.compile(r"(riferiment|rinvi|richiam)[^.;]{0,250}?(si intend[eo]no|s'intend[eo]no|si intende|deve intendersi|"
                   r"devono intendersi)[^.;]{0,250}?(corrispondent|present[ei] (decreto|codice|testo unico|legge|regolamento))", re.I)
TAGLIA = re.compile(r"semplificazione|taglia|abrogazione di disposizioni|disposizioni legislative statali anteriori", re.I)
BASE = "https://www.normattiva.it"


def testo(h):
    import html as H
    t = re.sub(r"<script.*?</script>|<style.*?</style>", " ", h, flags=re.S | re.I)
    return re.sub(r"\s+", " ", H.unescape(re.sub(r"<[^>]*>", " ", t)))


def abrogante(s):
    m = ABROG.search(s or "")
    if not m:
        return None
    tipo = TIPI.get(re.sub(r"[^A-Z]", "", m.group("tipo").upper()))
    try:
        data = f"{m.group('a')}-{MESI.index(m.group('m').upper()) + 1:02d}-{int(m.group('g')):02d}"
    except ValueError:
        return None
    return {"nota": m.group(0), "tipo": tipo, "data": data, "numero": m.group("n")}


def testo_completo(ab, cart, pausa, cache):
    if not ab["tipo"]:
        return None, None
    urn = f"{BASE}/uri-res/N2Ls?urn:nir:stato:{ab['tipo']}:{ab['data']};{ab['numero']}"
    if urn in cache:
        return cache[urn]
    h = scarica(urn, cart, pausa)
    out = (None, None)
    if h:
        m = re.search(r'href="(/esporta/attoCompleto\?[^"]+)"', h)
        tit = re.search(r"<title>(.*?)</title>", h, re.S)
        if m:
            c = scarica(BASE + m.group(1).replace("&amp;", "&"), cart, pausa)
            out = (testo(c) if c else None, tit.group(1).strip() if tit else "")
    cache[urn] = out
    return out


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("commi")
    ap.add_argument("giudizio")
    ap.add_argument("--pausa", type=float, default=2.0)
    a = ap.parse_args()
    cand = {x["id"]: x for x in map(json.loads, open(os.path.join(a.giudizio, "finale.jsonl"), encoding="utf-8"))
            if x["stato"] == "da_verificare"}
    righe = {}
    for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in cand:
            righe[r["id"]] = r
    cart = os.path.join(a.giudizio, "normattiva")
    os.makedirs(cart, exist_ok=True)
    cache, conta = {}, {}
    with open(os.path.join(a.giudizio, "rinvii.jsonl"), "w", encoding="utf-8") as f:
        for n, (i, c) in enumerate(sorted(cand.items()), 1):
            r = righe[i]
            fatti = []
            for x in r.get("rinvii") or []:
                if x.get("esito") not in ("atto_abrogato", "art_abrogato", "comma_abrogato"):
                    continue
                b = x.get("bersaglio") or {}
                ab = abrogante(x.get("nota_ufficiale"))
                if ab is None:
                    url = b.get("link_normattiva_articolo") if x["esito"] != "atto_abrogato" else None
                    h = scarica(url or b.get("link_normattiva"), cart, a.pausa) if (url or b.get("link_normattiva")) else None
                    ab = abrogante(testo(h)) if h else None
                fatto = {"rinvio": x.get("testo"), "esito": x["esito"], "citato": f"{b.get('tipo')} {b.get('data')} n. {b.get('numero')}",
                         "abrogante": ab}
                if ab:
                    t, tit = testo_completo(ab, cart, a.pausa, cache)
                    m = CLAUS.search(t or "")
                    fatto["titolo_abrogante"] = tit
                    fatto["clausola"] = t[max(0, m.start() - 150):m.end() + 100] if m else None
                    fatto["testo_abrogante"] = "letto" if t else "non_raggiunto"
                    fatto["taglia_leggi"] = bool(TAGLIA.search(tit or ""))
                    fatto["scritto_dopo_abrogante"] = (r["atto"]["data"] or "") > ab["data"]
                fatti.append(fatto)
            if c.get("normattiva") in ("assente", "presente_originale"):
                classe = "superato_sul_vigente"
            elif not fatti:
                classe = "nessun_rinvio_abrogato"
            elif any(not x["abrogante"] or x.get("testo_abrogante") != "letto" for x in fatti):
                classe = "abrogante_non_trovato"
            elif all(x.get("clausola") for x in fatti):
                classe = "salvato_da_clausola"
            else:
                classe = "rotto"
            conta[classe] = conta.get(classe, 0) + 1
            f.write(json.dumps({"id": i, "classe": classe, "versione": r["atto"]["versione"], "data_atto": r["atto"]["data"],
                                "fatti": fatti}, ensure_ascii=False) + "\n")
            f.flush()
            if n % 100 == 0:
                print(n, conta, flush=True)
    print("fine", conta, flush=True)


if __name__ == "__main__":
    main()
