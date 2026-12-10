"""Scarica una volta sola le pagine Normattiva necessarie, piano, con cache su disco.

- Una richiesta ogni DVNS_RITARDO secondi (predefinito 10), un solo processo.
- Solo pagine /uri-res/ (permesse da robots.txt); mai le pagine di ricerca.
- Una pagina gia' in cache non si riscarica.

Uso: python3 scarica.py <file con un URL per riga> [cartella cache]
Cache predefinita: ~/.cache/dvns-law/normattiva/<sha1 dell'URL>.html, con un indice indice.tsv
(url, file, codice HTTP, data e ora UTC).
"""
import hashlib
import os
import sys
import time
import urllib.error
import urllib.request
from datetime import datetime, timezone

UA = "Mozilla/5.0 (X11; Linux x86_64) dvns-law-contributi (ricerca, bassa frequenza)"


def percorso(cache, url):
    return os.path.join(cache, hashlib.sha1(url.encode()).hexdigest() + ".html")


def main():
    urls = [u.strip() for u in open(sys.argv[1], encoding="utf-8") if u.strip()]
    cache = sys.argv[2] if len(sys.argv) > 2 else os.path.expanduser("~/.cache/dvns-law/normattiva")
    ritardo = float(os.environ.get("DVNS_RITARDO", "10"))
    os.makedirs(cache, exist_ok=True)
    indice = open(os.path.join(cache, "indice.tsv"), "a", encoding="utf-8")
    fatti = 0
    for i, url in enumerate(urls, 1):
        if "/uri-res/" not in url or "/ricerca/" in url:
            print("salto (non /uri-res/):", url, file=sys.stderr)
            continue
        p = percorso(cache, url)
        if os.path.exists(p) and os.path.getsize(p) > 0:
            continue
        if fatti:
            time.sleep(ritardo)
        codice = 0
        try:
            req = urllib.request.Request(url, headers={"User-Agent": UA})
            with urllib.request.urlopen(req, timeout=60) as r:
                corpo = r.read()
                codice = r.status
            with open(p, "wb") as f:
                f.write(corpo)
        except urllib.error.HTTPError as e:
            codice = e.code
        except Exception as e:  # rete: si registra e si va avanti, senza ritentare a raffica
            print(f"errore {url}: {e}", file=sys.stderr)
        fatti += 1
        indice.write(f"{url}\t{os.path.basename(p)}\t{codice}\t{datetime.now(timezone.utc).isoformat(timespec='seconds')}\n")
        indice.flush()
        if i % 25 == 0:
            print(f"{i}/{len(urls)}", file=sys.stderr, flush=True)


if __name__ == "__main__":
    main()
