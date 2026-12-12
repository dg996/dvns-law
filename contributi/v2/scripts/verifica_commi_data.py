"""Rinvii a commi inesistenti rimasti dubbi: controllo sul testo dell'articolo alla data dell'atto che cita
(v2, lettura completa).

Uso: FETTA=k/n python3 -I verifica_commi_data.py <commi.jsonl.gz> <cartella uscita> <cache>

L'indice delle versioni di Normattiva può non elencare tutte le versioni di un articolo (per esempio
l'art. 87 del d.lgs 259/2003 nel 2015). Qui si legge l'articolo come era in vigore alla data di pubblicazione
dell'atto che cita (!vig=data) e come è in vigore oggi. Prende i rinvii a commi con esito dubbio in
inesistenti/verifica_*.jsonl (commi non numerati, pagina non raggiunta, comma oltre la pagina, versioni o
indice non raggiunti) e quelli che filtro_inesistenti.py ha lasciato fuori per marcatura incompleta o comma
oltre l'ultimo marcato.

Esiti, in inesistenti/data_<k>.jsonl:
- escluso: caso già escluso a mano o citazione non nella forma "articolo N, comma C del <tipo> ...";
- inserito_dallo_stesso_atto: l'atto che cita inserisce lui stesso il comma in quell'articolo;
- pagina_non_raggiunta / articolo_diverso: Normattiva non mostra l'articolo citato a una delle due date;
- comma_presente: numero o etichetta del comma nel testo a una delle due date;
- numerazione_insufficiente: a una delle due date i commi letti non sono 1, 2, ..., N senza buchi o non
  superano il comma citato;
- comma_assente: a entrambe le date l'articolo ha commi numerati oltre quello citato e quello citato non c'è.
Solo comma_assente entra tra gli errori, con i commi letti alle due date per il teorema.
"""
import gzip
import html as htmlmod
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from filtro_inesistenti import ESCLUSI, forma_valida  # noqa: E402
from verifica_inesistenti import LAT, articolo_mostrato, commi, desig  # noqa: E402
from verifica_normattiva import scarica  # noqa: E402

DUBBI = {"commi_non_numerati", "pagina_non_raggiunta", "comma_oltre_pagina", "versioni_non_raggiunte",
         "articolo_non_in_indice"}


def etichetta(c_d):
    n, s = c_d // 100, c_d % 100
    return re.compile(rf"\b{n}\s*-?\s*{LAT[s]}\b", re.I) if s else None


def corpo(h):
    i = (h or "").find("bodyTesto")
    return re.sub(r"\s+", " ", htmlmod.unescape(re.sub(r"<[^>]+>", " ", h[i:] if i >= 0 else "")))


def main():
    commi_gz, usc, cache = sys.argv[1:4]
    k, n = map(int, os.environ.get("FETTA", "0/1").split("/"))
    cart = os.path.join(usc, "inesistenti")
    fuori = {(x["id"], x["i"]) for x in map(json.loads, open(os.path.join(cart, "filtrati.jsonl"), encoding="utf-8"))
             if x["filtro"] in ("marcatura_incompleta", "oltre_ultimo_marcato")}
    casi = []
    for f in sorted(os.listdir(cart)):
        if f.startswith("verifica_"):
            for x in map(json.loads, open(os.path.join(cart, f), encoding="utf-8")):
                if x["regola"] == "comma" and (x["esito"] in DUBBI or (x["id"], x["i"]) in fuori):
                    casi.append(x)
    casi.sort(key=lambda x: (x["id"], x["i"]))
    casi = casi[k::n]
    atti = {x["id"].split("#")[0] for x in casi}
    data_atto, testi = {}, {}
    for riga in gzip.open(commi_gz, "rt", encoding="utf-8"):
        r = json.loads(riga)
        a = r["id"].split("#")[0]
        if a in atti:
            data_atto[a] = r["atto"].get("data_gu") or r["atto"].get("data")
            testi.setdefault(a, []).append(r.get("testo") or "")
    out_p = os.path.join(cart, f"data_{k}.jsonl")
    fatti = {(x["id"], x["i"]) for x in map(json.loads, open(out_p, encoding="utf-8"))} if os.path.exists(out_p) else set()
    out = open(out_p, "a", encoding="utf-8")
    os.makedirs(cache, exist_ok=True)
    for x in casi:
        if (x["id"], x["i"]) in fatti:
            continue
        a_d = desig(x["articolo"].replace("-", " "))
        c_d = desig(x["comma"].replace("-", " "))
        rec = {k2: x.get(k2) for k2 in ("id", "i", "regola", "testo", "codice", "atto", "articolo", "comma", "link")}
        rec["esito_prima"] = x["esito"]
        atto = x["id"].split("#")[0]
        if x["id"] in ESCLUSI or not forma_valida(x["testo"] or "", x) or a_d is None or c_d is None:
            rec["esito"] = "escluso"
        else:
            lab = x["comma"].replace(" ", "-")
            ins = re.compile(rf"articolo\s+{re.escape(x['articolo'].replace(' ', '-'))}\b.*[\"«]\s*{re.escape(lab)}\.\s", re.I | re.S)
            if any(ins.search(t) for t in testi.get(atto, [])):
                rec["esito"] = "inserito_dallo_stesso_atto"
            else:
                base = x["link"].split("!vig=")[0]
                letti, esito = {}, None
                for quando, data in (("atto", data_atto.get(atto)), ("oggi", "2026-12-08")):
                    h = scarica(f"{base}!vig={data}", cache, 0.8) if data else None
                    if not h or "bodyTesto" not in h:
                        esito = "pagina_non_raggiunta"
                        break
                    if articolo_mostrato(h) != a_d:
                        esito = "articolo_diverso"
                        break
                    cs = commi(h)
                    et = etichetta(c_d)
                    if c_d in cs or (et and et.search(corpo(h))):
                        esito = "comma_presente"
                        break
                    # la lettura vale solo se la numerazione è continua: 1, 2, ..., max (un comma "N." senza suffisso
                    # mancante in mezzo è quasi sempre un numero che la lettura non ha riconosciuto)
                    interi = {d // 100 for d in cs if d % 100 == 0}
                    attesi = set(range(1, max(cs) // 100 + 1)) if cs else {1}
                    if not cs or max(cs) <= c_d or not attesi <= interi:
                        esito = "numerazione_insufficiente"
                    letti[quando] = sorted(cs)
                rec["esito"] = esito or "comma_assente"
                rec["data_atto"] = data_atto.get(atto)
                rec["commi_alle_date"] = letti
                if rec["esito"] == "comma_assente":
                    rec["commi_versioni"] = sorted(set(letti["atto"]) | set(letti["oggi"]))
        out.write(json.dumps(rec, ensure_ascii=False) + "\n")
        out.flush()
        print(rec["id"], rec["esito"], flush=True)
    print("fatto", flush=True)


if __name__ == "__main__":
    main()
