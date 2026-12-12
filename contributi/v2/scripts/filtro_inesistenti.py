"""Filtro finale, più severo, sui rinvii a disposizioni inesistenti (verifica_inesistenti.py).

Un caso resta solo se le prove sono complete:
* articolo: il testo completo dell'atto (export attoCompleto di Normattiva) non ha un'intestazione
  "Art. N" o "Articolo N". Le leggi di conversione con articolo unico riportano nel testo gli articoli
  dell'atto convertito, che l'indice non elenca;
* comma: l'etichetta del comma ("2-quater") non compare in nessuna versione dell'articolo; in ogni versione dell'articolo i commi sono marcati e la numerazione marcata parte da 1, e il
  comma citato cade dentro la numerazione marcata (non oltre l'ultimo comma: per gli articoli lunghi
  la marcatura può fermarsi prima della fine).

Scrive <uscita>/inesistenti/filtrati.jsonl con l'esito finale e il motivo.
uso: filtro_inesistenti.py uscita cache
"""
import hashlib
import html as htmlmod
import http.cookiejar
import json
import os
import re
import sys
import urllib.request

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_inesistenti import LAT, articolo_mostrato, commi, desig  # noqa: E402
from verifica_normattiva import scarica  # noqa: E402


def in_cache(url, cache):
    p = os.path.join(cache, hashlib.sha256(url.encode()).hexdigest()[:24] + ".html")
    return open(p, encoding="utf-8", errors="replace").read() if os.path.exists(p) else None


def marcati(h):
    return [d for d in (desig(x.replace("-", " ")) for x in re.findall(r'comma-num-akn">([^<]*)<', h or "")) if d]


def intestazione(testo, a_d):
    n, s = a_d // 100, a_d % 100
    suf = rf"[-\s]?{LAT[s]}" if s else r"(?![-\s]?(?:" + "|".join(LAT[2:]) + r")\b)"
    return re.search(rf"(?:^|\n|\s)(?:Art\.|ART\.|Articolo|ARTICOLO)\s*{n}{suf}\s*[.\n(]", testo, re.I) is not None


TIPI = [  # (parola nella citazione, parola che il tipo dell'atto citato deve contenere)
    (r"decreto[- ]legge|d\.\s*l\.(?!\s*gs)", "DECRETO-LEGGE"),
    (r"decreto legislativo|d\.\s*lgs", "DECRETO LEGISLATIVO"),
    (r"decreto del presidente della repubblica|d\.\s*p\.\s*r", "PRESIDENTE DELLA REPUBBLICA"),
    (r"regio decreto|r\.\s*d\.", "REGIO"),
    (r"legge costituzionale", "COSTITUZIONALE"),
]
LEGAME = re.compile(r"^[\s,]*(?:(?:comma|commi|lettera|lettere|numero|primo|secondo|terzo|quarto|quinto|sesto|settimo|"
                    r"ottavo|nono|decimo|ultimo|periodo)\s*[\w'()-]*[\s,]*)*(?:del|della|dello|dell'|di cui al(?:la)?|,)?\s*$")


def forma_valida(testo, x):
    """La citazione ha la forma "articolo N [, comma C] del <tipo> ..." con il tipo dell'atto citato:
    niente elenchi ("; - legge", ", e il decreto", "nonche' alla legge") tra disposizione e atto."""
    t = testo.lower()
    base = re.match(r"\d+", x["articolo"]).group()
    m = re.search(rf"(?:articol[oi]|artt?\.)\s*{base}\b", t)
    if not m:
        return False
    tipo_m = re.search(r"(decreto|legge|d\.\s*l|d\.\s*p|r\.\s*d|regio|codice|testo unico)", t[m.end():])
    if not tipo_m or not LEGAME.match(re.sub(r"^[\s-]*(?:" + "|".join(LAT[2:]) + r")\b", "", t[m.end():m.end() + tipo_m.start()])):
        return False
    tipo = (x.get("atto") or "").upper()
    dopo = t[m.end() + tipo_m.start():]
    for pat, parola in TIPI:
        if re.match(pat, dopo):
            return parola in tipo
    if dopo.startswith("legge"):
        return tipo.startswith("LEGGE") and "COSTITUZIONALE" not in tipo
    return False


# Casi esclusi dopo la verifica a mano su Normattiva, con il motivo: l'indice delle versioni non basta.
ESCLUSI = {
    "005G0293#art_1__para_560": "art. 87, comma 3-bis, d.lgs 259/2003 presente nel testo vigente al 1 gennaio 2015 "
                                "(versione non elencata nell'indice delle versioni)",
    "012G0196#art_3__para_3": "art. 234, comma 2-bis, TUEL inserito dallo stesso DL 174/2012 (art. 3, comma 1, lettera m) "
                              "e poi non confermato in conversione: alla data dell'atto il comma esisteva",
    "086U1020#art_1__para_1020": "gli articoli 8, 17 e 28 sono dello statuto SIAE allegato al DPR 726/1986",
    "094G0291#art_317__para_3": "\"articolo 315\" è un rinvio interno al d.lgs 297/1994, non alla legge 104/1992",
}


