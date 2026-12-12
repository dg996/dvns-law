"""Citazioni di leggi, decreti legislativi e decreti-legge che non esistono: qual è l'atto vero? (v2)

Uso: python3 -I verifica_atti_2.py <commi.jsonl.gz> <cartella uscita> <cache>

Parte dagli atti con esito numero_inesistente di atti/verifica_*.jsonl (verifica_atti.py), solo legge,
decreto legislativo e decreto-legge, che Normattiva raccoglie tutti. Tiene un rinvio solo se il testo del
comma scrive proprio "<giorno> <mese> <anno>, n. <numero>" con il tipo dell'atto: le date che il parser
prende dal contesto ("alla data del 15 ottobre 2021") restano fuori. Poi cerca l'atto vero:
- anno sbagliato: stesso numero in un anno che differisce di una cifra (o di 1), con lo stesso tipo e lo
  stesso giorno e mese;
- numero sbagliato: stesso anno, numero che differisce di una cifra (o di una cifra in più o in meno), con
  lo stesso tipo, giorno e mese.
Il caso vale solo se esattamente un atto corrisponde e tutte le varianti sono state lette. Scrive atti/vero.jsonl con esito anno_sbagliato,
numero_sbagliato, nessun_candidato o ambiguo.
"""
import glob
import gzip
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_atti import BASE, MESI, TIPI, data_titolo, leggi, titolo  # noqa: E402

TIPO_TESTO = {"legge": r"legge", "decretoLegislativo": r"decreto legislativo",
              "decretoLegge": r"decreto[- ]legge"}
TIPO_TITOLO = {"legge": "LEGGE ", "decretoLegislativo": "DECRETO LEGISLATIVO ", "decretoLegge": "DECRETO-LEGGE "}


def varianti(s, lo, hi):
    out = set()
    for i in range(len(s)):
        for c in "0123456789":
            v = s[:i] + c + s[i + 1:]
            if v != s and v[0] != "0" and lo <= int(v) <= hi:
                out.add(v)
    for d in (-1, 1):
        if lo <= int(s) + d <= hi:
            out.add(str(int(s) + d))
    return sorted(out, key=int)


def varianti_numero(s):
    out = set(varianti(s, 1, 99999))
    for i in range(len(s)):  # una cifra in più o in meno
        if len(s) > 1:
            v = s[:i] + s[i + 1:]
            if v[0] != "0":
                out.add(v)
        for c in "0123456789":
            v = s[:i] + c + s[i:]
            if v[0] != "0":
                out.add(v)
    return sorted(out, key=int)


def main():
    commi_gz, usc, cache = sys.argv[1:4]
    cand = {}
    for f in glob.glob(os.path.join(usc, "atti", "verifica_*.jsonl")):
        for x in map(json.loads, open(f, encoding="utf-8")):
            if x["esito"] == "numero_inesistente" and x["tipo_akn"] in TIPO_TESTO:
                cand[(x["tipo_akn"], x["data"], x["numero"])] = x
    citazioni = []
    for riga in gzip.open(commi_gz, "rt", encoding="utf-8"):
        r = json.loads(riga)
        for i, x in enumerate(r.get("rinvii") or []):
            m = re.match(r"/akn/it/act/([^/]+)/stato/([^/]+)/([^/!]+)", x.get("href_akn") or "")
            if not m or tuple(m.groups()) not in cand or x.get("esito") != "atto_non_in_corpus":
                continue
            tipo, data, num = m.groups()
            a, me, g = data.split("-")
            scritto = rf"{TIPO_TESTO[tipo]}\s+(?:n\.\s*{num}\s+del\s+)?{int(g)}[°o]?\s+{MESI[int(me) - 1]}\s+{a}(?:,\s*n\.\s*{num}\b)?"
            mt = re.search(scritto, (r.get("testo") or "").lower())
            if mt and f"n. {num}" in re.sub(r"n\.\s*", "n. ", mt.group(0)):
                citazioni.append({"id": r["id"], "i": i, "tipo_akn": tipo, "data": data, "numero": num,
                                  "testo": x.get("testo"), "citazione": mt.group(0)})
    print("citazioni scritte per esteso", len(citazioni), flush=True)
    out = open(os.path.join(usc, "atti", "vero.jsonl"), "w", encoding="utf-8")
    for c in citazioni:
        tipo, data, num = c["tipo_akn"], c["data"], c["numero"]
        a = data[:4]
        trovati, mancate = [], 0
        prove = [(y, num) for y in varianti(a, 1861, 2026)] + [(a, n) for n in varianti_numero(num)]
        for y, n in prove:
            h = leggi(f"{BASE}{TIPI[tipo]}:{y};{n}", cache)
            if h is None:
                mancate += 1
                continue
            t = titolo(h)
            d, nl = data_titolo(t)
            if t and t.upper().startswith(TIPO_TITOLO[tipo]) and d and d[5:] == data[5:] and nl == n:
                trovati.append({"anno": y, "numero": n, "titolo": t, "data_ufficiale": d,
                                "link": f"{BASE}{TIPI[tipo]}:{d};{n}"})
        c["varianti_non_lette"] = mancate
        if mancate:
            c["esito"] = "ambiguo"  # una variante non letta potrebbe essere un secondo candidato
            c["trovati"] = trovati
        elif len(trovati) == 1:
            v = trovati[0]
            c["esito"] = "anno_sbagliato" if v["numero"] == num else "numero_sbagliato"
            if c["esito"] == "numero_sbagliato" and v["data_ufficiale"] != data:
                c["esito"] = "ambiguo"
            c["vero"] = v
        else:
            c["esito"] = "ambiguo" if trovati else "nessun_candidato"
            c["trovati"] = trovati
        out.write(json.dumps(c, ensure_ascii=False) + "\n")
        out.flush()
        print(c["id"], c["citazione"], c["esito"], (c.get("vero") or {}).get("titolo", "")[:60], flush=True)


if __name__ == "__main__":
    main()
