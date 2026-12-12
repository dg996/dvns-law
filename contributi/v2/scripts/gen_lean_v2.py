"""Genera DvnsLean/RepertiV2/*.lean: un teorema verificato dal kernel per ogni errore v2 che una regola formale
può certificare (v2, stadio 4).

Uso: python3 -I gen_lean_v2.py <commi.jsonl.gz> <cartella giudizio> <radice repository dvns-law> [altre cartelle]

Legge <cartella giudizio>/esiti.jsonl (esiti_v2.py) e gli esiti.jsonl delle altre cartelle (esiti_completa.py,
lettura completa) e prende gli errori confermati, una sola volta per comma e categoria. Per ognuno cerca una regola
dei moduli Storico e Testo che si applichi ai fatti ufficiali registrati nel file dei commi:
I commi già pubblicati come errore nella v1 (risultati/errori.json, stesso atto e stessa posizione) sono esclusi.
- rinvio a norma abrogata (tolti i commi in rinvii_esclusi.json di filtro_rinvii.py): per ogni rinvio che la banca dati dà come abrogato, la data dell'atto abrogante
  letta dalla nota ufficiale o, se manca, dalla pagina Normattiva della norma citata; il teorema dice che al 8 dicembre 2026 il rinvio punta a un atto, articolo o
  comma già abrogato (regola esitoAl della v1). La data dell'atto abrogante precede o coincide con quella in
  cui l'abrogazione ha effetto, quindi l'affermazione vale per il testo in vigore alla data del corpus;
- errore di data: se la data citata non esiste nel calendario, dataValida; se il rinvio collegato dalla banca
  dati porta a un atto con lo stesso numero e una data diversa, il teorema dice che le due date differiscono;
- parola ripetuta ("di di", "di cui di cui"): ripetute e coppieRipetute;
- rinvio ad articolo o comma inesistente (verifica_inesistenti.py e filtro_inesistenti.py): esito della v1 sugli
  articoli dell'atto citato letti da Normattiva (.articoloInesistente) o sui commi di tutte le versioni
  dell'articolo (.commaInesistente);
- atto citato inesistente (verifica_atti.py e verifica_atti_2.py): Normattiva non ha l'atto con quel tipo, data
  e numero e ha un solo atto con stesso tipo, giorno e mese e una cifra diversa nell'anno o nel numero; il
  teorema dice che la data (o il numero) citata differisce da quella dell'atto vero;
- numerazione (salti e doppioni): salti e duplicati della v1, solo per esiti con i dati della verifica.
Gli altri errori (refusi di lingua, contraddizioni, rinvi sbagliati e la numerazione segnalata solo dal lettore) dipendono da un giudizio sul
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


SUFFISSO = {"Atti": "atto", "Rinvii": "rinvio", "Date": "data", "Testo": "ripetuta", "Inesistenti": "inesistente",
            "Numerazione": "numerazione"}


def dtree(ds):
    """Albero di ricerca bilanciato (`DTree`) da designazioni ordinate e senza ripetizioni."""
    if not ds:
        return ".leaf"
    m = len(ds) // 2
    return f"(.node {dtree(ds[:m])} {ds[m]} {dtree(ds[m + 1:])})"


def atree(ds):
    """Albero bilanciato (`ATree`) di articoli: conta solo che esistano, non commi e abrogazioni."""
    if not ds:
        return ".leaf"
    m = len(ds) // 2
    return f"(.node {atree(ds[:m])} ⟨{ds[m]}, false, false, .leaf, .leaf⟩ {atree(ds[m + 1:])})"


def teorema_inesistente(d, defs):
    """Rinvio a disposizione che non esiste, con la regola `esito` della v1 (Model.lean).

    Articolo: l'atto ha come articoli tutti quelli dell'indice Normattiva (ogni versione).
    Comma: l'articolo ha come commi l'unione dei commi numerati di tutte le sue versioni."""
    a = desig(*re.match(r"(\d+)\W*([a-z]*)", d["articolo"].lower()).groups())
    if d["regola"] == "art":
        arts = sorted(set(d["articoli"] or []))
        if not arts or a is None or a in arts:
            return None
        nome_def = "atto_" + re.sub(r"[^A-Za-z0-9]", "_", d["codice"])
        defs.setdefault(nome_def, f"/-- Articoli di {d['atto']} nell'indice Normattiva ({d['codice']}). -/\n"
                                  f"def {nome_def} : ATree :=\n  {atree(arts)}\n")
        return f"esito ⟨false, {nome_def}, .leaf, .leaf, true, false⟩ ⟨0, {a}, 0⟩ = .articoloInesistente"
    c = desig(*re.match(r"(\d+)\W*([a-z]*)", d["comma"].lower()).groups())
    cs = sorted(set(d["commi_versioni"] or []))
    if a is None or c is None or len(cs) < 2 or c in cs:
        return None
    return (f"esito ⟨false, .node .leaf ⟨{a}, false, true, {dtree(cs)}, .leaf⟩ .leaf, .leaf, .leaf, true, false⟩ "
            f"⟨0, {a}, {c}⟩ = .commaInesistente")


def teorema_numerazione(d):
    if d["regola"] == "articoli":
        ds = sorted(set(d["designazioni"]))
        parti = []
        if d.get("salti"):
            parti.append(f"salti {lnum(ds)} = {lcoppie(d['salti'])}")
        if d.get("duplicati"):
            parti.append(f"duplicati {lnum(d['designazioni'])} = {lnum(d['duplicati'])}")
        return " ∧ ".join(parti) or None
    if d.get("salti_originale"):
        return f"salti {lnum(d['commi_originale'])} = {lcoppie(d['salti_originale'])}"
    return None


def lnum(xs):
    return "[" + ", ".join(str(x) for x in xs) + "]"


def lcoppie(xs):
    return "[" + ", ".join(f"({a}, {b})" for a, b in xs) + "]"


def nome(i, f):
    # Un comma può avere più tipi di errore: il suffisso evita teoremi con lo stesso nome.
    return "v2_" + re.sub(r"[^A-Za-z0-9]", "_", i) + "_" + SUFFISSO[f]


def gg(d):
    return int(d.replace("-", ""))


def lstr(ws):
    return "[" + ", ".join(json.dumps(w, ensure_ascii=False) for w in ws) + "]"


def doc_sicuro(s):
    return s.replace("-/", "- /").replace("/-", "/ -")


_D = (r"(?P<tipo>[A-Z][A-Z.\s'-]{0,40}?)\s+(?P<g>\d{1,2})[°O]?\s+(?P<m>[A-Z]+)\s+(?P<a>\d{4}),?\s*N\.\s*(?P<n>\d+)")
# nota ufficiale del rinvio: "ARTICOLO SOPPRESSO DAL ..." o "ABROGATO, CON EFFETTO ..., DAL ..."
NOTA_ESTESA = [re.compile(r"SOPPRESS[OAIE]\s+(?:DALLA|DALLO|DALL'|DAL|DA)\s*" + _D, re.I),
               re.compile(r"ABROGAT[OAIE][^()]{0,80}?(?:DALLA|DALLO|DALL'|DAL|DA)\s*" + _D, re.I)]
# pagina dell'atto citato: solo la nota che riguarda l'intero provvedimento
CONFERMA = re.compile(r"(?:IL|LA|L')\s*" + _D + r"[^()]{0,200}?HA CONFERMATO L'ABROGAZIONE DEL PRESENTE PROVVEDIMENTO", re.I)


def abrogante_esteso(s, pattern):
    for P in pattern:
        m = P.search(s or "")
        if m:
            try:
                return {"data": f"{m.group('a')}-{MESI.index(m.group('m').upper()) + 1:02d}-{int(m.group('g')):02d}"}
            except ValueError:
                return None
    return None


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
            ab = ab or abrogante_esteso(x.get("nota_ufficiale"), NOTA_ESTESA)
            if not ab and h and x["esito"] == "atto_abrogato":
                ab = abrogante_esteso(re.sub(r"<[^>]+>", "", h), [CONFERMA])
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
    # uso: gen_lean_v2.py commi.jsonl.gz cartella_principale repo [altre cartelle con esiti.jsonl]
    commi, cart, repo = sys.argv[1:4]
    esiti = {}
    for c in [cart] + sys.argv[4:]:
        for x in map(json.loads, open(os.path.join(c, "esiti.jsonl"), encoding="utf-8")):
            if x["stato"] in ("confermato", "confermato_originale"):
                esiti.setdefault((x["id"], x["categoria"]), x)
    # commi esclusi dal filtro finale dei rinvii (filtro_rinvii.py): modificativi, deleghe, clausole generali
    esclusi = {}
    for c in [cart] + sys.argv[4:]:
        p = os.path.join(c, "rinvii_esclusi.json")
        if os.path.exists(p):
            esclusi.update(json.load(open(p, encoding="utf-8")))
    for k in [k for k in esiti if k[1] == "rinvio_abrogato" and k[0] in esclusi]:
        del esiti[k]
    ids = {i for i, _ in esiti}
    righe = {}
    for riga in gzip.open(commi, "rt", encoding="utf-8"):
        r = json.loads(riga)
        if r["id"] in ids:
            righe[r["id"]] = r
    # commi già pubblicati come errore nella v1 (risultati/errori.json): non si contano una seconda volta,
    # qualunque sia la categoria; se la v1 indica solo l'articolo, vale per tutti i commi di quell'articolo
    v1 = set()
    for x in json.load(open(os.path.join(repo, "risultati", "errori.json"), encoding="utf-8")):
        m = re.search(r"urn:nir:stato:([^~!&]+)", x.get("link_citante") or "")
        if m:
            v1.add((m.group(1), x["dove"]))
    gia_v1 = set()
    for k in list(esiti):
        a = (righe.get(k[0]) or {}).get("atto") or {}
        urn = (a.get("urn") or "").replace("urn:nir:stato:", "")
        dove = k[0].split("#", 1)[1]
        if (urn, dove) in v1 or (urn, dove.split("__")[0]) in v1:
            gia_v1.add(k[0])
            del esiti[k]
    files, conta, senza, fatti, defs = {}, {}, {}, set(), {}
    for (i, cat), e in sorted(esiti.items()):
        r, cit = righe.get(i, {}), e.get("citazione") or ""
        doc = doc_sicuro(f"{i}: {cat}, \"{cit[:90]}\"")
        t, f = None, None
        if cat == "rinvio_abrogato":
            t, f = teorema_rinvii(r, os.path.join(cart, "normattiva")), "Rinvii"
        elif cat == "errore_data":
            x = teorema_data(r, cit)
            if x:
                t, f = x[0], "Date"
                doc = doc_sicuro(f"{i}: {x[1]}, \"{cit[:90]}\"")
        elif cat.startswith("refuso") or cat == "parola_ripetuta":
            t, f = teorema_ripetuta(cit), "Testo"
        elif cat == "rinvio_inesistente" and e.get("dati"):
            t, f = teorema_inesistente(e["dati"], defs), "Inesistenti"
        elif cat == "atto_inesistente" and e.get("dati"):
            d = e["dati"]
            if d["esito"] == "anno_sbagliato":
                t = f"({gg(d['data'])} : Giorno) ≠ {gg(d['data_ufficiale'])}"
            else:
                t = f"({int(d['numero'])} : Nat) ≠ {int(d['numero_ufficiale'])}"
            f = "Atti"
            doc = doc_sicuro(f"{i}: atto citato inesistente, \"{cit[:90]}\"; l'atto vero è {d['titolo_ufficiale'][:90]}")
        elif cat == "numerazione" and e.get("dati"):
            t, f = teorema_numerazione(e["dati"]), "Numerazione"
            doc = doc_sicuro(f"{i}: {e['dati']['atto']}, numerazione {'degli articoli' if e['dati']['regola'] == 'articoli' else 'dei commi nel testo originale'}")
        if t and (i, f) not in fatti:
            fatti.add((i, f))
            files.setdefault(f, []).append(f"/-- {doc} -/\ntheorem {nome(i, f)} : {t} := by decide +kernel\n")
            conta[f] = conta.get(f, 0) + 1
        elif not t:
            senza[cat] = senza.get(cat, 0) + 1
    out = os.path.join(repo, "DvnsLean", "RepertiV2")
    os.makedirs(out, exist_ok=True)
    for f, th in files.items():
        pre = "\n".join(defs.values()) + "\n" if f == "Inesistenti" else ""
        open(os.path.join(out, f"{f}.lean"), "w", encoding="utf-8").write(HDR + pre + "\n".join(th) + "\nend Dvns.RepertiV2\n")
    open(os.path.join(repo, "DvnsLean", "RepertiV2.lean"), "w", encoding="utf-8").write(
        "".join(f"import DvnsLean.RepertiV2.{f}\n" for f in sorted(files)))
    stat = {"rinvii_esclusi_dal_filtro": len(esclusi), "commi_gia_in_v1": len(gia_v1), "teoremi": conta, "totale": sum(conta.values()), "errori_confermati": len(esiti), "commi_con_teorema": len({i for i, _ in fatti}), "senza_teorema": senza}
    json.dump(stat, open(os.path.join(cart, "lean_v2.json"), "w"), indent=1, ensure_ascii=False)
    print(stat)


if __name__ == "__main__":
    main()
