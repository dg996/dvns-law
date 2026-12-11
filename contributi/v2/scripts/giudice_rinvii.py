"""Decisione sui rinvii a norme abrogate, con i fatti raccolti da verifica_rinvii.py (v2, stadio 3).

Uso:
  python3 -I giudice_rinvii.py prepara <cartella giudizio> [--campione 100] [--seme 20261211] [--escludi <lettore>]
  python3 -I giudice_rinvii.py regolo <cartella giudizio> <modello> <lettore>
  python3 -I giudice_rinvii.py raccogli <cartella giudizio> <lettore>

prepara: scrive rinvii/R<k>.json (pezzi da 10) con i casi delle classi rotto, abrogante_non_trovato e
nessun_rinvio_abrogato: testo del comma, nota del primo lettore, rinvii abrogati con atto abrogante, data,
clausola trovata e indicazione se il comma è stato scritto dopo l'abrogazione. Scrive anche
rinvii/campione.json, un campione casuale con seme fisso da far decidere a un secondo modello per misura.
Con --escludi <lettore> prepara solo i casi che quel lettore non ha ancora deciso (per esempio quelli tornati
in gioco dopo un nuovo riscontro su Normattiva): i pezzi nuovi continuano la numerazione dei vecchi e il
campione già misurato non si tocca.
regolo: fa decidere ogni pezzo a un modello servito da Regolo e scrive rinvii/risposte/<lettore>/R<k>.json.
raccogli: controlla le risposte e scrive rinvii/decisioni_<lettore>.jsonl.
Decisioni: errore (rinvio oggi rotto, nessuna clausola, non voluto), salvato (clausola di corrispondenza o
comma che abroga o modifica la norma citata), storico (regola transitoria o richiamo storico voluto),
da_verificare (serve un controllo a mano).
"""
import argparse
import json
import os
import random
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from giudice_regolo import chiama  # noqa: E402

DECISIONI = {"errore", "salvato", "storico", "da_verificare"}
PEZZO = 10

ISTRUZIONI = """Sei un revisore di testi normativi italiani. Ogni voce è un comma di una legge statale che rinvia a una
norma abrogata. Per ogni voce hai: il testo del comma, la nota di un primo lettore e, per ogni rinvio abrogato,
l'atto che lo ha abrogato con la data, l'eventuale clausola di corrispondenza trovata nell'atto abrogante
("i riferimenti a ... si intendono fatti a ...") e se il comma è stato scritto dopo l'abrogazione.
Decidi per ogni voce:
- "errore": il comma applica oggi una norma abrogata come se fosse in vigore, nessuna clausola lo salva e il
  rinvio non è voluto. Un comma scritto dopo l'abrogazione che rinvia alla norma abrogata è quasi sempre errore.
- "salvato": una clausola di corrispondenza copre il rinvio (verifica che riguardi davvero la norma citata),
  oppure il comma stesso abroga, sostituisce o modifica la norma citata.
- "storico": il rinvio è voluto o si riferisce a un momento in cui la norma citata era in vigore, per esempio:
  una regola transitoria; un adempimento con una scadenza già passata (un decreto, un bando, un accordo da
  fare entro un termine) quando la norma era ancora in vigore; la base legale su cui un atto fu adottato
  all'epoca ("in attuazione di", "ai sensi di"); una platea o un'operazione chiusa nel passato (contributi di
  un anno, versamenti, soggetti individuati a una data). Confronta la data dell'atto citante con quella
  dell'abrogazione: se tutto ciò che il comma dispone si è esaurito prima dell'abrogazione, è storico.
- "da_verificare": i fatti non bastano a decidere.
Usa solo ciò che è scritto. Rispondi solo con JSON:
{"decisioni":[{"j":1,"decisione":"errore","motivo":"..."}]}
Una voce per ogni voce ricevuta, con lo stesso "j"; "motivo" sempre, in una frase."""


