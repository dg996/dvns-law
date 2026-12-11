"""Scansione senza modelli di tutti i commi per le tre regole che Lean può certificare (v2, lettura completa).

Uso: python3 -I scansione_lean.py <commi.jsonl.gz> <cartella uscita>

Per ogni comma del file dei commi, senza modelli:
- rinvio_abrogato: ogni rinvio che la banca dati dà come atto, articolo o comma abrogato;
- data_inesistente: una data citata ("31 giugno 1993") che non esiste nel calendario;
- data_diversa: un rinvio che la banca dati collega a un atto con numero N e data D, mentre il testo del
  comma cita lo stesso numero N con una data diversa da D ("legge 23 agosto 1998, n. 400" per la legge
  23 agosto 1988, n. 400); va poi controllato su Normattiva che un atto con la data citata non esista;
- parola_ripetuta: due parole uguali di seguito o una coppia ripetuta ("di di", "di cui di cui"), senza
  numeri o punteggiatura in mezzo ("comma 1, comma 2" non è una ripetizione), escluse lettere singole e
  numeri romani, che nelle liste sono legittimi.
Scrive <cartella uscita>/scansione.jsonl (una riga per candidato, con id, regola, citazione e fatti) e
stampa i conteggi per regola.
"""
import gzip
import json
import os
import re
import sys

MESI = ["gennaio", "febbraio", "marzo", "aprile", "maggio", "giugno", "luglio", "agosto", "settembre",
        "ottobre", "novembre", "dicembre"]
DATA = re.compile(r"\b(\d{1,2})[°o]?\s+(" + "|".join(MESI) + r")\s+(\d{4})", re.I)
DATA_NUM = re.compile(r"\b(\d{1,2})[°o]?\s+(" + "|".join(MESI) + r")\s+(\d{4}),?\s+n\.\s*(\d+)", re.I)
PAROLA = re.compile(r"[a-zà-ù']+|\d+|\S", re.I)
ROMANI = re.compile(r"^[ivxlcdm]+$")
ABROGATO = ("atto_abrogato", "art_abrogato", "comma_abrogato")


def bisestile(a):
    return (a % 4 == 0 and a % 100 != 0) or a % 400 == 0


def giorni(m, a):
    return 29 if m == 2 and bisestile(a) else [31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31][m - 1]


def parole(t):
    """Tutti i segni del testo in ordine: parole, numeri e punteggiatura (che separano le ripetizioni)."""
    return [w.lower() for w in PAROLA.findall(t or "")]


def buona(w):
    return len(w) > 1 and re.match(r"[a-zà-ù']+$", w) is not None and not ROMANI.match(w)


def ripetute(t):
    ws = parole(t)
    out = []
    for k in range(len(ws) - 1):
        if ws[k] == ws[k + 1] and buona(ws[k]):
            out.append(" ".join(ws[max(0, k - 3):k + 5]))
    for k in range(len(ws) - 3):
        if ws[k] == ws[k + 2] and ws[k + 1] == ws[k + 3] and buona(ws[k]) and buona(ws[k + 1]) and ws[k] != ws[k + 1]:
            out.append(" ".join(ws[max(0, k - 3):k + 7]))
    return out


def main():
    commi, cart = sys.argv[1:3]
    os.makedirs(cart, exist_ok=True)
    conta, n = {}, 0
    with open(os.path.join(cart, "scansione.jsonl"), "w", encoding="utf-8") as f:
        def scrivi(r, regola, citazione, fatti):
            conta[regola] = conta.get(regola, 0) + 1
            f.write(json.dumps({"id": r["id"], "versione": r["atto"]["versione"], "regola": regola,
                                "citazione": citazione, "fatti": fatti}, ensure_ascii=False) + "\n")
        for riga in gzip.open(commi, "rt", encoding="utf-8"):
            r = json.loads(riga)
            n += 1
            t = r.get("testo") or ""
            for x in r.get("rinvii") or []:
                if x.get("esito") in ABROGATO:
                    scrivi(r, "rinvio_abrogato", x.get("testo"), {"esito": x["esito"], "frammento": x.get("frammento"),
                                                                 "bersaglio": x.get("bersaglio"),
                                                                 "nota_ufficiale": x.get("nota_ufficiale")})
            for m in DATA.finditer(t):
                g, mese, a = int(m.group(1)), MESI.index(m.group(2).lower()) + 1, int(m.group(3))
                if g < 1 or g > giorni(mese, a):
                    scrivi(r, "data_inesistente", t[max(0, m.start() - 60):m.end() + 20], {"g": g, "m": mese, "a": a})
            visti = set()
            for x in r.get("rinvii") or []:
                b = x.get("bersaglio") or {}
                if not (b.get("numero") and b.get("data")):
                    continue
                for m in DATA_NUM.finditer(x.get("testo") or ""):
                    if m.group(4) != b["numero"]:
                        continue
                    citata = f"{int(m.group(3)):04d}-{MESI.index(m.group(2).lower()) + 1:02d}-{int(m.group(1)):02d}"
                    if citata != b["data"] and (citata, b["data"]) not in visti and m.group(0) in t:
                        visti.add((citata, b["data"]))
                        scrivi(r, "data_diversa", m.group(0), {"citata": citata, "ufficiale": b["data"],
                                                               "tipo": b.get("tipo"), "numero": b["numero"],
                                                               "link_bersaglio": b.get("link_normattiva")})
            for c in ripetute(t):
                scrivi(r, "parola_ripetuta", c, {})
    print("commi", n, conta)


if __name__ == "__main__":
    main()
