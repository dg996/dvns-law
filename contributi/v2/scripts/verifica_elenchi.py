"""Rinvii ad articoli inesistenti scritti dentro un elenco (v2, lettura completa).

Uso: FETTA=k/n python3 -I verifica_elenchi.py <commi.jsonl.gz> <cartella uscita> <cache>

verifica_inesistenti.py scarta come citazione_non_esplicita i rinvii il cui frammento non contiene da solo
"articolo N ... n. NUMERO", per esempio "articoli 7-bis, commi 1 e 2, e 8 del decreto-legge 23 maggio 2008,
n. 92". Qui si rilegge il testo intero del comma: il frammento deve cominciare con "articolo/articoli/art."
seguito dal numero dell'articolo, e tra il frammento e l'atto citato possono stare solo parole di elenco
(e, commi, lettere, numeri, seguenti, del...). Poi l'atto: il tipo scritto deve essere quello dell'atto citato,
il primo "n." deve essere il suo numero e le date scritte devono essere coerenti con la sua data.
Per i casi che passano si ripetono i controlli degli articoli: indice dell'atto su Normattiva, pagina
dell'articolo e intestazione "Art. N" nel testo completo (export attoCompleto, con una nuova sessione).
Esiti in inesistenti/elenchi_<k>.jsonl: forma_non_valida, pagina_non_raggiunta, articolo_presente,
atto_con_allegati, testo_completo_non_trovato, intestazione_nel_testo, articolo_assente (errore).
"""
import gzip
import hashlib
import html as htmlmod
import http.cookiejar
import json
import os
import re
import sys
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from filtro_inesistenti import ESCLUSI, TIPI, intestazione  # noqa: E402
from verifica_inesistenti import articolo_mostrato, date_coerenti, desig, indice  # noqa: E402
from verifica_normattiva import scarica  # noqa: E402

PAROLE = {"e", "ed", "comma", "commi", "lettera", "lettere", "numero", "numeri", "articolo", "articoli", "art",
          "artt", "seguenti", "ss", "del", "della", "dello", "dell'", "di", "cui", "al", "alla", "ai", "agli",
          "primo", "secondo", "terzo", "quarto", "quinto", "sesto", "periodo", "periodi", "nonche'", "nonché"}
SUF = r"(?:bis|ter|quater|quinquies|sexies|septies|octies|novies|nonies|decies)"
TOKEN = re.compile(rf"\d+(?:\s*-?\s*{SUF})?|[a-z]\)|{SUF}|[a-zà-ù']+|[,.()-]")
TIPO = re.compile(r"(legge|decreto|regio|d\.\s*l|d\.\s*p|r\.\s*d|codice|testo unico)")


def tipo_coerente(dopo, tipo):
    for pat, parola in TIPI:
        if re.match(pat, dopo):
            return parola in tipo
    if dopo.startswith("legge"):
        return tipo.startswith("LEGGE") and "COSTITUZIONALE" not in tipo
    return False


def elenco_valido(testo, frammento, art, numero, data, tipo):
    t, f = testo.lower(), (frammento or "").lower().strip()
    base = re.match(r"\d+", art or "")
    if not f or not base or not re.match(rf"(?:articol[oi]|artt?\.)\s*{base.group()}\b", f):
        return False
    if "allegat" in t or "tabell" in t:
        return False
    for m in re.finditer(re.escape(f), t):
        resto = t[m.end():m.end() + 300]
        tm = TIPO.search(resto)
        if not tm or ";" in resto[:tm.start()]:
            continue
        if any(w not in PAROLE and not re.fullmatch(rf"\d+(?:\s*-?\s*{SUF})?|[a-z]\)|{SUF}|[,.()-]", w)
               for w in TOKEN.findall(resto[:tm.start()])):
            continue
        dopo = resto[tm.start():]
        nm = re.search(r"n\.\s*(\d+)", dopo)
        if not nm or nm.group(1) != numero or nm.start() > 90 or not tipo_coerente(dopo, tipo.upper()):
            continue
        if not date_coerenti(dopo[:nm.end() + 30], data):
            continue
        return True
    return False


def main():
    commi_gz, usc, cache = sys.argv[1:4]
    k, n = map(int, os.environ.get("FETTA", "0/1").split("/"))
    urllib.request.install_opener(urllib.request.build_opener(
        urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())))
    cart = os.path.join(usc, "inesistenti")
    casi = {}
    for f in sorted(os.listdir(cart)):
        if f.startswith("verifica_"):
            for x in map(json.loads, open(os.path.join(cart, f), encoding="utf-8")):
                if x["regola"] == "art" and x["esito"] == "citazione_non_esplicita":
                    casi[(x["id"], x["i"])] = x
    chiavi = sorted(casi)[k::n]
    ids = {i for i, _ in chiavi}
    righe = {}
    for riga in gzip.open(commi_gz, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in ids:
            righe[r["id"]] = r
    out_p = os.path.join(cart, f"elenchi_{k}.jsonl")
    fatti = {(x["id"], x["i"]) for x in map(json.loads, open(out_p, encoding="utf-8"))} if os.path.exists(out_p) else set()
    out = open(out_p, "a", encoding="utf-8")
    for key in chiavi:
        if key in fatti:
            continue
        x = dict(casi[key])
        r = righe.get(x["id"], {})
        rv = (r.get("rinvii") or [])[x["i"]] if x["i"] < len(r.get("rinvii") or []) else {}
        b = rv.get("bersaglio") or {}
        a_d = desig((x["articolo"] or "").replace("-", " "))
        if x["id"] in ESCLUSI or a_d is None or not elenco_valido(r.get("testo") or "", x["testo"], x["articolo"],
                                                                 str(b.get("numero")), b.get("data") or "",
                                                                 b.get("tipo") or ""):
            x["esito2"] = "forma_non_valida"
        else:
            base = b["link_normattiva"].split("!")[0]
            h = scarica(base, cache, 1.0)
            arts, altre = indice(h or "")
            x["articoli"] = sorted(arts)
            ha = scarica(x["link"], cache, 1.0) if "~art" in (x["link"] or "") else None
            if not h or not arts:
                x["esito2"] = "pagina_non_raggiunta"
            elif a_d in arts or articolo_mostrato(ha) == a_d:
                x["esito2"] = "articolo_presente"
            elif altre:
                x["esito2"] = "atto_con_allegati"
            else:
                m = re.search(r'href="(/esporta/attoCompleto\?[^"]+)"', h)
                hc = ""
                if m:
                    url = "https://www.normattiva.it" + m.group(1).replace("&amp;", "&")
                    for u in (base, url):  # l'export vuole la sessione aperta dalla pagina dell'atto
                        pc = os.path.join(cache, hashlib.sha256(u.encode()).hexdigest()[:24] + ".html")
                        if os.path.exists(pc):
                            os.remove(pc)
                    scarica(base, cache, 1.0)
                    hc = scarica(url, cache, 1.0) or ""
                testo = htmlmod.unescape(re.sub(r"<[^>]+>", "\n", hc)) if hc and "Normattiva - Errore" not in hc else ""
                if len(testo) < 500:
                    x["esito2"] = "testo_completo_non_trovato"
                elif intestazione(testo, a_d):
                    x["esito2"] = "intestazione_nel_testo"
                else:
                    x["esito2"] = "articolo_assente"
        out.write(json.dumps(x, ensure_ascii=False) + "\n")
        out.flush()
        print(x["id"], x["esito2"], flush=True)
    print("fatto", flush=True)


if __name__ == "__main__":
    main()
