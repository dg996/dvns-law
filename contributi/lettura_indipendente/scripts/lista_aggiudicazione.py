"""Lista dei commi da aggiudicare (issue #2).

Un comma entra nella lista se almeno uno dei sei lettori (le due letture originali e i quattro modelli)
lo segna come errore secondo campione/istruzioni_lettore.md o come da_verificare. Per ogni comma la lista
riporta il testo, il link e gli esiti e le note di tutti i lettori.

Uso: python3 lista_aggiudicazione.py <radice del repository> <uscita.md>
Usa le funzioni di lettura di misura.py e legge campione/ e le risposte in risposte/.
"""
import json
import os
import sys

ERRORE = {"rinvio_abrogato", "rinvio_sbagliato", "errore_data", "refuso", "numerazione"}


def main():
    radice, uscita = sys.argv[1], sys.argv[2]
    base = os.path.join(radice, "contributi/lettura_indipendente")
    sys.path.insert(0, os.path.join(base, "scripts"))
    import misura  # noqa: E402  (stesse regole di lettura dei file)

    L, _, rg = misura.originali(radice)
    e1, e2 = set(rg["confronto"]["lettura1"]), set(rg["confronto"]["lettura2"])
    camp = {
        "stato": {c["n"]: c for c in json.load(open(os.path.join(radice, "campione/stato_200.json"), encoding="utf-8"))},
        "regioni": {c["n"]: c for c in json.load(open(os.path.join(radice, "campione/regioni_200.json"), encoding="utf-8"))},
    }
    righe = ["# Commi da aggiudicare", ""]
    totale = 0
    for blocco in ("stato", "regioni"):
        lettori = {}
        for nome in ("lettura1", "lettura2"):
            es = {n: (misura.canonico(v), nt) for n, (v, nt) in L[blocco][nome].items()}
            if blocco == "regioni":
                ins = e1 if nome == "lettura1" else e2
                es = {n: (v if n in ins or v == "da_verificare" else "ok_non_errore:" + v, nt) for n, (v, nt) in es.items()}
            lettori[nome] = es
        for l in misura.LETTORI:
            lettori[l] = misura.risposte(base, l, blocco)
        lista = [n for n in range(1, 201)
                 if any(lettori[x].get(n, ("ok", ""))[0] in ERRORE | {"da_verificare"} for x in lettori)]
        totale += len(lista)
        righe += [f"## {blocco}: {len(lista)} commi", ""]
        for n in lista:
            c = camp[blocco][n]
            testo = c.get("testo_completo") or c.get("testo_esteso") or c.get("testo_mostrato")
            link = c.get("link_normattiva") or c.get("link")
            righe += [f"### {blocco} n={n} — {c['atto']}, art. {c['articolo']}, comma {c['comma']}", f"{link}", "",
                      f"> {testo}", ""]
            if blocco == "stato" and c.get("rinvii_nel_testo"):
                righe.append("Rinvii: " + " | ".join(c["rinvii_nel_testo"]))
            if blocco == "regioni" and c.get("fatti_mostrati_al_lettore"):
                righe.append("Fatti: " + " | ".join(c["fatti_mostrati_al_lettore"]))
            for x in lettori:
                v, nt = lettori[x].get(n, ("(manca)", ""))
                righe.append(f"- {x}: `{v}` {nt}")
            righe.append("")
    open(uscita, "w", encoding="utf-8").write("\n".join(righe) + "\n")
    print(totale)


if __name__ == "__main__":
    main()