def prepara(cart, campione, seme, escludi=None):
    fin = {x["id"]: x for x in map(json.loads, open(os.path.join(cart, "finale.jsonl"), encoding="utf-8"))}
    testi = {}
    for nome in json.load(open(os.path.join(cart, "lotti", "indice.json"))):
        voci = json.load(open(os.path.join(cart, "lotti", f"{nome}.json"), encoding="utf-8"))["voci"]
        for v, i in zip(voci, json.load(open(os.path.join(cart, "lotti", f"{nome}.chiavi.json")))):
            testi[i] = v
    gia, primo = set(), 0
    out = os.path.join(cart, "rinvii")
    if escludi:
        gia = {x["id"] for x in map(json.loads, open(os.path.join(out, f"decisioni_{escludi}.jsonl"), encoding="utf-8"))}
        primo = len([f for f in os.listdir(out) if f.startswith("R") and f.endswith(".json")])
    casi = []
    for x in map(json.loads, open(os.path.join(cart, "rinvii.jsonl"), encoding="utf-8")):
        if x["classe"] not in ("rotto", "abrogante_non_trovato", "nessun_rinvio_abrogato") or x["id"] in gia:
            continue
        v = testi[x["id"]]
        fatti = [{"rinvio": f["rinvio"], "norma_citata": f["citato"],
                  "abrogata_da": (f["abrogante"] or {}).get("nota"),
                  "clausola_nell_abrogante": f.get("clausola"),
                  "comma_scritto_dopo_l_abrogazione": f.get("scritto_dopo_abrogante")} for f in x["fatti"]]
        casi.append({"id": x["id"], "classe": x["classe"],
                     "voce": {"atto": v["atto"], "articolo": v["articolo"], "comma": v["comma"], "testo": v["testo"],
                              "nota_primo_lettore": fin[x["id"]].get("nota_opus"), "rinvii_abrogati": fatti}})
    os.makedirs(out, exist_ok=True)
    for k in range(0, len(casi), PEZZO):
        pezzo = casi[k:k + PEZZO]
        voci = [dict(c["voce"], j=j) for j, c in enumerate(pezzo, 1)]
        json.dump({"ids": [c["id"] for c in pezzo], "voci": voci}, open(os.path.join(out, f"R{primo + k // PEZZO:03d}.json"), "w"),
                  ensure_ascii=False)
    if escludi:
        print("casi nuovi", len(casi), "pezzi", (len(casi) + PEZZO - 1) // PEZZO, "da", f"R{primo:03d}")
        return
    sc = sorted(random.Random(seme).sample(casi, min(campione, len(casi))), key=lambda c: c["id"])
    json.dump({"ids": [c["id"] for c in sc], "voci": [dict(c["voce"], j=j) for j, c in enumerate(sc, 1)]},
              open(os.path.join(out, "campione.json"), "w"), ensure_ascii=False, indent=0)
    print("casi", len(casi), "pezzi", (len(casi) + PEZZO - 1) // PEZZO, "campione", len(sc))


def leggi(contenuto, n):
    s = (contenuto or "").strip()
    try:
        d = json.loads(s[s.find("{"):s.rfind("}") + 1])["decisioni"]
    except Exception:  # noqa: BLE001
        return None
    out = {x.get("j"): x for x in d if x.get("decisione") in DECISIONI and str(x.get("motivo", "")).strip()}
    return [out[j] for j in range(1, n + 1)] if set(out) >= set(range(1, n + 1)) else None


def regolo(cart, modello, lettore):
    base = os.path.join(cart, "rinvii")
    dest = os.path.join(base, "risposte", lettore)
    os.makedirs(dest, exist_ok=True)
    k, n = map(int, os.environ.get("FETTA", "0/1").split("/"))  # FETTA=k/n: più processi in parallelo
    pezzi = [f for f in sorted(os.listdir(base)) if f.startswith("R") and f.endswith(".json")]
    for f in pezzi[k::n]:
        if os.path.exists(os.path.join(dest, f)):
            continue
        p = json.load(open(os.path.join(base, f), encoding="utf-8"))
        for tent in range(4):
            try:
                r = chiama(modello, ISTRUZIONI, p["voci"])
            except Exception as e:  # noqa: BLE001
                print("errore", f, type(e).__name__, str(e)[:150], flush=True)
                time.sleep(30)
                continue
            d = leggi(r["choices"][0]["message"].get("content"), len(p["voci"]))
            if d:
                json.dump({"decisioni": d, "uso": r.get("usage")}, open(os.path.join(dest, f), "w"), ensure_ascii=False)
                print(f, "ok", (r.get("usage") or {}).get("total_tokens"), flush=True)
                break
            print("risposta non valida", f, r["choices"][0].get("finish_reason"), flush=True)
        else:
            print("pezzo non riuscito", f, flush=True)


def raccogli(cart, lettore):
    base = os.path.join(cart, "rinvii")
    righe, conta, mancano = [], {}, []
    for f in sorted(os.listdir(base)):
        if not (f.startswith("R") and f.endswith(".json")):
            continue
        p = json.load(open(os.path.join(base, f), encoding="utf-8"))
        q = os.path.join(base, "risposte", lettore, f)
        if not os.path.exists(q):
            mancano.append(f)
            continue
        for i, d in zip(p["ids"], json.load(open(q, encoding="utf-8"))["decisioni"]):
            righe.append({"id": i, "decisione": d["decisione"], "motivo": d["motivo"]})
            conta[d["decisione"]] = conta.get(d["decisione"], 0) + 1
    with open(os.path.join(base, f"decisioni_{lettore}.jsonl"), "w", encoding="utf-8") as f:
        for r in righe:
            f.write(json.dumps(r, ensure_ascii=False) + "\n")
    print("decisi", len(righe), conta, "pezzi mancanti", mancano)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("azione", choices=["prepara", "regolo", "raccogli"])
    ap.add_argument("cartella")
    ap.add_argument("altri", nargs="*")
    ap.add_argument("--campione", type=int, default=100)
    ap.add_argument("--seme", type=int, default=20261211)
    ap.add_argument("--escludi")
    a = ap.parse_args()
    if a.azione == "prepara":
        prepara(a.cartella, a.campione, a.seme, a.escludi)
    elif a.azione == "regolo":
        regolo(a.cartella, *a.altri)
    else:
        raccogli(a.cartella, *a.altri)


if __name__ == "__main__":
    main()
