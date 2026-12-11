"""Giudizio dei candidati con un modello servito da Regolo (v2, stadio 2).

Uso: python3 -I giudice_regolo.py <cartella giudizio> <modello> <lettore> [G000 G001 ...]

<cartella giudizio> è <lavoro>/giudizio, preparata da prepara_verifica.py. Per ogni lotto G<k> manda le
voci al modello a pezzi di PEZZO voci, con le stesse istruzioni del giudice in istruzioni_giudice.md, e
scrive risposte/<lettore>/G<k>.json nella forma che raccogli_giudizi.py controlla. Le risposte grezze di
ogni pezzo, con i token usati, restano in grezze/<lettore>/: il lavoro riprende dai pezzi già fatti.
Un pezzo con JSON non valido o incompleto si riprova; se fallisce ancora si divide a metà.
Variabili: EXTRA (JSON aggiunto alla richiesta, per esempio il livello di ragionamento), MAXTOK, PEZZO.
La chiave non passa da qui: la aggiunge il proxy di rete dell'ambiente.
"""
import json
import os
import sys
import time
import urllib.request

URL = "https://api.regolo.ai/v1/chat/completions"
PEZZO = int(os.environ.get("PEZZO", "10"))
MAXTOK = int(os.environ.get("MAXTOK", "16000"))
VERDETTI = {"conferma", "riclassifica", "respinge"}

GIUDICE = """Sei il secondo lettore in un controllo su testi normativi italiani. Un primo lettore ha segnalato un
possibile difetto in ciascuno dei commi che ricevi. Il tuo compito è provare a smentirlo.

Categorie e regole usate dal primo lettore:
{RUBRICA}

Ogni voce che ricevi ha il testo del comma, i rinvii con l'esito di un controllo automatico e, in "lettura_opus",
la categoria proposta dal primo lettore con citazione e nota. Per ogni voce decidi, usando solo ciò che è scritto:
- "conferma": il difetto c'è, la citazione lo mostra e la categoria è giusta.
- "riclassifica": il difetto c'è ma la categoria giusta è un'altra; indica quale in "esito".
- "respinge": il difetto non c'è, oppure il testo è corretto (per esempio una regola transitoria voluta, un comma
  che abroga o modifica la norma citata, una forma italiana accettabile, una convenzione della banca dati come gli
  apostrofi al posto degli accenti), oppure è un difetto della trascrizione e non della norma.
  Nel dubbio fondato che solo il testo ufficiale può sciogliere usa "riclassifica" con esito "da_verificare".
Sui rinvii a norme abrogate sii severo: senza un motivo nel testo per escludere una clausola di salvezza o un
rinvio storico voluto, non confermare: riclassifica come "da_verificare".

Rispondi solo con JSON, senza altro testo:
{{"giudizi":[{{"j":1,"verdetto":"conferma"}},{{"j":2,"verdetto":"respinge","motivo":"..."}},{{"j":3,"verdetto":"riclassifica","esito":"refuso","motivo":"..."}}]}}
Una voce per ogni voce ricevuta, con lo stesso "j". "motivo" è obbligatorio per respinge e riclassifica."""


def chiama(modello, sistema, voci):
    corpo = {"model": modello, "temperature": 0, "max_tokens": MAXTOK,
             "messages": [{"role": "system", "content": sistema},
                          {"role": "user", "content": json.dumps({"voci": voci}, ensure_ascii=False)}]}
    corpo.update(json.loads(os.environ.get("EXTRA", "{}")))
    req = urllib.request.Request(URL, data=json.dumps(corpo).encode(), method="POST",
                                 headers={"Content-Type": "application/json", "Authorization": "Bearer dummy"})
    with urllib.request.urlopen(req, timeout=600) as f:
        return json.load(f)


