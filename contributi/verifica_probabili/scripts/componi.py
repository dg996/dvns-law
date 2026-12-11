"""Unisce i controlli in un CSV con una riga per ognuno dei 604 errori probabili (issue #3).

Ingressi, nella cartella contributi/verifica_probabili/:
- controlli/testo_citante.csv   (verifica.py: frase e rinvio nell'articolo vigente)
- controlli/norma_citata.csv    (verifica_bersagli.py: la norma citata è abrogata, o la disposizione citata manca)
- controlli/comma.csv           (verifica_comma.py: lo stesso confronto sul solo comma indicato)
- lettura_manuale.tsv           (letture a mano; la colonna clausola_modifica è decisa da chi legge)
- lettura_parole.tsv            (lettura caso per caso delle parole ripetute confermate)
e contributi/termini_scaduti/lettura_termini.tsv (i termini scaduti letti da quattro modelli, aggiudica.py).

esito: la lettura a mano, se c'è; altrimenti verifica.py.

proposta:
- certo: esito confermato e tutti i controlli che valgono per la categoria passati (vedi proposta_per);
- superato: esito non_confermato, l'errore registrato non è più nel testo vigente;
- probabile: tutto il resto; la colonna motivo_proposta dice perché.

Lo script si ferma se una riga non confermata da verifica.py, o confermata ma senza passare il controllo per
comma, non ha una lettura a mano: una riga così non deve finire in «certo» o «superato» per caso.

Uso: python3 componi.py <radice repository>
"""
import csv
import json
import os
import re
import sys

COMMA_OK = {"confermato_comma", "solo_articolo"}


def leggi(percorso, sep=","):
    with open(percorso, encoding="utf-8") as f:
        return {r["id"]: r for r in csv.DictReader(f, delimiter=sep)}


def proposta_per(e, esito, norma, comma, mano, parole=None, termini=None):
    """(proposta, motivo_proposta) per un errore."""
    cat = e["categoria"]
    if esito == "non_confermato":
        return "superato", "l'errore registrato non è più nel testo vigente"
    if esito != "confermato":
        return "probabile", "non conclusivo"
    if cat == "rinvio_che_si_rompera_il_2027":
        return "probabile", "classe da tenere «probabile», come detto in #3; questa verifica controlla solo la frase"
    if cat == "termine_scaduto_alla_pubblicazione":
        # Classe a precisione bassa (CONTRIBUTING.md): «certo» solo caso per caso. Decide la lettura dei quattro
        # modelli in contributi/termini_scaduti/lettura_termini.tsv; aggiudica.py scrive «errore» solo se i
        # quattro sono d'accordo e la data del termine precede quella della Gazzetta, oppure per un caso
        # discorde deciso con il testo precedente (controlli/testo_precedente.tsv). leggi_termini lo ricontrolla.
        caso = (termini or {}).get("esito_caso")
        if caso == "errore" and ((termini or {}).get("controllo") or "").strip():
            return "certo", ("termine già scaduto alla pubblicazione: letture discordi, deciso con il testo precedente "
                             "su Normattiva (lettura_termini.tsv, colonna controllo)")
        if caso == "errore":
            return "certo", "termine già scaduto alla pubblicazione, letto caso per caso da quattro modelli (lettura_termini.tsv)"
        if caso:
            return "probabile", f"lettura caso per caso: {caso} (lettura_termini.tsv)"
        return "probabile", "frase confermata; le date non sono ricontrollate (classe da decidere caso per caso)"
    if cat == "rinvio_a_disposizione_inesistente":
        if norma.get("esito_bersaglio") == "inesistente":
            return "certo", "frase confermata; il comma citato non è sulla pagina della norma citata"
        return "probabile", "la pagina della norma citata non dimostra che la disposizione manca"
    if cat == "rinvio_a_norma_abrogata":
        if not (norma.get("esito_bersaglio") == "abrogato" and norma.get("nota_coincide") == "si"):
            return "probabile", f"norma citata: {norma.get('esito_bersaglio', 'non controllata')}"
        if (mano or comma).get("clausola_modifica") == "si":
            return "probabile", "il rinvio sta in una clausola che modifica la norma citata (domanda 1 del report)"
        if comma.get("esito_comma") in ("altrove", "comma_abrogato", "comma_non_trovato"):
            return "probabile", "frase e rinvio in un comma diverso da quello indicato in dove (domanda 2 del report)"
        return "certo", "frase e rinvio nel testo vigente; nota di abrogazione sulla pagina della norma citata"
    if cat == "parola_ripetuta":
        # CONTRIBUTING.md: le classi a precisione bassa passano a «certo» solo caso per caso. Un confronto di
        # stringhe non distingue un refuso da un'intestazione di tabella appiattita (E00864, E00870, E00880):
        # decide la lettura caso per caso in lettura_parole.tsv.
        caso = (parole or {}).get("esito_caso")
        if caso == "refuso_nel_testo":
            return "certo", "parola ripetuta nel testo normativo vigente, letta caso per caso (lettura_parole.tsv)"
        if caso:
            return "probabile", f"lettura caso per caso: {caso} (lettura_parole.tsv)"
        return "probabile", "parola ripetuta nel testo vigente; manca la lettura caso per caso (CONTRIBUTING.md)"
    return "probabile", "categoria senza regola"


