"""Rinvii ad articoli o commi che non esistono, su tutti i commi del corpus.

Il corpus segna `art_inesistente` e `comma_inesistente` quando il rinvio non trova la
disposizione nel testo che conosce. Molti sono falsi positivi: articoli inseriti dopo,
allegati, commi non numerati. Per ogni rinvio controlliamo su Normattiva:

* articolo: l'indice dell'atto citato (tutte le versioni, compresi articoli poi abrogati)
  non contiene l'articolo, e la pagina dell'articolo non lo mostra;
* comma: l'articolo esiste, ha commi numerati, e il comma citato non c'è né nel testo
  vigente né nell'originale.

La citazione deve nominare l'atto (numero) e la disposizione: così il bersaglio non è
una deduzione del parser. Esiti per rinvio in `<uscita>/inesistenti/verifica_<k>.jsonl`.

uso: FETTA=k/n verifica_inesistenti.py commi.jsonl.gz uscita cache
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

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_normattiva import scarica  # noqa: E402

LAT = ['', '', 'bis', 'ter', 'quater', 'quinquies', 'sexies', 'septies', 'octies', 'novies', 'decies',
       'undecies', 'duodecies', 'terdecies', 'quaterdecies', 'quinquiesdecies', 'sexiesdecies',
       'septiesdecies', 'octiesdecies', 'noviesdecies', 'vicies']
DES = re.compile(r"^\s*(\d+)\s*[-\s]?\s*([a-z]*)\s*\.?\s*$", re.I)


def desig(s):
    """'2 bis' -> 202, '14-quater' -> 1404; None se non è una designazione."""
    s = re.sub(r"\([^)]*\)|\bnote\b", " ", s or "", flags=re.I)  # "3(parte 1)", "3 (commi 1-52)", "3 note"
    m = DES.match(s)
    if not m:
        return None
    suf = m.group(2).lower()
    if suf and suf not in LAT:
        return None
    return int(m.group(1)) * 100 + (LAT.index(suf) if suf else 0)


def indice(h):
    """Designazioni degli articoli nell'indice dell'atto; il secondo valore conta le voci non numeriche."""
    voci = [v.strip() for v in re.findall(r'numero_articolo">([^<]*)<', h)]
    arts, altre = set(), 0
    for v in voci:
        if v in ("orig.", "") or re.fullmatch(r"agg\.\s*\d+", v):
            continue
        d = desig(v)
        if d is None:
            altre += 1
        else:
            arts.add(d)
    return arts, altre


def articolo_mostrato(h):
    m = re.search(r'article-num-akn"[^>]*>\s*(?:Art\.|Articolo)\s*([^<]+)<', h or "")
    return desig(m.group(1).replace("-", " ")) if m else None


NUMERO_COMMA = re.compile(r"(?:^|[\s(])(\d{1,3})(?:[-\s]?(" + "|".join(LAT[2:]) + r"))?\.\s+[A-Z(«\"']")


def commi(h):
    """Commi numerati della pagina: quelli marcati e quelli che iniziano il testo con "N." o "N-bis."
    (per gli articoli lunghi Normattiva marca solo i primi commi). Leggere troppi numeri fa solo
    contare presente un comma in più, cioè meno errori."""
    marcati = {d for d in (desig(x.replace("-", " ")) for x in re.findall(r'comma-num-akn">([^<]*)<', h or "")) if d}
    i = (h or "").find("bodyTesto")
    if i < 0:
        return marcati
    t = re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", h[i:]))
    t = t.split(" Torna su ")[0]
    letti = {int(m.group(1)) * 100 + (LAT.index(m.group(2).lower()) if m.group(2) else 0) for m in NUMERO_COMMA.finditer(t)}
    return marcati | letti


MESI = ["gennaio", "febbraio", "marzo", "aprile", "maggio", "giugno", "luglio", "agosto",
        "settembre", "ottobre", "novembre", "dicembre"]
DATA = re.compile(r"(\d{1,2})[°o]?\s+(" + "|".join(MESI) + r")\s+(\d{4})")


def date_coerenti(pezzo, data):
    """Le date scritte vicino al rinvio devono essere quella dell'atto citato (aaaa-mm-gg)."""
    if not data:
        return False
    a, m, g = data.split("-")
    piene = [(int(x.group(3)), MESI.index(x.group(2)) + 1, int(x.group(1))) for x in DATA.finditer(pezzo)]
    if piene:
        return (int(a), int(m), int(g)) in piene
    anni = re.findall(r"\b(1[89]\d\d|20\d\d)\b", pezzo)
    return not anni or a in anni