def leggi(contenuto, voci):
    """Estrae i giudizi validi per le voci date, o None se mancano o sono malformati."""
    s = (contenuto or "").strip()
    a, b = s.find("{"), s.rfind("}")
    try:
        giu = json.loads(s[a:b + 1])["giudizi"]
    except Exception:  # noqa: BLE001
        return None
    attesi = {v["j"] for v in voci}
    out = {}
    for x in giu:
        j, ver = x.get("j"), str(x.get("verdetto", "")).strip()
        if j not in attesi or ver not in VERDETTI or (ver != "conferma" and not str(x.get("motivo", "")).strip()):
            return None
        out[j] = x
    return out if set(out) == attesi else None


def giudica(modello, sistema, voci, grezze, nome, uso):
    p = os.path.join(grezze, f"{nome}.json")
    if os.path.exists(p):
        g = json.load(open(p, encoding="utf-8"))
        r = leggi(g["contenuto"], voci)
        if r is not None:
            return r
    for tent in range(3):
        t0 = time.time()
        try:
            risp = chiama(modello, sistema, voci)
        except Exception as e:  # noqa: BLE001  rete o limite: riprova con attesa
            print("errore", nome, type(e).__name__, str(e)[:200], flush=True)
            time.sleep(30 * (tent + 1))
            continue
        m = risp["choices"][0]["message"]
        json.dump({"contenuto": m.get("content"), "fine": risp["choices"][0].get("finish_reason"),
                   "uso": risp.get("usage"), "secondi": round(time.time() - t0, 1)}, open(p, "w"), ensure_ascii=False)
        u = risp.get("usage") or {}
        uso["entrata"] += u.get("prompt_tokens", 0)
        uso["uscita"] += u.get("completion_tokens", 0)
        r = leggi(m.get("content"), voci)
        if r is not None:
            return r
        print("risposta non valida", nome, risp["choices"][0].get("finish_reason"), flush=True)
        time.sleep(max(0, 3 - (time.time() - t0)))
    if len(voci) > 1:
        h = len(voci) // 2
        a = giudica(modello, sistema, voci[:h], grezze, nome + "a", uso)
        b = giudica(modello, sistema, voci[h:], grezze, nome + "b", uso)
        if a is not None and b is not None:
            return {**a, **b}
    return None


def main():
    cart, modello, lettore = sys.argv[1], sys.argv[2], sys.argv[3]
    rubrica = open(os.path.join(cart, "rubrica.txt"), encoding="utf-8").read()
    rubrica = rubrica.split("Rispondi solo con JSON")[0].strip()  # il formato di uscita del giudice è un altro
    sistema = GIUDICE.format(RUBRICA=rubrica)
    indice = json.load(open(os.path.join(cart, "lotti", "indice.json")))
    lotti = sys.argv[4:] or sorted(indice)
    out_r = os.path.join(cart, "risposte", lettore)
    grezze = os.path.join(cart, "grezze", lettore)
    os.makedirs(out_r, exist_ok=True)
    os.makedirs(grezze, exist_ok=True)
    for nome in lotti:
        dest = os.path.join(out_r, f"{nome}.json")
        if os.path.exists(dest):
            continue
        voci = json.load(open(os.path.join(cart, "lotti", f"{nome}.json"), encoding="utf-8"))["voci"]
        uso = {"entrata": 0, "uscita": 0}
        t0 = time.time()
        tutti = {}
        for k in range(0, len(voci), PEZZO):
            r = giudica(modello, sistema, voci[k:k + PEZZO], grezze, f"{nome}_{k // PEZZO:02d}", uso)
            if r is None:
                print("pezzo non riuscito", nome, k, flush=True)
                break
            tutti.update(r)
        else:
            giu = [tutti[j] for j in range(1, len(voci) + 1)]
            json.dump({"giudizi": giu}, open(dest, "w"), ensure_ascii=False, indent=0)
        print(nome, len(tutti), "voci", uso, round(time.time() - t0), "s", flush=True)


if __name__ == "__main__":
    main()