def leggi_termini(percorso, per_id):
    """lettura_termini.tsv, controllata: id unici, esito_caso ammesso, solo termini scaduti «probabili»."""
    with open(percorso, encoding="utf-8") as f:
        righe = list(csv.DictReader(f, delimiter="\t"))
    ids = [r["id"] for r in righe]
    doppi = sorted({i for i in ids if ids.count(i) > 1})
    if doppi:
        sys.exit(f"id ripetuti in lettura_termini.tsv: {', '.join(doppi)}")
    for r in righe:
        if r["esito_caso"] not in {"errore", "non_errore", "discorde", "reiterazione_possibile"}:
            sys.exit(f"{r['id']}: esito_caso {r['esito_caso']!r} non ammesso in lettura_termini.tsv")
        if per_id.get(r["id"], {}).get("categoria") != "termine_scaduto_alla_pubblicazione":
            sys.exit(f"{r['id']}: in lettura_termini.tsv ma non è un termine scaduto «probabile»")
        # «certo» solo con le prove: quattro letture «errore» o il controllo sul testo precedente, e il termine
        # (AAAA-MM-GG) prima della Gazzetta. Una riga scritta a mano senza queste colonne si ferma qui.
        if r["esito_caso"] == "errore":
            quattro = all(r.get(f"verdetto_{x}") == "errore" for x in ("astra", "glm54", "grok47", "neon"))
            controllo = (r.get("controllo") or "").strip()
            date = [r.get("termine") or "", r.get("pubblicazione") or ""]
            if not (quattro or controllo) or not all(re.fullmatch(r"\d{4}-\d{2}-\d{2}", d) for d in date) \
                    or not date[0] < date[1]:
                sys.exit(f"{r['id']}: esito_caso errore senza quattro letture «errore» o controllo, o con date "
                         "non valide, in lettura_termini.tsv")
    return {r["id"]: r for r in righe}


def main():
    radice = sys.argv[1]
    base = os.path.join(radice, "contributi/verifica_probabili")
    errori = [e for e in json.load(open(os.path.join(radice, "risultati/errori.json"), encoding="utf-8"))
              if e.get("grado") == "probabile"]
    testo = leggi(os.path.join(base, "controlli/testo_citante.csv"))
    norma = leggi(os.path.join(base, "controlli/norma_citata.csv"))
    comma = leggi(os.path.join(base, "controlli/comma.csv"))
    mano = leggi(os.path.join(base, "lettura_manuale.tsv"), sep="\t")
    percorso_parole = os.path.join(base, "lettura_parole.tsv")
    with open(percorso_parole, encoding="utf-8") as f:
        ids_parole = [r["id"] for r in csv.DictReader(f, delimiter="\t")]
    doppi = sorted({i for i in ids_parole if ids_parole.count(i) > 1})
    if doppi:
        sys.exit(f"id ripetuti in lettura_parole.tsv: {', '.join(doppi)}")
    parole = leggi(percorso_parole, sep="\t")
    ammessi = {"refuso_nel_testo", "tabella", "testo_guasto", "preambolo", "ocr"}
    per_id = {e["id"]: e for e in errori}
    termini = leggi_termini(os.path.join(radice, "contributi/termini_scaduti/lettura_termini.tsv"), per_id)
    for k, p in parole.items():
        if p["esito_caso"] not in ammessi:
            sys.exit(f"{k}: esito_caso {p['esito_caso']!r} non ammesso in lettura_parole.tsv")
        if per_id.get(k, {}).get("categoria") != "parola_ripetuta":
            sys.exit(f"{k}: in lettura_parole.tsv ma non è una parola ripetuta «probabile»")
    righe = []
    for e in errori:
        t, m, c = testo[e["id"]], mano.get(e["id"]), comma.get(e["id"], {})
        if t["esito"] == "confermato" and not m and c.get("esito_comma") not in COMMA_OK:
            sys.exit(f"{e['id']}: controllo per comma {c.get('esito_comma')!r} senza lettura a mano")
        if t["esito"] != "confermato" and not m:
            sys.exit(f"{e['id']}: esito automatico {t['esito']!r} senza lettura a mano")
        esito = m["esito_manuale"] if m else t["esito"]
        if e["categoria"] == "parola_ripetuta" and esito == "confermato" and e["id"] not in parole:
            sys.exit(f"{e['id']}: parola ripetuta confermata senza riga in lettura_parole.tsv")
        if e["categoria"] == "termine_scaduto_alla_pubblicazione" and esito == "confermato" and e["id"] not in termini:
            sys.exit(f"{e['id']}: termine scaduto confermato senza riga in lettura_termini.tsv")
        proposta, motivo_proposta = proposta_per(e, esito, norma.get(e["id"], {}), c, m, parole.get(e["id"]),
                                                 termini.get(e["id"]))
        righe.append({
            "id": e["id"], "categoria": e["categoria"], "testo_citante": t["testo_citante"],
            "link_controllato": re.sub(r"\s+", " | ", m["link_controllato"].strip()) if m else t["link_citante"],
            "data_controllo": t["data_controllo"][:10],
            "verifica": "lettura_manuale" if m else "online",
            "esito": esito,
            "esito_automatico": t["esito"],
            "esito_comma": c.get("esito_comma", ""),
            "norma_citata": norma.get(e["id"], {}).get("esito_bersaglio", ""),
            "proposta": proposta,
            "motivo_proposta": motivo_proposta,
            "estratto": m["estratto"] if m else (c.get("estratto_comma") or t["estratto"]),
            "motivo": m["motivo"] if m else t["ragione"],
        })
    with open(os.path.join(base, "verifica.csv"), "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(righe[0]))
        w.writeheader()
        w.writerows(righe)
    conta = {}
    for r in righe:
        k = (r["categoria"], r["esito"], r["proposta"])
        conta[k] = conta.get(k, 0) + 1
    for k in sorted(conta):
        print(*k, conta[k], sep="\t")
    for p in ("certo", "probabile", "superato"):
        print(p, sum(r["proposta"] == p for r in righe))


if __name__ == "__main__":
    main()