def nomina(testo, numero, art, com, data=""):
    """La citazione dice proprio "articolo art [comma com] ... n. numero" senza altri atti in mezzo.

    L'articolo (e il comma, se c'è) deve precedere il primo "n. <numero>" che segue, a meno di
    150 caratteri, senza un altro articolo in mezzo: così il bersaglio è quello scritto e non
    una deduzione del parser."""
    t = testo.lower()
    if "allegat" in t or "tabell" in t or "presente" in t:
        return False
    ba = re.match(r"\d+", art or "")
    if not ba:
        return False
    for m in re.finditer(rf"(?:articol[oi]|artt?\.)\s*{ba.group()}\b", t):
        resto = t[m.end():]
        nm = re.search(r"n\.\s*(\d+)", resto)
        if not nm or nm.group(1) != numero or nm.start() > 150:
            continue
        if re.search(r"articol|artt?\.", resto[:nm.start()]):
            continue
        if com:
            bc = re.match(r"\d+", com)
            vicino = t[max(0, m.start() - 60):m.end() + nm.start()]
            if not bc or not re.search(rf"comm[ai]\s*{bc.group()}\b", vicino):
                continue
        if not date_coerenti(t[m.start():m.end() + nm.end() + 40], data):
            continue
        return True
    return False


def commi_versioni(h, a_d, cache):
    """Unione dei commi numerati di tutte le versioni dell'articolo (originale e aggiornamenti),
    lette dall'indice della pagina multivigente. None se l'articolo non è nell'indice."""
    voci = re.findall(r"showArticle\('(/atto/caricaArticolo\?[^']+)'[^>]*class=\"numero_articolo\">([^<]*)<", h or "")
    gruppi, chiave = {}, None
    for path, lab in voci:
        path = htmlmod.unescape(path)
        q = dict(re.findall(r"art\.(\w+)=([^&]*)", path))
        k = (q.get("idGruppo"), q.get("idArticolo"), q.get("idSottoArticolo"))
        gruppi.setdefault(k, []).append(path)
        if chiave is None and desig(lab.strip()) == a_d:
            chiave = k
    if chiave is None:
        return None, 0
    tutti, lette = set(), 0
    for path in gruppi[chiave]:
        hv = scarica("https://www.normattiva.it" + path, cache, 1.0)
        if hv and articolo_mostrato(hv) == a_d:
            tutti |= commi(hv)
            lette += 1
    return tutti, lette


