"""Mette insieme le quattro letture dei termini scaduti e scrive lettura_termini.tsv (issue #3).

Per ogni caso:
- errore: i quattro lettori dicono `errore` e la data del termine segnalata precede la data della Gazzetta
  letta sulla pagina Normattiva;
- non_errore: i quattro lettori dicono `non_errore`;
- discorde: tutti gli altri casi (verdetti diversi, o almeno un `non_decidibile`);
- reiterazione_possibile: un caso «errore» di un decreto-legge che riprende un decreto-legge decaduto,
  pubblicato prima del termine (file controlli/reiterazione.tsv). Normattiva non mostra il testo dei decreti
  decaduti: la frase poteva essere già lì quando il termine non era ancora passato.

Un caso «discorde» per il testo precedente mancante si decide con quel testo, letto su Normattiva (file
controlli/testo_precedente.tsv, colonne esito e nota): la nota va nella colonna controllo. Il file non può
cambiare un caso su cui i quattro lettori sono d'accordo.

Due colonne di fatto, che non cambiano l'esito: data_atto (la prima data nel titolo dell'atto) e gruppo:
- termine_prima_dell_atto: il termine precede anche la data dell'atto;
- termine_tra_atto_e_gazzetta: l'atto è anteriore al termine, la Gazzetta è successiva.

Una risposta mancante, una riga con un numero sconosciuto o ripetuto, un valore fuori elenco: lo script si
ferma e dice dove. Nessun caso si decide con meno di quattro letture valide.

Uso: python3 aggiudica.py <cartella di lavoro> <cartella risposte> <uscita.tsv> [reiterazione.tsv [testo_precedente.tsv]]
"""
import csv
import glob
import json
import os
import re
import sys

MESI = {m: i for i, m in enumerate(("gennaio", "febbraio", "marzo", "aprile", "maggio", "giugno", "luglio",
                                    "agosto", "settembre", "ottobre", "novembre", "dicembre"), 1)}


def data_atto(titolo):
    """La prima data «7 febbraio 2006» del titolo, in AAAA-MM-GG; "" se manca."""
    m = re.search(r"\b(\d{1,2})\s+(" + "|".join(MESI) + r")\s+(\d{4})", titolo, re.I)
    return f"{m.group(3)}-{MESI[m.group(2).lower()]:02d}-{int(m.group(1)):02d}" if m else ""


def gruppo(termine, atto):
    if not atto:
        return ""
    return "termine_prima_dell_atto" if termine < atto else "termine_tra_atto_e_gazzetta"

LETTORI = ("astra", "glm54", "grok47", "neon")
COLONNE = ["n", "termine", "pubblicazione", "obbligo_futuro", "origine", "verdetto", "citazione", "nota"]
VALORI = {
    "obbligo_futuro": {"si", "no"},
    "origine": {"questo_atto", "decreto_convertito", "modifica_successiva", "non_visibile"},
    "verdetto": {"errore", "non_errore", "non_decidibile"},
}


def leggi_risposta(percorso):
    with open(percorso, encoding="utf-8") as f:
        righe = [r.rstrip("\n") for r in f if r.strip()]
    # Alcune CLI aggiungono un blocco di codice nonostante le istruzioni: si toglie solo quello.
    righe = [r for r in righe if not r.startswith("```")]
    if not righe or righe[0].split("\t") != COLONNE:
        sys.exit(f"{percorso}: intestazione diversa da {'/'.join(COLONNE)}")
    out = []
    for i, r in enumerate(righe[1:], 2):
        campi = r.split("\t")
        if len(campi) != len(COLONNE):
            sys.exit(f"{percorso}:{i}: {len(campi)} colonne invece di {len(COLONNE)}")
        d = dict(zip(COLONNE, (c.strip() for c in campi)))
        for k, ammessi in VALORI.items():
            if d[k] not in ammessi:
                sys.exit(f"{percorso}:{i}: {k} = {d[k]!r} non ammesso")
        out.append(d)
    return out


