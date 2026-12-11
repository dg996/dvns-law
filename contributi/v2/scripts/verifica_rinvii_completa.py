"""Verifica senza modelli dei rinvii a norme abrogate su tutti i commi (v2, lettura completa).

Uso: FETTA=k/n python3 -I verifica_rinvii_completa.py <commi.jsonl.gz> <cartella uscita> <cartella giudizio> [--pausa 1.5]

Prende i commi con almeno un rinvio dato come abrogato da scansione_lean.py (<cartella uscita>/scansione.jsonl),
esclusi quelli già esaminati nel giudizio v2 (<cartella giudizio>/esiti.jsonl), così nessun comma è contato due
volte. Per ognuno, con le stesse regole di verifica_rinvii.py e riscontro_assenti.py:
1. cerca il testo del rinvio nella pagina Normattiva dell'articolo in vigore e, se manca, nel testo completo
   dell'atto: se non c'è, il comma è già cambiato (classe superato_sul_vigente);
2. trova l'atto abrogante dalla nota ufficiale o dalla pagina della norma citata;
3. cerca nel testo completo dell'abrogante una clausola di corrispondenza.
Classi: superato_sul_vigente, salvato_da_clausola, rotto, abrogante_non_trovato.
Scrive <cartella uscita>/rinvii/verifica_<k>.jsonl; FETTA divide il lavoro fra processi paralleli. Riprende
dai commi già scritti.
"""
import argparse
import gzip
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from riscontro_assenti import cerca, compatto  # noqa: E402  (installa anche l'apertura con sessione)
from verifica_normattiva import norm, scarica  # noqa: E402
from verifica_rinvii import CLAUS, TAGLIA, abrogante, testo, testo_completo  # noqa: E402


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("commi")
    ap.add_argument("uscita")
    ap.add_argument("giudizio")
    ap.add_argument("--pausa", type=float, default=1.5)
    a = ap.parse_args()
    k, n = map(int, os.environ.get("FETTA", "0/1").split("/"))
    gia = {x["id"] for x in map(json.loads, open(os.path.join(a.giudizio, "esiti.jsonl"), encoding="utf-8"))}
    ids = sorted({x["id"] for x in map(json.loads, open(os.path.join(a.uscita, "scansione.jsonl"), encoding="utf-8"))
                  if x["regola"] == "rinvio_abrogato"} - gia)
    mie = set(ids[k::n])
    cart_o = os.path.join(a.uscita, "rinvii")
    os.makedirs(cart_o, exist_ok=True)
    p = os.path.join(cart_o, f"verifica_{k}.jsonl")
    # riprende saltando i commi già scritti da qualunque processo, anche con una divisione diversa
    fatti_gia = {json.loads(r)["id"] for f in os.listdir(cart_o) if f.startswith("verifica_")
                 for r in open(os.path.join(cart_o, f), encoding="utf-8") if r.strip()}
    cart = os.path.join(a.giudizio, "normattiva")
    cache, conta = {}, {}
    with open(p, "a", encoding="utf-8") as f:
        for riga in gzip.open(a.commi, "rt", encoding="utf-8"):
            r = json.loads(riga)
            i = r["id"]
            if i not in mie or i in fatti_gia:
                continue
            fatti = []
            for x in r.get("rinvii") or []:
                if x.get("esito") not in ("atto_abrogato", "art_abrogato", "comma_abrogato"):
                    continue
                b = x.get("bersaglio") or {}
                ab = abrogante(x.get("nota_ufficiale"))
                if ab is None:
                    url = b.get("link_normattiva_articolo") if x["esito"] != "atto_abrogato" else None
                    h = scarica(url or b.get("link_normattiva"), cart, a.pausa) if (url or b.get("link_normattiva")) else None
                    ab = abrogante(testo(h)) if h else None
                fatto = {"rinvio": x.get("testo"), "esito": x["esito"], "frammento": x.get("frammento"),
                         "citato": f"{b.get('tipo')} {b.get('data')} n. {b.get('numero')}", "abrogante": ab}
                if ab:
                    t, tit = testo_completo(ab, cart, a.pausa, cache)
                    m = CLAUS.search(t or "")
                    fatto["titolo_abrogante"] = tit
                    fatto["clausola"] = t[max(0, m.start() - 150):m.end() + 100] if m else None
                    fatto["testo_abrogante"] = "letto" if t else "non_raggiunto"
                    fatto["taglia_leggi"] = bool(TAGLIA.search(tit or ""))
                    fatto["scritto_dopo_abrogante"] = (r["atto"]["data"] or "") > ab["data"]
                fatti.append(fatto)
            cit = compatto(norm(fatti[0]["rinvio"])) if fatti and fatti[0]["rinvio"] else ""
            vig = cerca(cit, r["link_normattiva"], cart, a.pausa) if cit and r.get("link_normattiva") else None
            if vig is None:
                classe = "pagina_non_raggiunta"
            elif not vig:
                classe = "superato_sul_vigente"
            elif any(not x["abrogante"] or x.get("testo_abrogante") != "letto" for x in fatti):
                classe = "abrogante_non_trovato"
            elif all(x.get("clausola") for x in fatti):
                classe = "salvato_da_clausola"
            else:
                classe = "rotto"
            conta[classe] = conta.get(classe, 0) + 1
            f.write(json.dumps({"id": i, "classe": classe, "versione": r["atto"]["versione"], "data_atto": r["atto"]["data"],
                                "fatti": fatti}, ensure_ascii=False) + "\n")
            f.flush()
            if sum(conta.values()) % 200 == 0:
                print(sum(conta.values()), "di", len(mie), conta, flush=True)
    print("fine", conta, flush=True)


if __name__ == "__main__":
    main()
