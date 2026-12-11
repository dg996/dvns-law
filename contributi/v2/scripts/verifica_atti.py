"""Rinvii ad atti statali che il corpus non contiene: l'atto citato esiste? (v2, lettura completa)

Uso: FETTA=k/n python3 -I verifica_atti.py <atti_fuori_corpus.json> <uscita.jsonl> <cache>

<atti_fuori_corpus.json> è la lista [tipo akn, data, numero, rinvii] degli atti statali citati con esito
atto_non_in_corpus. Per ognuno legge su Normattiva l'URN completo (tipo, data, numero) e, se Normattiva
risponde con la pagina di errore, l'URN con solo anno e numero, che porta all'atto a cui la Raccolta ufficiale
ha dato quel numero in quell'anno. Esiti:
- trovato: l'URN completo porta a un atto;
- numero_di_altro_atto: l'URN completo non esiste e il numero dell'anno appartiene a un atto con tipo o data
  diversi (titolo e data letti dalla pagina);
- numero_inesistente: nessun atto ha quel numero in quell'anno;
- non_raggiunto: errori di rete.
La pagina di errore si rilegge una seconda volta, con una nuova sessione, prima di concludere.
"""
import hashlib
import json
import os
import re
import sys
import time
import urllib.request

TIPI = {"legge": "legge", "decretoLegislativo": "decreto.legislativo", "decretoLegge": "decreto.legge",
        "decretoDelPresidenteDellaRepubblica": "decreto.del.presidente.della.repubblica",
        "regio.decreto": "regio.decreto", "legge.costituzionale": "legge.costituzionale",
        "regio.decreto.legge": "regio.decreto.legge",
        "decreto.legislativo.luogotenenziale": "decreto.legislativo.luogotenenziale"}
BASE = "https://www.normattiva.it/uri-res/N2Ls?urn:nir:stato:"
MESI = ["gennaio", "febbraio", "marzo", "aprile", "maggio", "giugno", "luglio", "agosto", "settembre",
        "ottobre", "novembre", "dicembre"]


def leggi(url, cache, rileggi=False):
    p = os.path.join(cache, hashlib.sha256(url.encode()).hexdigest()[:24] + ".html")
    if os.path.exists(p) and not rileggi:
        return open(p, encoding="utf-8", errors="replace").read()
    for tent in range(3):
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0 (verifica testi normativi)"})
            with urllib.request.urlopen(req, timeout=60) as f:
                h = f.read().decode("utf-8", errors="replace")
            open(p, "w", encoding="utf-8").write(h)
            time.sleep(0.8)
            return h
        except Exception as e:  # noqa: BLE001
            print("rete", url, type(e).__name__, flush=True)
            time.sleep(10 * (tent + 1))
    return None


def titolo(h):
    m = re.search(r"<title>(.*?)</title>", h or "", re.S)
    t = re.sub(r"\s+", " ", m.group(1)).replace(" - Normattiva", "").strip() if m else ""
    return None if (not t or t == "Normattiva" or "Errore" in t) else t


def data_titolo(t):
    m = re.search(r"(\d{1,2})[°o]?\s+(" + "|".join(MESI) + r")\s+(\d{4}),\s*n\.\s*(\d+)", t or "", re.I)
    if not m:
        return None, None
    return f"{m.group(3)}-{MESI.index(m.group(2).lower()) + 1:02d}-{int(m.group(1)):02d}", m.group(4)


def main():
    atti_p, usc, cache = sys.argv[1:4]
    k, n = map(int, os.environ.get("FETTA", "0/1").split("/"))
    os.makedirs(cache, exist_ok=True)
    atti = sorted(json.load(open(atti_p, encoding="utf-8")))[k::n]
    fatti = {(x["tipo_akn"], x["data"], x["numero"]) for x in map(json.loads, open(usc, encoding="utf-8"))} \
        if os.path.exists(usc) else set()
    out = open(usc, "a", encoding="utf-8")
    for tipo, data, numero, nrinvii in atti:
        if (tipo, data, numero) in fatti or tipo not in TIPI or not re.fullmatch(r"\d{4}-\d{2}-\d{2}", data):
            continue
        rec = {"tipo_akn": tipo, "data": data, "numero": numero, "rinvii": nrinvii}
        u = f"{BASE}{TIPI[tipo]}:{data};{numero}"
        h = leggi(u, cache)
        t = titolo(h)
        if h is not None and not t:
            h = leggi(u, cache, rileggi=True)
            t = titolo(h)
        if h is None:
            rec["esito"] = "non_raggiunto"
        elif t:
            rec["esito"], rec["titolo"] = "trovato", t
        else:
            ua = f"{BASE}{TIPI[tipo]}:{data[:4]};{numero}"
            ha = leggi(ua, cache)
            ta = titolo(ha)
            if ha is not None and not ta:
                ha = leggi(ua, cache, rileggi=True)
                ta = titolo(ha)
            if ha is None:
                rec["esito"] = "non_raggiunto"
            elif ta:
                d, num = data_titolo(ta)
                rec.update(esito="numero_di_altro_atto", titolo_numero=ta, data_numero=d, numero_letto=num,
                           link_numero=ua)
            else:
                rec["esito"] = "numero_inesistente"
            rec["link"] = u
        out.write(json.dumps(rec, ensure_ascii=False) + "\n")
        out.flush()
        print(tipo, data, numero, rec["esito"], flush=True)
    print("fatto", flush=True)


if __name__ == "__main__":
    main()
