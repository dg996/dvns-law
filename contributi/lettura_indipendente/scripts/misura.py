"""Indicatori della seconda lettura del campione con quattro modelli (issue #2).

Legge le due letture originali (risultati/lettura_doppia*.json), le risposte dei quattro modelli
(contributi/lettura_indipendente/risposte/<lettore>/<blocco>_*.tsv) e, se c'e', l'aggiudicazione
(contributi/lettura_indipendente/aggiudicazione.tsv, fatta da due istanze di Claude con fonte ed estratto per riga). Scrive misure.json accanto alla cartella scripts/.

Due definizioni di "comma con errore":
- segnalato: qualunque esito diverso da nessun problema, con le famiglie di scripts/confronto200.py.
  E' la definizione con cui risultati/lettura_doppia.json riporta kappa 0,85 (statale).
- errore: la definizione di campione/istruzioni_lettore.md (rinvio_abrogato, rinvio_sbagliato,
  errore_data, refuso, numerazione). da_verificare e' contato a parte.

Uso: python3 misura.py <radice del repository>
"""
import csv
import io
import itertools
import json
import os
import re
import sys
from math import sqrt

LETTORI = ["astra", "glm54", "grok47", "neon"]
ERRORE = {"rinvio_abrogato", "rinvio_sbagliato", "errore_data", "refuso", "numerazione"}

# Nomi usati nei risultati originali -> categoria delle istruzioni (tavola di istruzioni_lettore.md).
CANONICO = {
    "ok": "ok", "ok_storico": "ok", "ok_voluto": "ok",
    "rinvio_abrogato": "rinvio_abrogato", "rinvio_abrogato_atto": "rinvio_abrogato", "abrogato": "rinvio_abrogato",
    "conferma_errore": "rinvio_abrogato", "conferma_errore_atto": "rinvio_abrogato",
    "rinvio_superato_salvato": "superato_salvato", "superato_salvato": "superato_salvato",
    "rinvio_sbagliato": "rinvio_sbagliato", "rinvio_impreciso": "rinvio_sbagliato", "errore_di_rinvio": "rinvio_sbagliato",
    "nuovo_errore": "rinvio_sbagliato", "errore": "rinvio_sbagliato",
    "errore_data": "errore_data",
    # "refoso" e "refiso": due esiti dei modelli scritti male (uno ciascuno), contati come refuso; vedi il report.
    "refoso": "refuso", "refiso": "refuso",
    "refuso": "refuso", "refuso_tipografico": "refuso", "refuso_redazionale": "refuso", "nuovo_errore_refuso": "refuso",
    "obsolescenza": "obsolescenza",
    "numerazione": "numerazione",
    "errore_banca_dati": "errore_banca_dati", "stato_errato_banca_dati": "errore_banca_dati",
    "rumore_dati": "errore_banca_dati", "falso_positivo_dati": "errore_banca_dati",
    "da_verificare": "da_verificare", "dubbio": "da_verificare", "sospetto_abrogato": "da_verificare",
}

# Famiglie di scripts/confronto200.py, copiate senza modifiche.
NONERR = {'ok', 'ok_storico', 'rumore_dati', 'rumore_resolver', 'lacuna_corpus', 'falso_positivo',
          'falso_positivo_probabile', 'falso_positivo_resolver', 'falso_positivo_dati'}


def fam(v):
    if v in NONERR:
        return 'nessuno'
    if 'refuso' in v:
        return 'refuso'
    if 'obsolesc' in v:
        return 'obsolescenza'
    if 'salvato' in v:
        return 'rinvio_superato_salvato'
    if 'abrogat' in v or v.startswith('conferma'):
        return 'rinvio_a_norma_abrogata'
    if v in ('nuovo_errore', 'errore', 'rinvio_sbagliato'):
        return 'errore_di_rinvio'
    if v in ('da_verificare', 'dubbio'):
        return 'dubbio'
    return v


# Esiti ammessi nelle risposte dei modelli (istruzioni_lettore.md), dopo canonico().
NOTI = ERRORE | {"ok", "errore_banca_dati", "da_verificare", "obsolescenza", "superato_salvato"}


def canonico(v):
    v = (v or "").strip().strip("`").lower()
    return CANONICO.get(v, v)


def kappa(a, b):
    """Cohen su due vettori booleani della stessa lunghezza."""
    n = len(a)
    po = sum(x == y for x, y in zip(a, b)) / n
    p1 = sum(a) / n
    p2 = sum(b) / n
    pe = p1 * p2 + (1 - p1) * (1 - p2)
    return None if pe == 1 else (po - pe) / (1 - pe), po


