"""Controlla sulla pagina Normattiva della norma citata che sia davvero abrogata (issue #3).

verifica.py controlla solo il testo che cita: che la frase e il rinvio ci siano ancora. Non dice niente
sulla norma citata. Questo script legge dalla cache (scarica.py) la pagina dell'articolo citato, nel testo
vigente all'8 dicembre 2026, per ogni errore probabile della categoria rinvio_a_norma_abrogata.

Esiti per ogni errore:
- abrogato: la pagina mostra una nota di abrogazione o soppressione dell'articolo; se la nota_ufficiale
  e' di un comma («COMMA ABROGATO»), la nota deve stare nel comma citato dal rinvio (colonna comma_citato);
- in_parte_vigente: la nota_ufficiale abroga un comma, ma il rinvio cita tutto l'articolo;
- vigente: la pagina mostra il testo dell'articolo senza una nota di abrogazione;
- non_conclusivo: pagina assente, vuota o illeggibile, pagina di un altro articolo (Normattiva mostra l'art. 1
  quando l'articolo chiesto non esiste), o comma citato non trovato.
Per i rinvii a una disposizione inesistente (rinvio_a_disposizione_inesistente): esiste / inesistente /
non_conclusivo, secondo che il comma citato sia o no tra i commi della pagina dell'articolo citato.
La colonna nota_coincide dice se la nota sulla pagina contiene l'atto della nota_ufficiale del dataset.

Uso: python3 verifica_bersagli.py <radice repository> <uscita.csv> [cartella cache]
"""
import csv
import hashlib
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica import estrai, norm, senza_note  # noqa: E402
from verifica_comma import commi_tutti  # noqa: E402

DATA = "2026-12-08"
SUFFISSI = r"(?:bis|ter|quater|quinquies|sexies|septies|octies|novies|decies)"
NOTA = re.compile(r"\(\(\s*(ARTICOLO|ART\.|COMMA)\s+(?:ABROGATO|SOPPRESSO)[^)]*\)\)", re.I)


def url_bersaglio(errore):
    m = re.search(rf"\b(?:articol[oi]|artt?\.)\s*(\d+)(?:[- ]?({SUFFISSI}))?\b", errore["rinvio"], re.I)
    b = errore.get("bersaglio") or {}
    if not m or not b.get("url"):
        return None
    return f"{b['url']}~art{m.group(1)}{(m.group(2) or '').lower()}!vig={DATA}"


ORDINALI = {"primo": "1", "secondo": "2", "terzo": "3", "quarto": "4", "quinto": "5", "sesto": "6",
            "settimo": "7", "ottavo": "8", "nono": "9", "decimo": "10"}


def articolo_giusto(testo, url):
    """Vero se la pagina mostra l'articolo chiesto nell'URL.

    Per un articolo che non esiste Normattiva risponde 200 e mostra l'art. 1, quindi una pagina chiesta per
    l'art. 1 passa sempre (la sua pagina può aprirsi con il preambolo dell'atto)."""
    articolo = re.search(r"~art(\w+)!", url).group(1).lower()
    if articolo == "1":
        return True
    parole = norm(testo).split()[:3]
    if len(parole) < 2 or parole[0] not in ("art", "articolo"):
        return False
    numero = parole[1] + (parole[2] if len(parole) > 2 and re.fullmatch(SUFFISSI, parole[2]) else "")
    return numero == articolo


def comma_citato(rinvio):
    """Numero del comma nel rinvio («comma 4», «comma 1-bis», «quarto comma»), o None."""
    m = re.search(rf"\bcomma\s+(\d+)(?:\s*-?\s*({SUFFISSI}))?\b", rinvio, re.I)
    if m:
        return m.group(1) + (m.group(2) or "").lower()
    m = re.search(r"\b(" + "|".join(ORDINALI) + r")\s+comma\b", rinvio, re.I)
    return ORDINALI[m.group(1).lower()] if m else None


def atto_della_nota(nota):
    """La parte della nota dopo «DAL/DALLA», normalizzata: identifica l'atto che abroga."""
    m = re.search(r"\bDALL?[AO']?\.?\s+(.*)", nota or "", re.I)
    return norm(m.group(1)) if m else ""


CATEGORIA_INESISTENTE = "rinvio_a_disposizione_inesistente"


def controlla_inesistente(e, url, cache):
    """Per un rinvio a una disposizione inesistente: la pagina dell'articolo citato ha il comma citato?"""
    riga = {"id": e["id"], "categoria": e["categoria"], "rinvio": e["rinvio"], "nota_ufficiale": "",
            "link_bersaglio": url or "", "livello": "", "comma_citato": comma_citato(e["rinvio"]) or "",
            "esito_bersaglio": "non_conclusivo", "nota_pagina": "", "nota_coincide": "", "ragione": ""}
    file = os.path.join(cache, hashlib.sha1(url.encode()).hexdigest() + ".html") if url else ""
    if not file or not os.path.exists(file):
        riga["ragione"] = "pagina non in cache"
        return riga
    testo, _ = estrai(open(file, encoding="utf-8", errors="replace").read())
    testo = senza_note(testo)
    if not testo:
        riga["ragione"] = "pagina senza testo dell'articolo"
        return riga
    if not articolo_giusto(testo, url):
        riga["ragione"] = f"la pagina mostra un altro articolo ({norm(testo)[:20]!r})"
        return riga
    numeri = sorted(commi_tutti(testo))
    if riga["comma_citato"] and not numeri:
        riga["ragione"] = "la pagina non ha commi numerati"
        return riga
    if riga["comma_citato"]:
        presente = riga["comma_citato"] in numeri
        riga["esito_bersaglio"] = "esiste" if presente else "inesistente"
        riga["ragione"] = f"commi sulla pagina: {', '.join(numeri)}"
    else:
        riga["esito_bersaglio"] = "esiste"
        riga["ragione"] = "l'articolo citato è sulla pagina"
    return riga