def leggi_reiterazione(percorso, casi):
    """{id: riga} dei decreti-legge reiterati; si ferma se un id non è un caso o se il decreto precedente non
    è anteriore al termine (allora la reiterazione non cambierebbe nulla)."""
    out = {}
    with open(percorso, encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            i = r["id"]
            if i not in casi or i in out:
                sys.exit(f"{percorso}: {i} sconosciuto o ripetuto")
            if not r["gu_precedente"] < casi[i]["termine_segnalato"]:
                sys.exit(f"{percorso}: {i}: il decreto precedente ({r['gu_precedente']}) non precede il termine")
            out[i] = r
    return out


def leggi_precedente(percorso, casi):
    """{id: riga} dei casi decisi con il testo precedente; esito solo errore o non_errore."""
    out = {}
    with open(percorso, encoding="utf-8") as f:
        for r in csv.DictReader(f, delimiter="\t"):
            i = r["id"]
            if i not in casi or i in out:
                sys.exit(f"{percorso}: {i} sconosciuto o ripetuto")
            if r["esito"] not in {"errore", "non_errore"} or not r["nota"].strip():
                sys.exit(f"{percorso}: {i}: esito {r['esito']!r} non ammesso o nota vuota")
            if r["esito"] == "errore" and not casi[i]["termine_segnalato"] < casi[i]["data_gu"]:
                sys.exit(f"{percorso}: {i}: errore, ma il termine non precede la Gazzetta")
            out[i] = r
    return out


def main():
    lavoro, risposte, uscita = sys.argv[1:4]
    with open(os.path.join(lavoro, "ordine.json"), encoding="utf-8") as f:
        dati = json.load(f)
    casi, ordine = dati["casi"], dati["ordine"]
    reiterati = leggi_reiterazione(sys.argv[4], casi) if len(sys.argv) > 4 else {}
    precedente = leggi_precedente(sys.argv[5], casi) if len(sys.argv) > 5 else {}
    letture = {i: {} for i in casi}
    for lettore in LETTORI:
        file = sorted(glob.glob(os.path.join(risposte, lettore, "*.tsv")))
        if not file:
            sys.exit(f"{lettore}: nessuna risposta in {risposte}/{lettore}")
        visti = set()
        for p in file:
            for d in leggi_risposta(p):
                if d["n"] not in ordine[lettore]:
                    sys.exit(f"{p}: n={d['n']} non è un caso di {lettore}")
                if d["n"] in visti:
                    sys.exit(f"{p}: n={d['n']} ripetuto")
                visti.add(d["n"])
                letture[ordine[lettore][d["n"]]][lettore] = d
        mancano = sorted(set(ordine[lettore]) - visti, key=int)
        if mancano:
            sys.exit(f"{lettore}: nessuna risposta per n={','.join(mancano)}")

    campi = ["id", "termine", "data_atto", "pubblicazione", "gruppo", "esito_caso"] + [f"verdetto_{x}" for x in LETTORI] + \
        [f"origine_{x}" for x in LETTORI] + ["link_controllato", "frase", "controllo", "note_lettori"]
    righe = []
    for i in sorted(casi):
        c, l = casi[i], letture[i]
        verdetti = [l[x]["verdetto"] for x in LETTORI]
        if set(verdetti) == {"errore"} and c["termine_segnalato"] < c["data_gu"]:
            esito = "reiterazione_possibile" if i in reiterati else "errore"
        elif set(verdetti) == {"non_errore"}:
            esito = "non_errore"
        else:
            esito = "discorde"
        controllo = ""
        if i in precedente:
            if esito != "discorde":
                sys.exit(f"{i}: testo_precedente.tsv non può cambiare un caso {esito}")
            esito, controllo = precedente[i]["esito"], precedente[i]["nota"]
        note = " | ".join(f"{x}: {l[x]['nota']} «{l[x]['citazione']}»" for x in LETTORI)
        atto = data_atto(c["atto"])
        righe.append({"id": i, "termine": c["termine_segnalato"], "data_atto": atto, "pubblicazione": c["data_gu"],
                      "gruppo": gruppo(c["termine_segnalato"], atto),
                      "esito_caso": esito, **{f"verdetto_{x}": l[x]["verdetto"] for x in LETTORI},
                      **{f"origine_{x}": l[x]["origine"] for x in LETTORI},
                      "link_controllato": c["link"], "frase": c["frase"], "controllo": controllo,
                      "note_lettori": note})
    with open(uscita, "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=campi, delimiter="\t", lineterminator="\n")
        w.writeheader()
        w.writerows(righe)
    conta = {}
    for r in righe:
        conta[r["esito_caso"]] = conta.get(r["esito_caso"], 0) + 1
    print(" ".join(f"{k} {v}" for k, v in sorted(conta.items())))


if __name__ == "__main__":
    main()