def fleiss(vettori):
    """Fleiss su k lettori, due categorie."""
    k = len(vettori)
    n = len(vettori[0])
    sim = [sum(v[i] for v in vettori) for i in range(n)]
    P = [(s * (s - 1) + (k - s) * (k - s - 1)) / (k * (k - 1)) for s in sim]
    pbar = sum(P) / n
    p1 = sum(sim) / (n * k)
    pe = p1 ** 2 + (1 - p1) ** 2
    return None if pe == 1 else (pbar - pe) / (1 - pe)


def wilson(k, n, z=1.959964):
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return [round(c - h, 4), round(c + h, 4)]


def leggi_tsv(testo):
    """Esiti per n da un TSV di un modello; tollera righe di contorno e recinti di codice."""
    out = {}
    for riga in testo.splitlines():
        riga = riga.strip().strip("|")
        if not riga or riga.startswith("```"):
            continue
        parti = riga.split("\t")
        if len(parti) < 2:
            parti = re.split(r"\s*\|\s*", riga)
        if len(parti) < 2:
            continue
        m = re.fullmatch(r"(?:n=)?(\d{1,3})", parti[0].strip())
        if not m:
            continue
        out[int(m.group(1))] = (canonico(parti[1]), (parti[2] if len(parti) > 2 else "").strip())
    return out


def risposte(base, lettore, blocco):
    """Esiti di un modello su un blocco, da tutti i suoi file TSV.

    stato_K.tsv: blocchi da 50. stato25_K.tsv: blocchi da 25 rifatti per GLM 5.4.
    stato25_5b.tsv e stato25_5a1..3.tsv e stato25_5a2nN.tsv: il blocco 5 da 25 diviso ancora, fino a un comma per messaggio (vedi il report).
    """
    esiti = {}
    cart = os.path.join(base, "risposte", lettore)
    if os.path.isdir(cart):
        for f in sorted(os.listdir(cart)):
            if re.fullmatch(re.escape(blocco) + r"(25)?_\d+(a\d?(n\d+)?|b)?\.tsv", f):
                nuovi = leggi_tsv(open(os.path.join(cart, f), encoding="utf-8").read())
                doppi = sorted(set(nuovi) & set(esiti))
                if doppi:
                    # Un comma in due file (per esempio un blocco rifatto) va risolto a mano, non dall'ordine dei nomi.
                    sys.exit(f"{lettore}/{f}: commi già letti in un altro file: {doppi[:10]}")
                strani = sorted({canonico(v[0] if isinstance(v, tuple) else v) for v in nuovi.values()} - NOTI)
                if strani:
                    sys.exit(f"{lettore}/{f}: esiti sconosciuti {strani} (aggiungili a CANONICO o a NOTI)")
                esiti.update(nuovi)
    return esiti


def originali(radice):
    st = json.load(open(os.path.join(radice, "risultati/lettura_doppia.json"), encoding="utf-8"))
    rg = json.load(open(os.path.join(radice, "risultati/lettura_doppia_regioni.json"), encoding="utf-8"))
    L = {"stato": {}, "regioni": {}}
    for nome in ("lettura1", "lettura2"):
        L["stato"][nome] = {int(r["n"]): (r["verdetto"], r.get("nota", "")) for r in st[nome]}
        righe = list(csv.DictReader(io.StringIO(rg[nome]), delimiter="\t"))
        L["regioni"][nome] = {int(r["n"]): (r["verdetto"], r.get("nota", "")) for r in righe}
    return L, st, rg