def main():
    radice, uscita = sys.argv[1], sys.argv[2]
    cache = sys.argv[3] if len(sys.argv) > 3 else os.path.expanduser("~/.cache/dvns-law/normattiva")
    errori = json.load(open(os.path.join(radice, "risultati/errori.json"), encoding="utf-8"))
    errori = errori if isinstance(errori, list) else errori["errori"]
    righe = []
    for e in errori:
        if e.get("grado") != "probabile" or e["categoria"] not in ("rinvio_a_norma_abrogata", CATEGORIA_INESISTENTE):
            continue
        url = url_bersaglio(e)
        if e["categoria"] == CATEGORIA_INESISTENTE:
            righe.append(controlla_inesistente(e, url, cache))
            continue
        riga = {"id": e["id"], "categoria": e["categoria"], "rinvio": e["rinvio"], "nota_ufficiale": e.get("nota_ufficiale", ""),
                "link_bersaglio": url or "", "livello": "", "comma_citato": "", "esito_bersaglio": "non_conclusivo", "nota_pagina": "",
                "nota_coincide": "", "ragione": ""}
        file = os.path.join(cache, hashlib.sha1(url.encode()).hexdigest() + ".html") if url else ""
        if not url:
            riga["ragione"] = "articolo citato non riconosciuto nel rinvio"
        elif not os.path.exists(file):
            riga["ragione"] = "pagina non in cache"
        else:
            testo, _ = estrai(open(file, encoding="utf-8", errors="replace").read())
            testo = senza_note(testo)
            if not articolo_giusto(testo, url):
                riga["ragione"] = f"la pagina mostra un altro articolo ({norm(testo)[:20]!r})"
                righe.append(riga)
                continue
            atto = atto_della_nota(e.get("nota_ufficiale", ""))
            di_comma = (e.get("nota_ufficiale") or "").lstrip("( ").upper().startswith("COMMA")
            riga["livello"] = "comma" if di_comma else "articolo"
            numero = comma_citato(e["rinvio"]) if di_comma else None
            if di_comma and numero is None:
                riga["esito_bersaglio"] = "in_parte_vigente"
                riga["ragione"] = ("il rinvio cita tutto l'articolo, ma la nota abroga un solo comma: "
                                   "il resto dell'articolo può essere in vigore")
                righe.append(riga)
                continue
            if di_comma:
                riga["comma_citato"] = numero
                blocchi = commi_tutti(testo).get(numero)
                if not blocchi:
                    riga["ragione"] = f"comma {numero} non trovato sulla pagina della norma citata"
                    righe.append(riga)
                    continue
                # Normattiva mette le note solo sui commi dell'articolo, non sul testo che un articolo di
                # modifica riporta: basta una nota su uno dei commi con quel numero.
                note = [m.group(0) for b in blocchi for m in NOTA.finditer(b[:200])
                        if m.group(1).upper().startswith("COMMA")]
                if not note:
                    riga["esito_bersaglio"] = "vigente"
                    riga["ragione"] = f"il comma {numero} della norma citata non ha una nota di abrogazione"
                    righe.append(riga)
                    continue
            else:
                # La nota di un articolo abrogato sta subito dopo l'intestazione: non si cerca nel resto del
                # testo, dove un articolo di modifica può riportare note di altri articoli.
                m = re.search(rf"~art(\d+)({SUFFISSI})?!", url)
                art, suff = m.group(1), m.group(2)
                coda = rf"\s*-?\s*{suff}\b" if suff else rf"\b(?!\s*-?\s*{SUFFISSI}\b)"
                testa = re.search(rf"(?im)^\s*art(?:icolo)?\.?\s*{art}{coda}", testo)
                inizio = testa.start() if testa else 0
                note = [m.group(0) for m in NOTA.finditer(testo[inizio:inizio + 400])
                        if not m.group(1).upper().startswith("COMMA")]
            if note:
                coincide = [n for n in note if atto and atto in norm(n)]
                n = (coincide or note)[0]
                riga["esito_bersaglio"] = "abrogato"
                riga["nota_pagina"] = " ".join(n.split())
                riga["nota_coincide"] = "si" if coincide else "no"
                riga["ragione"] = "nota di abrogazione sulla pagina dell'articolo citato"
            elif len(norm(testo)) > 40:
                riga["esito_bersaglio"] = "vigente"
                riga["ragione"] = "testo dell'articolo senza nota di abrogazione"
            else:
                riga["ragione"] = "pagina senza testo dell'articolo"
        righe.append(riga)
    with open(uscita, "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(righe[0]))
        w.writeheader()
        w.writerows(righe)
    conta = {}
    for r in righe:
        conta[r["esito_bersaglio"]] = conta.get(r["esito_bersaglio"], 0) + 1
    print(len(righe), conta)


if __name__ == "__main__":
    main()
