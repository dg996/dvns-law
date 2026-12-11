"""Esiti della lettura completa per le tre regole che Lean certifica (v2, lettura completa).

Uso: python3 -I esiti_completa.py <cartella uscita> <cartella giudizio>

Unisce, senza modelli, i risultati di:
- rinvii (verifica_rinvii_completa.py, prepara_completa.py, giudice_rinvii.py con i lettori qwen122b e mistral):
  un comma è confermato solo se entrambi i giudici decidono errore; se uno solo lo fa, o uno dei due non ha
  risposto, resta da_verificare. Un terzo giudice (gpt-oss-120b) sui casi contesi è stato provato e scartato:
  su un campione letto a mano la maggior parte dei suoi "errore" erano commi modificativi o richiami voluti; scartati e classi senza giudizio (superato_sul_vigente, salvato_da_clausola,
  abroga_essa_stessa) sono non_errore o superato;
- date (verifica_date.py): confermato_vigente e confermato_originale;
- parole ripetute (verifica_ripetute.py): confermato_vigente e confermato_originale;
- rinvii a disposizioni inesistenti (verifica_inesistenti.py, poi filtro_inesistenti.py): solo i casi con
  finale = true in inesistenti/filtrati.jsonl, più comma_assente di verifica_commi_data.py e articolo_assente
  di verifica_elenchi.py; per ogni comma vale il primo rinvio inesistente, con i dati per il teorema in "dati";
- numerazione (verifica_numerazione.py) non entra: nessun salto o doppione ha superato le verifiche
  sul testo completo dell'atto (i candidati sono indici Normattiva incompleti).
- atti citati inesistenti (verifica_atti.py, verifica_atti_2.py): anno_sbagliato e numero_sbagliato.
Ogni comma ha al massimo un esito per categoria. Un comma e una categoria già presenti in
<cartella giudizio>/esiti.jsonl non si ripetono: valgono gli esiti della prima fase.
Scrive <cartella uscita>/esiti.jsonl nello stesso formato di esiti_v2.py e stampa i conteggi.
"""
import json
import os
import sys


def leggi(p):
    return [json.loads(r) for r in open(p, encoding="utf-8") if r.strip()] if os.path.exists(p) else []


def main():
    cart, giud = sys.argv[1:3]
    prima = {(x["id"], x["categoria"]) for x in leggi(os.path.join(giud, "esiti.jsonl"))}
    prima_ids = {x["id"] for x in leggi(os.path.join(giud, "esiti.jsonl"))}
    base = os.path.join(cart, "rinvii")
    ver = {}
    for f in sorted(os.listdir(base)):
        if f.startswith("verifica_") and f.endswith(".jsonl"):
            for x in leggi(os.path.join(base, f)):
                ver[x["id"]] = x
    scart = {x["id"] for x in leggi(os.path.join(base, "scartati.jsonl"))}
    dec = {n: {x["id"]: x["decisione"] for x in leggi(os.path.join(base, f"decisioni_{n}.jsonl"))}
           for n in ("qwen122b", "mistral")}
    out = {}

    def metti(i, stato, cat, cit, dati=None):
        if (i, cat) in prima or (cat == "rinvio_abrogato" and i in prima_ids):
            return
        out[(i, cat)] = {"id": i, "stato": stato, "categoria": cat, "citazione": cit, "lotto": "completa"}
        if dati:
            out[(i, cat)]["dati"] = dati

    for i, x in ver.items():
        cit = (x["fatti"][0]["rinvio"] if x["fatti"] else None)
        if i in scart or x["classe"] == "salvato_da_clausola":
            stato = "non_errore"
        elif x["classe"] == "superato_sul_vigente":
            stato = "superato"
        elif x["classe"] in ("rotto", "abrogante_non_trovato"):
            q, m = dec["qwen122b"].get(i), dec["mistral"].get(i)
            if q == "errore" and m == "errore":
                stato = "confermato"
            elif q in ("storico", "salvato") and m in ("storico", "salvato"):
                stato = "non_errore"
            else:
                stato = "da_verificare"
        else:
            stato = "da_verificare"
        metti(i, stato, "rinvio_abrogato", cit)
    for x in leggi(os.path.join(cart, "date.jsonl")):
        if x["esito"].startswith("confermato"):
            stato = "confermato" if x["esito"] == "confermato_vigente" else "confermato_originale"
            if (x["id"], "errore_data") not in out or out[(x["id"], "errore_data")]["stato"] != "confermato":
                metti(x["id"], stato, "errore_data", x["citazione"])
    for x in leggi(os.path.join(cart, "ripetute.jsonl")):
        if x["esito"].startswith("confermato"):
            stato = "confermato" if x["esito"] == "confermato_vigente" else "confermato_originale"
            if (x["id"], "parola_ripetuta") not in out or out[(x["id"], "parola_ripetuta")]["stato"] != "confermato":
                metti(x["id"], stato, "parola_ripetuta", x["citazione"])
    # commi rimasti dubbi, verificati sul testo alla data dell'atto che cita (verifica_commi_data.py)
    # e articoli citati dentro un elenco (verifica_elenchi.py)
    cin = os.path.join(cart, "inesistenti")
    for f in sorted(os.listdir(cin)) if os.path.isdir(cin) else []:
        if f.startswith("data_") or f.startswith("elenchi_"):
            for x in sorted(leggi(os.path.join(cin, f)), key=lambda x: (x["id"], x["i"])):
                if x.get("esito") == "comma_assente" or x.get("esito2") == "articolo_assente":
                    if (x["id"], "rinvio_inesistente") not in out:
                        dati = {k: x.get(k) for k in ("regola", "codice", "atto", "articolo", "comma", "link", "articoli",
                                                      "commi_versioni")}
                        metti(x["id"], "confermato", "rinvio_inesistente", x["testo"], dati)
    # atti citati che non esistono, con l'atto vero trovato cambiando una cifra (verifica_atti_2.py);
    # se lo stesso comma ha già un errore di data confermato non si conta due volte
    for x in leggi(os.path.join(cart, "atti", "vero.jsonl")):
        if x["esito"] in ("anno_sbagliato", "numero_sbagliato") and (x["id"], "errore_data") not in out \
                and (x["id"], "errore_data") not in prima:
            v = x["vero"]
            dati = {"esito": x["esito"], "data": x["data"], "numero": x["numero"], "data_ufficiale": v["data_ufficiale"],
                    "numero_ufficiale": v["numero"], "titolo_ufficiale": v["titolo"], "link_ufficiale": v["link"]}
            metti(x["id"], "confermato", "atto_inesistente", x["citazione"], dati)
    filtrati = os.path.join(cart, "inesistenti", "filtrati.jsonl")
    for x in sorted(leggi(filtrati) if os.path.exists(filtrati) else [], key=lambda x: (x["id"], x["i"])):
        if x.get("finale") is True and (x["id"], "rinvio_inesistente") not in out:
            dati = {k: x.get(k) for k in ("regola", "codice", "atto", "articolo", "comma", "link", "articoli", "commi_versioni")}
            metti(x["id"], "confermato", "rinvio_inesistente", x["testo"], dati)
    conta = {}
    with open(os.path.join(cart, "esiti.jsonl"), "w", encoding="utf-8") as f:
        for k in sorted(out):
            e = out[k]
            f.write(json.dumps(e, ensure_ascii=False) + "\n")
            conta.setdefault(e["categoria"], {}).setdefault(e["stato"], 0)
            conta[e["categoria"]][e["stato"]] += 1
    for c, s in conta.items():
        print(c, dict(sorted(s.items(), key=lambda kv: -kv[1])))


if __name__ == "__main__":
    main()
