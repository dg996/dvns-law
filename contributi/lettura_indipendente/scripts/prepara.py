"""Prepara i prompt per la seconda lettura del campione con quattro modelli (issue #2).

Ogni lettore riceve i commi di campione/ in un ordine casuale suo (seme fisso, scritto qui sotto),
divisi in blocchi di BATCH commi, con le istruzioni di campione/istruzioni_lettore.md cosi' come sono
e una nota sulle condizioni della lettura (nessuno strumento, nessuna rete).

Uso: python3 prepara.py <cartella campione> <cartella di lavoro>
Scrive <lavoro>/<lettore>/<blocco>_<k>.prompt.txt e <lavoro>/ordine.json.
"""
import json
import os
import random
import sys

LETTORI = {"astra": 101, "glm54": 202, "grok47": 303, "neon": 404}
# 50 commi per messaggio. GLM 5.4 ha superato il limite di token in uscita su tre blocchi statali da 50:
# quei blocchi sono stati rifatti da 25 (DVNS_BATCH=25, stesso seme e stesso ordine), vedi il report.
BATCH = int(os.environ.get("DVNS_BATCH", "50"))

CONDIZIONI = """
## Condizioni di questa lettura

- Hai solo il testo di questo messaggio. Non hai accesso a internet, a file o a strumenti: non provare a usarli.
- Non puoi aprire Normattiva o le fonti regionali. Giudica dal testo del comma, dai dati accanto al testo e da ciò che sai.
- Non poter aprire la fonte non basta per `da_verificare`. Usa `da_verificare` solo per un sospetto concreto su un rinvio preciso (per esempio: sai o hai motivo di credere che l'atto o l'articolo citato sia stato abrogato o sostituito), e scrivi nella nota quale rinvio e perché. Se non hai motivi concreti di dubbio, il comma è `ok`. Ogni segnalazione verrà poi controllata sulla fonte ufficiale.
- Scrivi le note in italiano.
- Data di riferimento: 8 dicembre 2026.
- Rispondi SOLO con il file TSV, senza altro testo prima o dopo e senza blocchi di codice: intestazione `n\tesito\tnota`, poi UNA riga per OGNI comma di questo messaggio, anche per quelli `ok` (con nota vuota o breve). I numeri `n` sono quelli scritti accanto a ogni comma.
- Separa le colonne con un carattere di tabulazione. Non usare tabulazioni o a capo dentro la nota.
"""


def riga_stato(c):
    out = [f"### n={c['n']} (comma statale)",
           f"Atto: {c['atto']} — {c['titolo_atto']}",
           f"Articolo {c['articolo']}, comma {c['comma']}",
           f"Testo: {c['testo_completo']}"]
    if c.get("rinvii_nel_testo"):
        out.append("Rinvii riconosciuti dal programma: " + " | ".join(c["rinvii_nel_testo"]))
    rub = [r for r in c.get("rubriche_articoli_citati") or [] if r]
    if rub:
        out.append("Rubriche degli articoli citati (possono contenere sbagli dei dati): " + " | ".join(rub))
    return "\n".join(out)


def riga_regione(c):
    testo = c.get("testo_esteso") or c["testo_mostrato"]
    out = [f"### n={c['n']} (comma regionale, {c['ente']})",
           f"Atto: {c['atto']}, data {c['data_atto']}; tipo di testo: {c['tipo_testo']}; stato dichiarato dalla fonte: {c['stato_dichiarato_dalla_fonte']}",
           f"Articolo {c['articolo']}, comma {c['comma']}",
           f"Testo: {testo}"]
    fatti = c.get("fatti_mostrati_al_lettore") or []
    if fatti:
        out.append("Fatti sugli atti citati: " + " | ".join(fatti))
    return "\n".join(out)


def main():
    camp, lavoro = sys.argv[1], sys.argv[2]
    istruzioni = open(os.path.join(camp, "istruzioni_lettore.md"), encoding="utf-8").read()
    blocchi = {
        "stato": (json.load(open(os.path.join(camp, "stato_200.json"), encoding="utf-8")), riga_stato),
        "regioni": (json.load(open(os.path.join(camp, "regioni_200.json"), encoding="utf-8")), riga_regione),
    }
    ordine = {}
    for lettore, seme in LETTORI.items():
        rng = random.Random(seme)
        os.makedirs(os.path.join(lavoro, lettore), exist_ok=True)
        ordine[lettore] = {"seme": seme}
        for nome, (commi, fmt) in blocchi.items():
            ns = [c["n"] for c in commi]
            rng.shuffle(ns)
            ordine[lettore][nome] = ns
            per_n = {c["n"]: c for c in commi}
            for k in range(0, len(ns), BATCH):
                parte = ns[k:k + BATCH]
                corpo = "\n\n".join(fmt(per_n[n]) for n in parte)
                testa = (f"Sei un lettore del campione di commi di DVNS Law. Blocco: commi {'statali' if nome == 'stato' else 'regionali'}, "
                         f"{len(parte)} commi in questo messaggio.\n\n")
                prompt = testa + istruzioni + "\n" + CONDIZIONI + "\n## Commi da leggere\n\n" + corpo + "\n"
                with open(os.path.join(lavoro, lettore, f"{nome}_{k // BATCH + 1}.prompt.txt"), "w", encoding="utf-8") as f:
                    f.write(prompt)
    json.dump(ordine, open(os.path.join(lavoro, "ordine.json"), "w"), indent=1)


if __name__ == "__main__":
    main()