def main():
    radice = sys.argv[1]
    base = os.path.join(radice, "contributi/lettura_indipendente")
    L, st, rg = originali(radice)
    ris = {"controlli_riproduzione": {}, "blocchi": {}}

    # 1. Riproduzione dei numeri pubblicati, prima di tutto.
    a = [fam(L["stato"]["lettura1"].get(n, ("ok", ""))[0]) != "nessuno" for n in range(1, 201)]
    b = [fam(L["stato"]["lettura2"].get(n, ("ok", ""))[0]) != "nessuno" for n in range(1, 201)]
    ris["controlli_riproduzione"]["stato_kappa_segnalato"] = {"calcolato": kappa(a, b), "pubblicato": st["kappa"]}
    e1 = set(rg["confronto"]["lettura1"])
    e2 = set(rg["confronto"]["lettura2"])
    ra = [n in e1 for n in range(1, 201)]
    rb = [n in e2 for n in range(1, 201)]
    ris["controlli_riproduzione"]["regioni_kappa_errore"] = {"calcolato": kappa(ra, rb), "pubblicato": rg["confronto"]["kappa"]}

    agg = {}
    p_agg = os.path.join(base, "aggiudicazione.tsv")
    if os.path.exists(p_agg):
        for r in csv.DictReader(open(p_agg, encoding="utf-8"), delimiter="\t"):
            agg[(r["blocco"], int(r["n"]))] = r

    for blocco in ("stato", "regioni"):
        lettori = {}
        mancanti = {}
        for l in LETTORI:
            esiti = risposte(base, l, blocco)
            lettori[l] = esiti
            mancanti[l] = [n for n in range(1, 201) if n not in esiti]
        orig = {}
        if blocco == "stato":
            for nome in ("lettura1", "lettura2"):
                orig[nome] = {n: (canonico(v), nt) for n, (v, nt) in L["stato"][nome].items()}
        else:
            # Per le Regioni i file originali elencano come errori solo i numeri in confronto.lettura1/2;
            # le altre righe dei TSV (errore_banca_dati, ok_*) non contano come errore. da_verificare resta tale:
            # non è un errore, ma conta come segnalazione, come per i modelli e per le letture statali.
            for nome, insieme in (("lettura1", e1), ("lettura2", e2)):
                orig[nome] = {n: (canonico(v), nt) if n in insieme or canonico(v) == "da_verificare"
                              else ("ok_non_errore:" + canonico(v), nt)
                              for n, (v, nt) in L["regioni"][nome].items()}
        tutti = {**orig, **lettori}

        def vettore(esiti, definizione):
            out = []
            for n in range(1, 201):
                v = esiti.get(n, ("ok", ""))[0]
                if definizione == "errore":
                    out.append(v in ERRORE)
                else:
                    out.append(v not in ("ok", "errore_banca_dati") and v not in NONERR and not v.startswith("ok_non_errore"))
            return out

        bl = {"mancanti_per_lettore": mancanti, "per_lettore": {}, "kappa_coppie": {}, "fleiss": {}}
        for definizione in ("errore", "segnalato"):
            vett = {nome: vettore(es, definizione) for nome, es in tutti.items()}
            for nome, v in vett.items():
                k = sum(v)
                bl["per_lettore"].setdefault(nome, {})[definizione] = {"commi": k, "quota": round(k / 200, 4), "wilson95": wilson(k, 200)}
            # Un modello senza risposta su un comma (GLM 5.4, statale n=95) esce da kappa e Fleiss per quel comma.
            # Le letture originali regionali elencano solo alcune righe: per loro una riga assente vale "ok".
            def risposto(nome, n):
                return nome not in LETTORI or n in tutti[nome]

            for x, y in itertools.combinations(vett, 2):
                idx = [i for i in range(200) if risposto(x, i + 1) and risposto(y, i + 1)]
                kp, po = kappa([vett[x][i] for i in idx], [vett[y][i] for i in idx])
                bl["kappa_coppie"].setdefault(definizione, {})[f"{x}~{y}"] = {"kappa": None if kp is None else round(kp, 3), "accordo": round(po, 3)}
            presenti = [l for l in LETTORI if not mancanti[l] or len(mancanti[l]) < 200]
            if len(presenti) >= 2:
                idx = [i for i in range(200) if all(risposto(l, i + 1) for l in presenti)]
                sub = lambda v: [v[i] for i in idx]
                bl["fleiss"][definizione] = {
                    "modelli": round(fleiss([sub(vett[l]) for l in presenti]), 3),
                    "modelli_e_originali": round(fleiss([sub(vett[l]) for l in presenti] + [sub(vett["lettura1"]), sub(vett["lettura2"])]), 3),
                    "lettori": presenti,
                    "commi": len(idx),
                }
            unione = [any(vett[l][i] for l in presenti) for i in range(200)]
            bl["per_lettore"].setdefault("unione_modelli", {})[definizione] = {"commi": sum(unione), "quota": round(sum(unione) / 200, 4), "wilson95": wilson(sum(unione), 200)}
        # Disaccordi (definizione errore) con le note di tutti.
        dis = []
        vett = {nome: vettore(es, "errore") for nome, es in tutti.items()}
        for n in range(1, 201):
            voti = {nome: vett[nome][n - 1] for nome in vett}
            if len(set(voti.values())) > 1:
                dis.append({"n": n, "voti": voti, "esiti": {nome: tutti[nome].get(n, ("ok", ""))[0] for nome in tutti},
                            "note": {nome: tutti[nome].get(n, ("", ""))[1] for nome in tutti if tutti[nome].get(n, ("", ""))[1]}})
        bl["disaccordi_errore"] = dis
        if agg:
            # largo: tutti gli errori aggiudicati. stretto: solo quelli confermati su una fonte, senza i
            # casi decisi sul solo testo del campione (colonna evidenza). non_determinabile e' a parte.
            righe_b = {n: agg[(blocco, n)] for n in range(1, 201) if (blocco, n) in agg}
            largo = [n for n, r in righe_b.items() if r["esito_finale"] in ERRORE]
            stretto = [n for n in largo if righe_b[n].get("evidenza") == "fonte"]
            nd = [n for n, r in righe_b.items() if r["esito_finale"] == "non_determinabile"]
            bl["aggiudicato"] = {
                "aggiudicati": len(righe_b),
                "stretto": {"commi": len(stretto), "quota": round(len(stretto) / 200, 4), "wilson95": wilson(len(stretto), 200), "n": stretto},
                "largo": {"commi": len(largo), "quota": round(len(largo) / 200, 4), "wilson95": wilson(len(largo), 200), "n": largo},
                "non_determinabile": nd,
                "per_esito": {e: sum(1 for r in righe_b.values() if r["esito_finale"] == e) for e in sorted({r["esito_finale"] for r in righe_b.values()})},
            }
            # Errori aggiudicati trovati da ciascun lettore (sensibilita') e segnalazioni confermate (precisione).
            vett_e = {nome: vettore(es, "errore") for nome, es in tutti.items()}
            bl["aggiudicato"]["per_lettore"] = {}
            for nome, v in vett_e.items():
                segn = [n for n in range(1, 201) if v[n - 1]]
                giusti = [n for n in segn if n in largo]
                bl["aggiudicato"]["per_lettore"][nome] = {
                    "segnalati": len(segn), "confermati": len(giusti),
                    "trovati_su_largo": f"{len(giusti)}/{len(largo)}",
                    "trovati_su_stretto": f"{len([n for n in segn if n in stretto])}/{len(stretto)}",
                }
        ris["blocchi"][blocco] = bl

    # 3. Stima con il metodo pubblicato, copiato da scripts/copertura.py (Stato) e scripts/scrivi_risultati.py
    # (Regioni), con z = 1,96 come in quegli script. Prima riproduce i numeri pubblicati con 11/200 e 12/200.
    rg_c = rg["confronto"]

    def wilson_raw(k, n, z=1.96):
        p = k / n
        d = 1 + z * z / n
        c = (p + z * z / (2 * n)) / d
        h = z * sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
        return c - h, c + h

    def stima_stato(k):
        n_cons, n_orig = 52541, 64207          # scripts/copertura.py
        lo, hi = wilson_raw(k, 200)
        p = k / 200
        cons = [round(lo * n_cons), round(p * n_cons), round(hi * n_cons)]
        orig = [round(lo * 0.5 * n_orig), round(p * n_orig), round(hi * 1.5 * n_orig)]
        return [cons[i] + orig[i] for i in range(3)]

    def stima_regioni(k):
        # scripts/scrivi_risultati.py: vig = popolazione * 128/200, poi x 24869/20271; Wilson arrotondato a 4 cifre
        # come in risultati/lettura_doppia_regioni.json.
        vig = rg_c["popolazione_commi_con_rinvio"] * 128 / 200
        sc = 24869 / 20271
        lo, hi = (round(x, 4) for x in wilson_raw(k, 200))
        letti = [round(vig * x) for x in (lo, k / 200, hi)]
        return letti, [round(x * sc) for x in letti]

    cop = json.load(open(os.path.join(radice, "risultati/copertura.json"), encoding="utf-8"))["stima"]
    st11 = stima_stato(11)
    rl12, rt12 = stima_regioni(12)
    ris["stima"] = {
        "metodo": "scripts/copertura.py (Stato: 52.541 commi con testo consolidato + 64.207 solo originale, fattore 0,5-1,5 sui secondi) e scripts/scrivi_risultati.py (Regioni: 232.629 x 128/200, poi x 24.869/20.271)",
        "riproduzione": {
            "statale": {"calcolato": st11, "pubblicato": cop["statale_vigente"]},
            "regionale_letti": {"calcolato": rl12, "pubblicato": cop["regionale_vigente_letti"]},
            "regionale_tutti": {"calcolato": rt12, "pubblicato": cop["regionale_vigente_tutti"]},
        },
        "pubblicata": cop["tutto_vigente"],
    }
    if agg:
        for chi in ("stretto", "largo"):
            ks = ris["blocchi"]["stato"]["aggiudicato"][chi]["commi"]
            kr = ris["blocchi"]["regioni"]["aggiudicato"][chi]["commi"]
            s = stima_stato(ks)
            _, r = stima_regioni(kr)
            ris["stima"][chi] = {"k_stato": ks, "k_regioni": kr, "stato": s, "regioni": r, "totale": [s[i] + r[i] for i in range(3)]}
    json.dump(ris, open(os.path.join(base, "misure.json"), "w", encoding="utf-8"), ensure_ascii=False, indent=1)
    print(json.dumps(ris["controlli_riproduzione"], indent=1))


if __name__ == "__main__":
    main()