def main():
    usc, cache = sys.argv[1:3]
    urllib.request.install_opener(urllib.request.build_opener(
        urllib.request.HTTPCookieProcessor(http.cookiejar.CookieJar())))
    cart = os.path.join(usc, "inesistenti")
    casi = []
    for f in sorted(os.listdir(cart)):
        if f.startswith("verifica_"):
            casi += [x for x in map(json.loads, open(os.path.join(cart, f), encoding="utf-8"))
                     if x["esito"] in ("articolo_assente", "comma_assente")]
    out = open(os.path.join(cart, "filtrati.jsonl"), "w", encoding="utf-8")
    for x in casi:
        a_d = desig(x["articolo"].replace("-", " "))
        if x["id"] in ESCLUSI:
            x["filtro"], x["finale"], x["motivo"] = "escluso_dopo_verifica_manuale", False, ESCLUSI[x["id"]]
        elif not forma_valida(x["testo"] or "", x):
            x["filtro"], x["finale"] = "forma_della_citazione", False
        elif x["regola"] == "art":
            base = x["link"].split("~")[0].split("!")[0]
            h = in_cache(base, cache) or ""
            m = re.search(r'href="(/esporta/attoCompleto\?[^"]+)"', h)
            hc = ""
            if m:
                url = "https://www.normattiva.it" + m.group(1).replace("&amp;", "&")
                hc = in_cache(url, cache) or ""
                if not hc or "Normattiva - Errore" in hc:
                    # l'export richiede la sessione aperta dalla pagina dell'atto: rileggo entrambe
                    for u in (base, url):
                        pc = os.path.join(cache, hashlib.sha256(u.encode()).hexdigest()[:24] + ".html")
                        if os.path.exists(pc):
                            os.remove(pc)
                    scarica(base, cache, 1.0)
                    hc = scarica(url, cache, 1.0) or ""
            if not hc or "Normattiva - Errore" in hc:
                x["filtro"], x["finale"] = "testo_completo_non_trovato", False
            else:
                testo = htmlmod.unescape(re.sub(r"<[^>]+>", "\n", hc))
                if len(testo) < 500:
                    x["filtro"], x["finale"] = "testo_completo_non_trovato", False
                elif intestazione(testo, a_d):
                    x["filtro"], x["finale"] = "intestazione_nel_testo", False
                else:
                    x["filtro"], x["finale"] = "assente_anche_nel_testo", True
        else:
            c_d = desig(x["comma"].replace("-", " "))
            url = x["link"].split("~")[0].split("!")[0] + f"~art{x['articolo'].replace('-', '').replace(' ', '')}"
            hm = in_cache(url, cache) or ""
            voci = re.findall(r"showArticle\('(/atto/caricaArticolo\?[^']+)'[^>]*class=\"numero_articolo\">([^<]*)<", hm)
            gruppi, chiave = {}, None
            for path, lab in voci:
                path = htmlmod.unescape(path)
                q = dict(re.findall(r"art\.(\w+)=([^&]*)", path))
                k = (q.get("idGruppo"), q.get("idArticolo"), q.get("idSottoArticolo"))
                gruppi.setdefault(k, []).append(path)
                if chiave is None and desig(lab.strip()) == a_d:
                    chiave = k
            versioni = [in_cache("https://www.normattiva.it" + p, cache) for p in gruppi.get(chiave, [])]
            versioni = [v for v in versioni if v and articolo_mostrato(v) == a_d]
            liste = [marcati(v) for v in versioni]
            if not versioni:
                x["filtro"], x["finale"] = "versioni_non_in_cache", False
            elif any(len(m) < 2 or min(m) // 100 != 1 for m in liste):
                x["filtro"], x["finale"] = "marcatura_incompleta", False
            else:
                tutti = sorted(set().union(*map(set, liste)))
                x["commi_marcati"] = tutti
                letti = set().union(*map(commi, versioni))
                n, suf = c_d // 100, LAT[c_d % 100]
                # prudenza: l'etichetta ("2-quater", "2 quater") scritta in una versione dell'articolo basta a escludere
                etichetta = re.compile(rf"\b{n}\s*-?\s*{suf}\b" if suf else r"(?!)", re.I)
                scritta = any(etichetta.search(htmlmod.unescape(re.sub(r"<[^>]+>", " ", v))) for v in versioni)
                if c_d in tutti or c_d in letti:
                    x["filtro"], x["finale"] = "presente_nei_marcati", False
                elif scritta:
                    x["filtro"], x["finale"] = "etichetta_nel_testo", False
                elif c_d < max(tutti):
                    x["filtro"], x["finale"] = "assente_dentro_la_numerazione", True
                else:
                    x["filtro"], x["finale"] = "oltre_ultimo_marcato", False
        out.write(json.dumps(x, ensure_ascii=False) + "\n")
        out.flush()
    print("fatto", len(casi), flush=True)


if __name__ == "__main__":
    main()
