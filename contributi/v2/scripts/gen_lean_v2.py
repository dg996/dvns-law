"""Genera DvnsLean/RepertiV2/*.lean: un teorema verificato dal kernel per ogni errore v2 che una regola formale
può certificare (v2, stadio 4).

Uso: python3 -I gen_lean_v2.py <commi.jsonl.gz> <cartella giudizio> <radice repository dvns-law>

Legge <cartella giudizio>/esiti.jsonl (esiti_v2.py) e prende gli errori confermati. Per ognuno cerca una regola
dei moduli Storico e Testo che si applichi ai fatti ufficiali registrati nel file dei commi:
- rinvio a norma abrogata: per ogni rinvio che la banca dati dà come abrogato, la data dell'atto abrogante
  letta dalla nota ufficiale o, se manca, dalla pagina Normattiva della norma citata; il teorema dice che al 8 dicembre 2026 il rinvio punta a un atto, articolo o
  comma già abrogato (regola esitoAl della v1). La data dell'atto abrogante precede o coincide con quella in
  cui l'abrogazione ha effetto, quindi l'affermazione vale per il testo in vigore alla data del corpus;
- errore di data: se la data citata non esiste nel calendario, dataValida; se il rinvio collegato dalla banca
  dati porta a un atto con lo stesso numero e una data diversa, il teorema dice che le due date differiscono;
- parola ripetuta ("di di", "di cui di cui"): ripetute e coppieRipetute.
Gli altri errori (refusi di lingua, numerazione, contraddizioni, rinvi sbagliati) dipendono da un giudizio sul
senso del testo che una regola formale non contiene: non hanno teorema e sono contati a parte.
Scrive anche <cartella giudizio>/lean_v2.json con i conteggi.
"""
import gzip
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_normattiva import scarica  # noqa: E402
from verifica_rinvii import MESI, abrogante, testo  # noqa: E402

GIORNO = 20261208
LAT = ['', '', 'bis', 'ter', 'quater', 'quinquies', 'sexies', 'septies', 'octies', 'novies', 'decies']
FRAG = re.compile(r"^art_(\d+)([a-z]*)(?:-com(\d+)([a-z]*))?")
DATA = re.compile(r"\b(\d{1,2})[°o]?\s+(" + "|".join(m.lower() for m in MESI) + r")\s+(\d{4})", re.I)
NUM = re.compile(r"n\.\s*(\d+)")
HDR = ("import DvnsLean.Storico\nimport DvnsLean.Testo\nset_option maxRecDepth 100000\n"
       "namespace Dvns.RepertiV2\nopen Dvns Dvns.Testo\n\n")


def desig(n, suf):
    suf = (suf or "").lower()
    if suf and suf not in LAT:
        return None
    return int(n) * 100 + (LAT.index(suf) if suf else 0)


def nome(i):
    return "v2_" + re.sub(r"[^A-Za-z0-9]", "_", i)


def gg(d):
    return int(d.replace("-", ""))


def lstr(ws):
    return "[" + ", ".join(json.dumps(w, ensure_ascii=False) for w in ws) + "]"


def doc_sicuro(s):
    return s.replace("-/", "- /").replace("/-", "/ -")


def teorema_rinvii(r, cart=None):
    """Congiunzione di esitoAl per ogni rinvio abrogato con atto abrogante leggibile e posizione nota."""
    parti = []
    for x in r.get("rinvii") or []:
        if x.get("esito") not in ("atto_abrogato", "art_abrogato", "comma_abrogato"):
            continue
        ab = abrogante(x.get("nota_ufficiale"))
        if not ab and cart:
            b = x.get("bersaglio") or {}
            url = b.get("link_normattiva_articolo") if x["esito"] != "atto_abrogato" else None
            url = url or b.get("link_normattiva")
            h = scarica(url, cart, 1.5) if url else None
            ab = abrogante(testo(h)) if h else None
        if not ab:
            continue
        d = gg(ab["data"])
        if x["esito"] == "atto_abrogato":
            parti.append(f"esitoAl ⟨{d}, []⟩ ⟨0, 0, 0, {GIORNO}⟩ = .attoGiaAbrogato")
            continue
        m = FRAG.match(x.get("frammento") or "")
        if not m:
            continue
        a = desig(m.group(1), m.group(2))
        if a is None:
            continue
        if x["esito"] == "art_abrogato":
            parti.append(f"esitoAl ⟨0, [⟨{a}, {d}, []⟩]⟩ ⟨0, {a}, 0, {GIORNO}⟩ = .articoloGiaAbrogato")
        elif m.group(3):
            c = desig(m.group(3), m.group(4))
            if c is not None:
                parti.append(f"esitoAl ⟨0, [⟨{a}, 0, [({c}, {d})]⟩]⟩ ⟨0, {a}, {c}, {GIORNO}⟩ = .commaGiaAbrogato")
    return " ∧ ".join(f"({p})" for p in parti) if parti else None


