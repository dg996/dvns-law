"""Seconda lettura indipendente: rilegge le parole del rinvio, senza usare il link di Normattiva."""
import re
from desig import code, LATRE
MESI='gennaio|febbraio|marzo|aprile|maggio|giugno|luglio|agosto|settembre|ottobre|novembre|dicembre'
MN={m:i+1 for i,m in enumerate(MESI.split('|'))}
ORD=['primo','secondo','terzo','quarto','quinto','sesto','settimo','ottavo','nono','decimo','undicesimo','dodicesimo','tredicesimo','quattordicesimo','quindicesimo','sedicesimo','diciassettesimo','diciottesimo','diciannovesimo','ventesimo']
ORDI={o:i+1 for i,o in enumerate(ORD)}
SUF=r'(?:\s*-\s*|\s+)?('+LATRE+r')?'
TIPO=r"(legge(?:\s+costituzionale)?|decreto\s+legislativo|decreto-legge|decreto\s+legge|decreto\s+del\s+Presidente\s+della\s+Repubblica|regio\s+decreto(?:-legge|\s+legislativo)?|r\.\s?d\.|d\.\s?lgs\.|d\.\s?l\.|d\.\s?p\.\s?r\.|decreto\s+del\s+Presidente\s+del\s+Consiglio\s+dei\s+ministri|testo\s+unico)"
DATA=r"(?:(\d{1,2})(?:°|º)?\s+("+MESI+r")\s+(\d{4})\s*,?\s*n\.\s*(\d+)|n\.\s*(\d+)\s*(?:del|/)\s*(\d{4}))"
ART=r"\bart(?:icolo|\.)\s*(\d+)"+SUF
COM=r"(?:,\s*|\s+)(?:comma\s+(\d+)"+SUF+r"|(\b(?:"+'|'.join(ORD)+r")\b)\s+comma)"
LET=r"(?:,\s*lettera\s+([a-z]{1,3})\))?"
# forma A: art. N[, comma M][, lettera x)], del/della <tipo> <data>
RA=re.compile(ART+r"(?:"+COM+r")?"+LET+r",?\s+(?:del|della|dello|dell')\s*(?:citato\s+|citata\s+)?"+TIPO+r"\s+"+DATA,re.I)
# forma B: comma M dell'articolo N del/della <tipo> <data>
RB=re.compile(r"\b(?:comma\s+(\d+)"+SUF+r"|(\b(?:"+'|'.join(ORD)+r")\b)\s+comma)\s+dell'\s*art(?:icolo|\.)\s*(\d+)"+SUF+r",?\s+(?:del|della|dello)\s+"+TIPO+r"\s+"+DATA,re.I)
def _act(g):
    d,mo,y,n,n2,y2=g
    if n: return (f"{int(y):04d}-{MN[mo.lower()]:02d}-{int(d):02d}",y,n.lstrip('0'))
    return (None,y2,n2.lstrip('0'))
def leggi(text):
    t=re.sub(r'\s+',' ',text or '')
    m=RB.search(t)
    if m:
        g=m.groups()
        com=code(g[0],g[1]) if g[0] else code(ORDI[g[2].lower()])
        return {'art':code(g[3],g[4]),'com':com,'tipo':g[5],'act':_act(g[6:12]),'forma':'B'}
    m=RA.search(t)
    if m:
        g=m.groups()
        com=code(g[2],g[3]) if g[2] else (code(ORDI[g[4].lower()]) if g[4] else None)
        return {'art':code(g[0],g[1]),'com':com,'let':g[5],'tipo':g[6],'act':_act(g[7:13]),'forma':'A'}
    return None
if __name__=='__main__':
    for s in ["articolo 51, comma 6, della legge 27 dicembre 1997, n. 449","comma 3 dell'articolo 7-bis del decreto legislativo 21 novembre 2005, n. 286","art. 41, secondo comma, del regio decreto 18 novembre 1923, n. 2440","legge 16 ottobre 1975, n. 492; l'art. 11","articolo 3 -quater della legge 11 luglio 1995, n. 273","comma 6 dell'art. 20 della legge n. 59 del 1997","art. 13-bis della legge 24 giugno 1950, n. 465"]:
        print(s,'=>',leggi(s))
