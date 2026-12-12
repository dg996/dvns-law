"""Controlla e raccoglie i giudizi del secondo lettore sui candidati (v2, stadio 2).

Uso: python3 -I raccogli_giudizi.py <cartella giudizio> <lettore>

<cartella giudizio> è <lavoro>/giudizio, preparata da prepara_verifica.py. Per ogni lotto G<k> legge
risposte/<lettore>/G<k>.json e controlla: JSON valido {"giudizi": [...]}, un giudizio per ogni voce,
"j" nell'intervallo e non doppio, verdetto tra conferma, riclassifica e respinge, motivo presente per
respinge e riclassifica, esito valido per riclassifica. Un lotto con un controllo fallito finisce in
da_rifare_<lettore>.json. I giudizi validi vanno in giudizi_<lettore>.jsonl con l'id del comma, la lettura
di Opus e l'esito finale (quello di Opus se confermato, il nuovo se riclassificato, ok se respinto).
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from raccogli import CATEGORIE  # noqa: E402

VERDETTI = {"conferma", "riclassifica", "respinge"}


def controlla(lotto, chiavi, risposta):
    try:
        giu = json.loads(risposta)["giudizi"]
    except Exception as e:  # noqa: BLE001
        return None, f"json non valido: {e}"
    n = len(lotto["voci"])
    visti = {}
    for x in giu:
        j = x.get("j")
        if not isinstance(j, int) or not 1 <= j <= n:
            return None, f"j fuori intervallo: {j}"
        if j in visti:
            return None, f"j doppio: {j}"
        ver = str(x.get("verdetto", "")).strip()
        if ver not in VERDETTI:
            return None, f"verdetto sconosciuto in j={j}: {ver}"
        if ver != "conferma" and not str(x.get("motivo", "")).strip():
            return None, f"motivo mancante in j={j}"
        opus = lotto["voci"][j - 1]["lettura_opus"]
        if ver == "riclassifica":
            esito = str(x.get("esito", "")).strip()
            if esito not in CATEGORIE or esito == "ok":
                return None, f"esito non valido in j={j}: {esito}"
        else:
            esito = opus["esito"] if ver == "conferma" else "ok"
        visti[j] = {"id": chiavi[j - 1], "esito_opus": opus["esito"], "citazione": opus["citazione"],
                    "nota_opus": opus["nota"], "verdetto": ver, "esito": esito, "motivo": x.get("motivo", "")}
    mancano = [j for j in range(1, n + 1) if j not in visti]
    if mancano:
        return None, f"voci senza giudizio: {mancano[:10]}"
    return [visti[j] for j in range(1, n + 1)], None


def main():
    cart, lettore = sys.argv[1], sys.argv[2]
    cart_l = os.path.join(cart, "lotti")
    indice = json.load(open(os.path.join(cart_l, "indice.json")))
    righe, rifare, assenti = [], {}, []
    for nome in sorted(indice):
        p = os.path.join(cart, "risposte", lettore, f"{nome}.json")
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
        righe.extend(voci)
    with open(os.path.join(cart, f"giudizi_{lettore}.jsonl"), "w", encoding="utf-8") as f:
        for v in righe:
            f.write(json.dumps(v, ensure_ascii=False) + "\n")
    json.dump(rifare, open(os.path.join(cart, f"da_rifare_{lettore}.json"), "w"), indent=1, ensure_ascii=False)
    conta = {}
    for v in righe:
        k = (v["esito_opus"], v["verdetto"])
        conta[k] = conta.get(k, 0) + 1
    print(f"lotti validi {len(indice) - len(rifare) - len(assenti)}, da rifare {len(rifare)}, non letti {len(assenti)}")
    for (e, ver), c in sorted(conta.items()):
        print(f"{e:18} {ver:12} {c}")
    for nome, e in rifare.items():
        print("da rifare", nome, e)


if __name__ == "__main__":
    main()