def teorema_data(r, cit):
    m = DATA.search(cit or "")
    if not m:
        return None
    g, mese, a = int(m.group(1)), MESI.index(m.group(2).upper()) + 1, int(m.group(3))
    if not (1 <= g <= 31):
        return None
    giorni = [31, 29 if (a % 4 == 0 and a % 100 != 0) or a % 400 == 0 else 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31]
    if g > giorni[mese - 1]:
        return f"dataValida {g} {mese} {a} = false", "data inesistente"
    n = NUM.search(cit[m.end():m.end() + 20])
    if not n:
        return None
    citata = a * 10000 + mese * 100 + g
    for x in r.get("rinvii") or []:
        b = x.get("bersaglio") or {}
        if b.get("numero") == n.group(1) and b.get("data") and (cit in (x.get("testo") or "") or (x.get("testo") or "") in cit):
            uff = gg(b["data"])
            if uff != citata:
                return f"({citata} : Giorno) ≠ {uff}", f"data citata diversa da quella dell'atto n. {n.group(1)} ({b['data']})"
    return None


def teorema_ripetuta(cit):
    ws = [w.strip(".,;:()«»\"").lower() for w in (cit or "").split()]
    for k in range(len(ws) - 1):
        if ws[k] and ws[k] == ws[k + 1]:
            win = ws[max(0, k - 3):k + 5]
            return f"{min(3, k)} ∈ ripetute {lstr(win)}"
    for k in range(len(ws) - 3):
        if ws[k] and ws[k] == ws[k + 2] and ws[k + 1] == ws[k + 3]:
            win = ws[max(0, k - 3):k + 7]
            return f"{min(3, k)} ∈ coppieRipetute {lstr(win)}"
    return None


def main():
    commi, cart, repo = sys.argv[1:4]
    esiti = {x["id"]: x for x in map(json.loads, open(os.path.join(cart, "esiti.jsonl"), encoding="utf-8"))
             if x["stato"] in ("confermato", "confermato_originale")}
    righe = {}
    for riga in gzip.open(commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in esiti:
            righe[r["id"]] = r
    files, conta, senza = {}, {}, {}
    for i, e in sorted(esiti.items()):
        r, cat, cit = righe[i], e["categoria"], e.get("citazione") or ""
        doc = doc_sicuro(f"{i}: {cat}, \"{cit[:90]}\"")
        t, f = None, None
        if cat == "rinvio_abrogato":
            t, f = teorema_rinvii(r, os.path.join(cart, "normattiva")), "Rinvii"
        elif cat == "errore_data":
            x = teorema_data(r, cit)
            if x:
                t, f = x[0], "Date"
                doc = doc_sicuro(f"{i}: {x[1]}, \"{cit[:90]}\"")
        elif cat.startswith("refuso"):
            t, f = teorema_ripetuta(cit), "Testo"
        if t:
            files.setdefault(f, []).append(f"/-- {doc} -/\ntheorem {nome(i)} : {t} := by decide +kernel\n")
            conta[f] = conta.get(f, 0) + 1
        else:
            senza[cat] = senza.get(cat, 0) + 1
    out = os.path.join(repo, "DvnsLean", "RepertiV2")
    os.makedirs(out, exist_ok=True)
    for f, th in files.items():
        open(os.path.join(out, f"{f}.lean"), "w", encoding="utf-8").write(HDR + "\n".join(th) + "\nend Dvns.RepertiV2\n")
    open(os.path.join(repo, "DvnsLean", "RepertiV2.lean"), "w", encoding="utf-8").write(
        "".join(f"import DvnsLean.RepertiV2.{f}\n" for f in sorted(files)))
    stat = {"teoremi": conta, "totale": sum(conta.values()), "errori_confermati": len(esiti), "senza_teorema": senza}
    json.dump(stat, open(os.path.join(cart, "lean_v2.json"), "w"), indent=1, ensure_ascii=False)
    print(stat)


if __name__ == "__main__":
    main()
