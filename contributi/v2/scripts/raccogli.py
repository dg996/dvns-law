"""Controlla e raccoglie le risposte dei lettori (v2, stadio 1).

Uso: python3 -I raccogli.py <cartella lavoro> <lettore>

Per ogni lotto in <lavoro>/lotti legge <lavoro>/risposte/<lettore>/<nome>.json e controlla:
- JSON valido nella forma {"risultati": [{"i", "esito", "citazione", "nota"}]};
- una voce per ogni comma del lotto, nessun "i" doppio o fuori intervallo;
- esito tra le categorie della rubrica;
- per ogni esito diverso da ok, citazione presente nel testo del comma (spazi normalizzati).
Un lotto con un controllo fallito non entra nei risultati e finisce in <lavoro>/da_rifare_<lettore>.json.
I lotti validi vanno in <lavoro>/risultati_<lettore>.jsonl, una riga per comma con l'id del file dei commi.
"""
import json
import os
import re
import sys

CATEGORIE = {"ok", "rinvio_abrogato", "superato_salvato", "rinvio_sbagliato", "errore_data", "refuso",
             "numerazione", "contraddizione", "obsolescenza", "errore_banca_dati", "da_verificare"}


def norm(s):
    return re.sub(r"\s+", " ", s or "").strip()


def controlla(lotto, chiavi, risposta):
    try:
        ris = json.loads(risposta)["risultati"]
    except Exception as e:  # noqa: BLE001
        return None, f"json non valido: {e}"
    n = len(lotto["commi"])
    visti = {}
    for x in ris:
        i = x.get("i")
        if not isinstance(i, int) or not 1 <= i <= n:
            return None, f"i fuori intervallo: {i}"
        if i in visti:
            return None, f"i doppio: {i}"
        esito = str(x.get("esito", "")).strip()
        if esito not in CATEGORIE:
            return None, f"esito sconosciuto in i={i}: {esito}"
        if esito != "ok":
            cit = norm(x.get("citazione"))
            if not cit or cit not in norm(lotto["commi"][i - 1]["testo"]):
                return None, f"citazione non trovata nel testo in i={i}"
        visti[i] = {"id": chiavi[i - 1], "esito": esito, "citazione": x.get("citazione", ""), "nota": x.get("nota", "")}
    mancano = [i for i in range(1, n + 1) if i not in visti]
    if mancano:
        return None, f"commi senza risposta: {mancano[:10]}"
    return [visti[i] for i in range(1, n + 1)], None


def main():
    lavoro, lettore = sys.argv[1], sys.argv[2]
    cart_l = os.path.join(lavoro, "lotti")
    cart_r = os.path.join(lavoro, "risposte", lettore)
    indice = json.load(open(os.path.join(cart_l, "indice.json")))
    righe, rifare, assenti = [], {}, []
    for nome in sorted(indice):
        p = os.path.join(cart_r, f"{nome}.json")
        if not os.path.exists(p):
            assenti.append(nome)
            continue
        lotto = json.load(open(os.path.join(cart_l, f"{nome}.json"), encoding="utf-8"))
        chiavi = json.load(open(os.path.join(cart_l, f"{nome}.chiavi.json")))
        voci, errore = controlla(lotto, chiavi, open(p, encoding="utf-8").read())
        if errore:
            rifare[nome] = errore
            continue
        for v in voci:
            v["lotto"] = nome
            v["versione"] = indice[nome]["versione"]
        righe.extend(voci)
    with open(os.path.join(lavoro, f"risultati_{lettore}.jsonl"), "w", encoding="utf-8") as f:
        for v in righe:
            f.write(json.dumps(v, ensure_ascii=False) + "\n")
    json.dump(rifare, open(os.path.join(lavoro, f"da_rifare_{lettore}.json"), "w"), indent=1, ensure_ascii=False)
    conta = {}
    for v in righe:
        conta[v["esito"]] = conta.get(v["esito"], 0) + 1
    print(f"lotti validi {len(indice) - len(rifare) - len(assenti)}, da rifare {len(rifare)}, non letti {len(assenti)}")
    print(f"commi raccolti {len(righe)}: {dict(sorted(conta.items(), key=lambda kv: -kv[1]))}")
    for nome, e in rifare.items():
        print("da rifare", nome, e)


if __name__ == "__main__":
    main()
