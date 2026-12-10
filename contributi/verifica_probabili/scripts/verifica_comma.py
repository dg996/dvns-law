"""Ripete il controllo di verifica.py sul solo comma indicato dall'errore (issue #3).

verifica.py cerca il rinvio e la frase in tutto l'articolo: un rinvio rimasto in un altro comma conta come
presente, e una nota «COMMA ABROGATO» non viene vista. Questo script prende le righe confermate da
verifica.py e, quando il campo dove dell'errore indica un comma (art_N__para_M), ritaglia quel comma dal
testo vigente in cache e ripete il confronto lì.

Esiti:
- confermato_comma: il rinvio e almeno l'80% della frase sono nel primo comma con il numero indicato
  (le note redazionali «Note all'art.» in fondo alla pagina sono tolte prima);
- comma_ripetuto: rinvio e frase stanno in un comma con lo stesso numero che viene dopo il primo, o il numero
  è ripetuto e il primo comma sta tra virgolette (succede negli articoli di modifica, che riportano testo con
  commi numerati): serve una lettura a mano;
- comma_abrogato: il comma indicato è sostituito da una nota di abrogazione o soppressione;
- altrove: il comma esiste ma il rinvio o la frase non ci sono (possono essere in un altro comma);
- comma_non_trovato: il comma indicato non si trova nel testo della pagina;
- solo_articolo: il campo dove non indica un comma; resta il controllo sull'articolo di verifica.py.
La colonna clausola_modifica dice se il comma indicato modifica la norma citata: si apre con «All'articolo…»
o «Nel comma…», il rinvio sta all'inizio e segue una formula di modifica («è sostituito», «le parole»…).
Vale solo per le righe con un comma in dove; per le altre resta vuota.

Uso: python3 verifica_comma.py <radice repository> <verifica.csv> <uscita.csv> [cartella cache]
"""
import csv
import hashlib
import json
import os
import re
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica import copertura, estrai, norm, posizione, senza_note  # noqa: E402

SUFFISSI = r"(?:bis|ter|quater|quinquies|sexies|septies|octies|novies|decies)"
MODIFICA = re.compile(r"\b(?:e|sono) (?:sostituit|aggiunt|inserit|soppress|abrogat)\w*\b|\ble (?:seguenti )?parole\b"
                      r"|\bdopo (?:il|la|l) (?:comma|articolo|lettera|parola)\b|\be convertito\b")
INIZIO = re.compile(rf"(?m)^[\s(]*(\d+)(?:[- ]?({SUFFISSI}))?\s*\.\s")


APERTURA = re.compile(r"^(?:\d+\w*\s+)?(?:all|al|alla|allo|agli|alle|nel|nella|nell|nei|l|il|la)\s+(?:articolo|art|comma|commi|lettera|allegato)\b")


def clausola_di_modifica(testo, rinvio):
    """Vero se il testo modifica la norma citata: si apre con «All'articolo…», «Nel comma…», il rinvio sta
    nei primi 250 caratteri e segue una formula di modifica («è sostituito», «le parole»…)."""
    t = norm(testo)
    i = posizione(rinvio, t)
    return bool(APERTURA.match(t)) and 0 <= i < 250 and bool(MODIFICA.search(t))


def tra_virgolette(testo, pos):
    """Vero se la posizione pos sta dentro un testo tra virgolette («…» o "…"), contando quelle prima di pos."""
    prima = testo[:pos]
    return prima.count("«") > prima.count("»") or (prima.count('"') + prima.count("“") + prima.count("”")) % 2 == 1


def commi_tutti(testo):
    """Dizionario numero del comma -> lista dei testi con quel numero, nell'ordine della pagina.

    Un articolo che modifica un'altra legge riporta il testo inserito con i suoi commi numerati: lo stesso
    numero può comparire più volte."""
    trovati = list(INIZIO.finditer(testo))
    out = {}
    for i, m in enumerate(trovati):
        chiave = m.group(1) + (m.group(2) or "").lower()
        fine = trovati[i + 1].start() if i + 1 < len(trovati) else len(testo)
        out.setdefault(chiave, []).append(testo[m.start():fine])
    return out


def main():
    radice, ingresso, uscita = sys.argv[1], sys.argv[2], sys.argv[3]
    cache = sys.argv[4] if len(sys.argv) > 4 else os.path.expanduser("~/.cache/dvns-law/normattiva")
    errori = {e["id"]: e for e in json.load(open(os.path.join(radice, "risultati/errori.json"), encoding="utf-8"))}
    righe = []
    for r in csv.DictReader(open(ingresso, encoding="utf-8")):
        if r["esito"] != "confermato":
            continue
        e = errori[r["id"]]
        m = re.search(rf"__para_(\d+)-?({SUFFISSI})?", e.get("dove") or "", re.I)
        out = {"id": r["id"], "categoria": r["categoria"], "dove": e.get("dove") or "", "link_citante": r["link_citante"],
               "esito_comma": "solo_articolo", "copertura_comma": "", "estratto_comma": "", "clausola_modifica": ""}
        file = os.path.join(cache, hashlib.sha1(r["link_citante"].encode()).hexdigest() + ".html")
        testo, _ = estrai(open(file, encoding="utf-8", errors="replace").read())
        intorno = ""
        if m:
            chiave = m.group(1) + (m.group(2) or "").lower()
            # Le note redazionali in fondo alla pagina («Note all'art. …») non sono testo di legge.
            base = senza_note(testo)
            blocchi = commi_tutti(base).get(chiave) or []
            if not blocchi:
                out["esito_comma"] = "comma_non_trovato"
            else:
                def esame(blocco):
                    corpo = blocco.strip()
                    return (corpo, copertura(e["citazione"], corpo), posizione(e["rinvio"], corpo),
                            re.search(r"\(\(\s*COMMA\s+(?:ABROGATO|SOPPRESSO)", corpo[:80], re.I))
                esami = [esame(b) for b in blocchi]
                buoni = [i for i, (_, cop, pos, _) in enumerate(esami) if pos >= 0 and cop >= 0.8]
                # Un articolo di modifica può riportare testo con commi numerati: un comma con lo stesso numero
                # che viene prima è dentro quel testo. Si conferma da solo solo il primo comma con quel numero.
                scelto = buoni[0] if buoni else 0
                corpo, cop, pos, abrogato = esami[scelto]
                piatto = norm(corpo)
                out["estratto_comma"] = piatto[max(0, pos - 120): pos + 200] if pos >= 0 else piatto[:300]
                out["copertura_comma"] = f"{cop:.2f}"
                intorno = corpo
                # Con un numero ripetuto, anche il primo blocco può essere testo riportato: se sta tra virgolette
                # non si conferma da solo.
                riportato = len(blocchi) > 1 and tra_virgolette(base, base.find(blocchi[0]))
                if buoni and scelto == 0 and not riportato:
                    out["esito_comma"] = "confermato_comma"
                elif buoni:
                    out["esito_comma"] = "comma_ripetuto"
                elif abrogato:
                    out["esito_comma"] = "comma_abrogato"
                else:
                    out["esito_comma"] = "altrove"
        out["clausola_modifica"] = ("si" if clausola_di_modifica(intorno, e["rinvio"]) else "no") if intorno else ""
        righe.append(out)
    with open(uscita, "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=list(righe[0]))
        w.writeheader()
        w.writerows(righe)
    conta = {}
    for x in righe:
        conta[x["esito_comma"]] = conta.get(x["esito_comma"], 0) + 1
    print(len(righe), conta)


if __name__ == "__main__":
    main()
