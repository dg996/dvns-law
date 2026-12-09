"""Da dove vengono gli errori: atto che ha abrogato il bersaglio, e se il rinvio era gia' rotto quando e' stato scritto."""
import os
import json,re,collections,sys
MESI='gennaio febbraio marzo aprile maggio giugno luglio agosto settembre ottobre novembre dicembre'.split()
RX=re.compile(r"DA(?:L|LLA|LL')\s*([A-Z.' ]+?)\s*(\d+)\s+([A-Z]+)\s+(\d{4}),?\s*N\.\s*(\d+)")
def mdate(mark):
    """data dell'atto abrogante; se 'come modificato da', conta l'ultimo atto (che ha reso efficace l'abrogazione)"""
    ms=list(RX.finditer(mark or ''))
    if not ms: return None,None
    best=None
    for m in ms:
        try: d=f"{m.group(4)}-{MESI.index(m.group(3).lower())+1:02d}-{int(m.group(2)):02d}"
        except ValueError: continue
        if best is None or d>best[0]: best=(d,m)
    if not best: return None,None
    m=ms[0]; name=f"{m.group(1).strip().title()} {int(m.group(2))} {m.group(3).lower()} {m.group(4)}, n. {m.group(5)}"
    return best[0], name
