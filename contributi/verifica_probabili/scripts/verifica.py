"""Confronta ogni errore «probabile» con la pagina Normattiva del testo vigente (issue #3).

Per ogni errore di risultati/errori.json con grado = probabile legge dalla cache (scarica.py) la pagina
di link_citante, estrae il testo dell'articolo (div.bodyTesto) e la data «Testo in vigore dal», e
controlla se la frase citata e il rinvio sono ancora nel testo.

Esiti:
- confermato: il rinvio (o le parole ripetute, o il termine) e almeno l'80% della frase citata, di seguito,
  sono nel testo vigente;
- non_confermato: la pagina dice che l'articolo citante e' abrogato, oppure ne' il rinvio ne' la frase
  sono nel testo dell'articolo;
- non_conclusivo: pagina mancante o illeggibile, link all'atto intero senza la frase nella pagina, o
  confronto parziale. Questi casi si leggono a mano (verifica = lettura_manuale).

Uso: python3 verifica.py <radice repository> <uscita.csv> [cartella cache]
"""
import csv
import hashlib
import html
import json
import os
import re
import sys
import unicodedata
from difflib import SequenceMatcher


def norm(s):
    s = html.unescape(s or "")
    s = unicodedata.normalize("NFKD", s)
    s = "".join(c for c in s if not unicodedata.combining(c)).lower()
    s = re.sub(r"[^a-z0-9]+", " ", s)
    return re.sub(r"\s+", " ", s).strip()


def posizione(rinvio, testo):
    """Posizione del rinvio nel testo normalizzato, solo a parole intere (-1 se manca).

    Senza i confini di parola «di di» si trova dentro «impianto di distribuzione»."""
    a, b = " " + norm(rinvio) + " ", " " + norm(testo) + " "
    return b.find(a)  # stesso indice in norm(testo): i due spazi iniziali si compensano


def estrai(pagina):
    m = re.search(r'<div class="bodyTesto">(.*?)</div>\s*<div class="d-flex', pagina, re.S)
    corpo = m.group(1) if m else ""
    testo = re.sub(r"<br\s*/?>", "\n", corpo)
    testo = html.unescape(re.sub(r"<[^>]+>", " ", testo))
    testo = re.sub(r"[ \t]+", " ", testo).strip()
    v = re.search(r'id="artInizio"[^>]*>\s*(?:&nbsp;)?\s*([0-9]{1,2}-[0-9]{1,2}-[0-9]{4})', pagina)
    return testo, (v.group(1) if v else "")


def copertura(frase, testo):
    """Quota della frase (normalizzata) coperta dal blocco comune piu' lungo nel testo."""
    a, b = norm(frase), norm(testo)
    if not a:
        return 0.0
    if a in b:
        return 1.0
    m = SequenceMatcher(None, a, b, autojunk=False).find_longest_match(0, len(a), 0, len(b))
    return m.size / len(a)


def senza_note(testo):
    """Il testo dell'articolo senza le note redazionali in fondo alla pagina («Note all'art. …»)."""
    fine = re.search(r"(?im)^\s*Note? all'art", testo)
    return testo[:fine.start()] if fine else testo


def main():
    radice, uscita = sys.argv[1], sys.argv[2]
    cache = sys.argv[3] if len(sys.argv) > 3 else os.path.expanduser("~/.cache/dvns-law/normattiva")
    errori = json.load(open(os.path.join(radice, "risultati/errori.json"), encoding="utf-8"))
    data_controllo = {}
    p_ind = os.path.join(cache, "indice.tsv")
    if os.path.exists(p_ind):
        for riga in open(p_ind, encoding="utf-8"):
            parti = riga.rstrip("\n").split("\t")
            if len(parti) >= 4:
                data_controllo[parti[0]] = (parti[2], parti[3])
    righe = []
    for e in errori:
        if e["grado"] != "probabile":
            continue
        url = e["link_citante"]
        f = os.path.join(cache, hashlib.sha1(url.encode()).hexdigest() + ".html")
        r = {"id": e["id"], "categoria": e["categoria"], "testo_citante": e.get("testo_citante") or "",
             "link_citante": url, "dove": e.get("dove") or "", "rinvio": e["rinvio"],
             "http": data_controllo.get(url, ("", ""))[0], "data_controllo": data_controllo.get(url, ("", ""))[1],
             "in_vigore_dal": "", "rinvio_presente": "", "copertura_frase": "", "esito": "", "ragione": "",
             "verifica": "online", "estratto": ""}
        if not os.path.exists(f) or os.path.getsize(f) == 0:
            r.update(esito="non_conclusivo", ragione="pagina non scaricata", verifica="lettura_manuale")
            righe.append(r)
            continue
        testo, dal = estrai(open(f, encoding="utf-8", errors="replace").read())
        testo = senza_note(testo)
        r["in_vigore_dal"] = dal
        from verifica_bersagli import articolo_giusto  # import qui: verifica_bersagli importa questo modulo
        if testo and "~art" in url and not articolo_giusto(testo, url):
            r.update(esito="non_conclusivo", ragione="la pagina mostra un altro articolo", verifica="lettura_manuale")
            righe.append(r)
            continue
        if not testo:
            r.update(esito="non_conclusivo", ragione="testo dell'articolo non trovato nella pagina", verifica="lettura_manuale")
            righe.append(r)
            continue
        cop = copertura(e["citazione"], testo)
        i = posizione(e["rinvio"], testo)
        pres = i >= 0
        r["rinvio_presente"] = "si" if pres else "no"
        r["copertura_frase"] = f"{cop:.2f}"
        r["estratto"] = norm(testo)[max(0, i - 120): i + len(norm(e["rinvio"])) + 120] if i >= 0 else norm(testo)[:240]
        atto_intero = "~art" not in url
        # La nota di un articolo abrogato sta subito dopo l'intestazione: non si cerca nel resto del testo,
        # dove un articolo di modifica può riportare note di altri articoli.
        if re.search(r"\(\(\s*(?:articolo|art\.)\s+(?:abrogato|soppresso)", testo[:300], re.I):
            r.update(esito="non_confermato", ragione="la pagina dà l'articolo citante come abrogato")
        elif pres and cop >= 0.8:
            r.update(esito="confermato", ragione="rinvio e frase nel testo vigente")
        elif atto_intero:
            r.update(esito="non_conclusivo", ragione="link all'atto intero: la frase non è nella pagina mostrata", verifica="lettura_manuale")
        elif not pres and cop < 0.3:
            r.update(esito="non_confermato", ragione="né il rinvio né la frase sono nel testo vigente dell'articolo")
        else:
            r.update(esito="non_conclusivo", ragione="confronto parziale", verifica="lettura_manuale")
        righe.append(r)
    campi = list(righe[0].keys())
    with open(uscita, "w", newline="", encoding="utf-8") as fh:
        w = csv.DictWriter(fh, fieldnames=campi)
        w.writeheader()
        w.writerows(righe)
    from collections import Counter
    print(Counter((r["categoria"], r["esito"]) for r in righe))


if __name__ == "__main__":
    main()