def main():
    commi_gz, usc, cache = sys.argv[1:4]
    k, n = map(int, os.environ.get("FETTA", "0/1").split("/"))
    os.makedirs(os.path.join(usc, "inesistenti"), exist_ok=True)
    os.makedirs(cache, exist_ok=True)
    out_p = os.path.join(usc, "inesistenti", f"verifica_{k}.jsonl")
    fatti = set()
    cart_out = os.path.join(usc, "inesistenti")
    for f in os.listdir(cart_out):
        if f.startswith("verifica_") and f.endswith(".jsonl"):
            fatti |= {(x["id"], x["i"]) for x in map(json.loads, open(os.path.join(cart_out, f), encoding="utf-8"))}
    urllib.request.install_opener(urllib.request.build_opener(
        urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())))
    lavori = []
    for riga in gzip.open(commi_gz, "rt", encoding="utf-8"):
        r = json.loads(riga)
        for i, x in enumerate(r.get("rinvii") or []):
            if x.get("esito") not in ("art_inesistente", "comma_inesistente"):
                continue
            b = x.get("bersaglio") or {}
            if not b.get("codice") or int(hashlib.sha256(b["codice"].encode()).hexdigest(), 16) % n != k:
                continue
            if (r["id"], i) not in fatti:
                lavori.append((r["id"], i, x))
    lavori.sort(key=lambda t: t[2]["bersaglio"]["codice"])
    lavori = lavori[:int(os.environ.get("LIMITE", len(lavori)))]
    print("rinvii da verificare", len(lavori), flush=True)
    out = open(out_p, "a", encoding="utf-8")
    for cid, i, x in lavori:
        b = x["bersaglio"]
        cosa = "art" if x["esito"] == "art_inesistente" else "comma"
        art, com = x.get("bersaglio_articolo") or "", x.get("bersaglio_comma") or ""
        rec = {"id": cid, "i": i, "regola": cosa, "testo": x.get("testo"), "codice": b["codice"],
               "atto": f"{b.get('tipo')} {b.get('data')} n. {b.get('numero')}", "articolo": art, "comma": com,
               "link": b.get("link_normattiva_articolo") or b.get("link_normattiva")}
        a_d, c_d = desig(art.replace("-", " ")), desig(com.replace("-", " "))
        if a_d is None or (cosa == "comma" and c_d is None):
            rec["esito"] = "designazione_illeggibile"
        elif not nomina(x.get("testo") or "", str(b.get("numero")), art, com if cosa == "comma" else "", b.get("data") or ""):
            rec["esito"] = "citazione_non_esplicita"
        else:
            h = scarica(b["link_normattiva"].split("!")[0], cache, 1.0)
            arts, altre = indice(h or "")
            rec["articoli"] = sorted(arts)
            if not h or not arts:
                rec["esito"] = "pagina_non_raggiunta"
            elif cosa == "art":
                ha = scarica(rec["link"], cache, 1.0) if "~art" in (rec["link"] or "") else None
                if a_d in arts or articolo_mostrato(ha) == a_d:
                    rec["esito"] = "articolo_presente"
                elif altre:
                    rec["esito"] = "atto_con_allegati"
                else:
                    rec["esito"] = "articolo_assente"
            else:
                if a_d not in arts:
                    rec["esito"] = "articolo_non_in_indice"
                else:
                    url = b["link_normattiva"].split("!")[0] + f"~art{art.replace('-', '').replace(' ', '')}"
                    # la pagina multivigente va riletta: apre la sessione che caricaArticolo richiede
                    pc = os.path.join(cache, hashlib.sha256(url.encode()).hexdigest()[:24] + ".html")
                    if os.path.exists(pc):
                        os.remove(pc)
                    hm = scarica(url, cache, 1.0)
                    cv, lette = commi_versioni(hm, a_d, cache)
                    ho = scarica(url + "@originale", cache, 1.0)
                    co = commi(ho) if articolo_mostrato(ho) == a_d else set()
                    if cv is None or not lette:
                        rec["esito"] = "versioni_non_raggiunte"
                    else:
                        tutti = cv | co
                        rec["commi_versioni"], rec["versioni_lette"] = sorted(tutti), lette
                        if len(tutti) < 2:
                            rec["esito"] = "commi_non_numerati"
                        elif c_d in tutti:
                            rec["esito"] = "comma_presente"
                        elif c_d < max(tutti):
                            # dentro la numerazione mostrata: un troncamento della pagina non lo spiega
                            rec["esito"] = "comma_assente"
                        elif max(tutti) < 5000 and {d // 100 for d in tutti} == set(range(1, max(tutti) // 100 + 1)):
                            # oltre l'ultimo comma di un articolo breve, numerato senza salti
                            rec["esito"] = "comma_assente"
                        else:
                            rec["esito"] = "comma_oltre_pagina"
        out.write(json.dumps(rec, ensure_ascii=False) + "\n")
        out.flush()
    print("fine", flush=True)


if __name__ == "__main__":
    main()
