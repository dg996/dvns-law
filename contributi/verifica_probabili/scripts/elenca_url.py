"""Scrive gli elenchi di URL Normattiva da scaricare con scarica.py (issue #3).

- url_testi_citanti.txt: link_citante dei 604 errori probabili (567 pagine diverse);
- url_norme_citate.txt: la pagina dell'articolo citato per i rinvii a norma abrogata e a disposizione
  inesistente (239 pagine diverse).
Le pagine lette a mano sono in controlli/url_lettura_manuale.txt, scritto a mano durante le letture.

Uso: python3 elenca_url.py <radice repository> <cartella di uscita>
"""
import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from verifica_bersagli import CATEGORIA_INESISTENTE, url_bersaglio  # noqa: E402


def main():
    radice, uscita = sys.argv[1], sys.argv[2]
    errori = [e for e in json.load(open(os.path.join(radice, "risultati/errori.json"), encoding="utf-8"))
              if e.get("grado") == "probabile"]
    citanti = sorted({e["link_citante"] for e in errori})
    citate = sorted({url_bersaglio(e) for e in errori
                     if e["categoria"] in ("rinvio_a_norma_abrogata", CATEGORIA_INESISTENTE) and url_bersaglio(e)})
    for nome, elenco in (("url_testi_citanti.txt", citanti), ("url_norme_citate.txt", citate)):
        with open(os.path.join(uscita, nome), "w", encoding="utf-8") as f:
            f.write("\n".join(elenco) + "\n")
        print(nome, len(elenco))


if __name__ == "__main__":
    main()
