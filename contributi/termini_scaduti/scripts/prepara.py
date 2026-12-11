"""Prepara i prompt per la lettura dei 17 termini «scaduti alla pubblicazione» con quattro modelli (issue #3).

Ogni lettore riceve tutti i casi in un ordine casuale suo (seme fisso, scritto qui sotto), con le istruzioni
di istruzioni_lettore.md così come sono. Per ogni caso: l'intestazione della pagina Normattiva dell'atto, il
testo vigente dell'articolo con le note redazionali, la frase segnalata e la data del termine.

Le pagine vengono dalla cache di verifica_probabili/scripts/scarica.py: nessuna richiesta nuova a Normattiva.

Uso: python3 prepara.py <radice repository> <cartella di lavoro> [cartella cache]
Scrive <lavoro>/<lettore>_<k>.prompt.txt (k = 1..BLOCCHI; i numeri n continuano da un blocco all'altro) e
<lavoro>/ordine.json; stampa i casi con la data della Gazzetta.
"""
import csv
import hashlib
import html
import json
import os
import random
import re
import sys

LETTORI = {"astra": 111, "glm54": 222, "grok47": 333, "neon": 444}
# Due messaggi per lettore, uguali per tutti: agy (Gemini Neon) riceve il prompt come argomento, con un
# limite di 122.880 byte; i 17 casi insieme sono circa 150 KB.
BLOCCHI = 2
LIMITE = 115_000
CATEGORIA = "termine_scaduto_alla_pubblicazione"


def pagina(cache, url):
    percorso = os.path.join(cache, hashlib.sha1(url.encode()).hexdigest() + ".html")
    with open(percorso, encoding="utf-8", errors="replace") as f:
        return f.read()


def testo_html(s):
    s = re.sub(r"<br\s*/?>", "\n", s)
    s = html.unescape(re.sub(r"<[^>]+>", " ", s))
    s = re.sub(r"[ \t]+", " ", s)
    return re.sub(r"\n\s*\n+", "\n", s).strip()


def intestazione(p):
    """Titolo dell'atto e note della pagina (Gazzetta, entrata in vigore, conversione) in una riga."""
    m = re.search(r"<h2[^>]*>(.*?)</h2>", p, re.S)
    testa = re.sub(r"\s+", " ", testo_html(m.group(1))) if m else ""
    gu = re.search(r"\(\s*GU\s*n\.\s*\d+[^)<]*\)", p)
    return testa, (re.sub(r"\s+", " ", gu.group(0)) if gu else "")


def data_gu(riga_gu):
    m = re.search(r"del\s*(\d{2})-(\d{2})-(\d{4})", riga_gu)
    return f"{m.group(3)}-{m.group(2)}-{m.group(1)}" if m else ""


def articolo(p):
    m = re.search(r'<div class="bodyTesto">(.*?)</div>\s*<div class="d-flex', p, re.S)
    return testo_html(m.group(1)) if m else ""


def casi(radice, cache):
    with open(os.path.join(radice, "contributi/verifica_probabili/verifica.csv"), encoding="utf-8") as f:
        verifica = [r for r in csv.DictReader(f) if r["categoria"] == CATEGORIA]
    with open(os.path.join(radice, "risultati/errori.csv"), encoding="utf-8") as f:
        errori = {r["id"]: r for r in csv.DictReader(f)}
    out = []
    for v in verifica:
        e = errori[v["id"]]
        p = pagina(cache, v["link_controllato"])
        testa, gu = intestazione(p)
        testo = articolo(p)
        if not testa or not data_gu(gu) or not testo:
            sys.exit(f"{v['id']}: pagina senza intestazione, data della Gazzetta o testo ({v['link_controllato']})")
        out.append({"id": v["id"], "link": v["link_controllato"], "atto": testa, "gu": gu,
                    "data_gu": data_gu(gu), "dove": e["dove"], "frase": e["citazione"],
                    "termine_segnalato": e["data_rottura"], "testo": testo})
    return out


def blocco(n, c):
    return "\n".join([
        f"### n={n}",
        f"Atto (intestazione della pagina): {c['atto']} {c['gu']}",
        f"Posizione indicata dal programma: {c['dove'] or 'atto intero'}",
        f"Frase segnalata: {c['frase']}",
        f"Data del termine trovata dal programma: {c['termine_segnalato']}",
        "Testo vigente dell'articolo, con le note di Normattiva:",
        c["testo"],
    ])


def main():
    radice, lavoro = sys.argv[1], sys.argv[2]
    cache = sys.argv[3] if len(sys.argv) > 3 else os.path.expanduser("~/.cache/dvns-law/normattiva")
    with open(os.path.join(radice, "contributi/termini_scaduti/istruzioni_lettore.md"), encoding="utf-8") as f:
        istruzioni = f.read()
    tutti = casi(radice, cache)
    os.makedirs(lavoro, exist_ok=True)
    ordine = {}
    for lettore, seme in LETTORI.items():
        lista = sorted(tutti, key=lambda c: c["id"])
        random.Random(seme).shuffle(lista)
        ordine[lettore] = {str(n): c["id"] for n, c in enumerate(lista, 1)}
        numerati = list(enumerate(lista, 1))
        taglio = (len(numerati) + BLOCCHI - 1) // BLOCCHI
        for k in range(BLOCCHI):
            parte = numerati[k * taglio:(k + 1) * taglio]
            corpo = "\n\n".join(blocco(n, c) for n, c in parte)
            testo = istruzioni + "\n\n## I casi di questo messaggio\n\n" + corpo + "\n"
            if len(testo.encode()) > LIMITE:
                sys.exit(f"{lettore} blocco {k + 1}: {len(testo.encode())} byte, oltre {LIMITE}")
            with open(os.path.join(lavoro, f"{lettore}_{k + 1}.prompt.txt"), "w", encoding="utf-8") as f:
                f.write(testo)
    with open(os.path.join(lavoro, "ordine.json"), "w", encoding="utf-8") as f:
        json.dump({"ordine": ordine, "casi": {c["id"]: {k: c[k] for k in ("link", "atto", "gu", "data_gu",
                   "dove", "frase", "termine_segnalato")} for c in tutti}}, f, ensure_ascii=False, indent=1)
    for c in sorted(tutti, key=lambda c: c["id"]):
        print(c["id"], c["termine_segnalato"], "GU", c["data_gu"], c["atto"][:90])


if __name__ == "__main__":
    main()
