"""File di lettura per i 200 commi regionali: testo + fatti ufficiali sugli atti citati (stato su Normattiva, leggi regionali in tabella)."""
import os
import json,re,sys,random,gzip,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from reg_common import *
from resolve_helpers import lookup, idx
from origine_date import mdate
from lettura import TIPO,DATA,MN,SUF
from desig import code,show
RS=re.compile(r"(?:\bart(?:icolo|\.)\s*(\d+)"+SUF+r"[^;]{0,60}?(?:del|della|dello|dell')\s*)?"+TIPO+r"\s+"+DATA,re.I)
C=json.load(open('data/campione_reg200.json'))['campione']
# tabella regionale
TAB=collections.defaultdict(list)
for f in FONTI:
    for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt')):
        n=reg_num(a)
        if n and a['anno']: TAB[(a['ente'],int(a['anno']),n)].append((a.get('data'),a['stato'],a['testo_tipo'],max([x['art'] for x in a['arts']] or [0])//100))
RR=re.compile(r"(?:legge\s+regionale|legge\s+provinciale|l\.\s?r\.|l\.\s?p\.)\s*(?:(\d{1,2})\s+("+MESI+r")\s+(\d{4})\s*,?\s*n\.\s*(\d+)|n\.\s*(\d+)\s*(?:del|/)\s*(\d{4})|(\d+)\s*/\s*(\d{4}))",re.I)
def facts(r):
    out=[]
    for m in RS.finditer(r['testo']):
        g=m.groups(); art=code(g[0],g[1] or '') if g[0] else None; tipo=g[2]; d,mo,y,n,n2,y2=g[3:9]
        if n: tg,_=lookup(tipo,y,f'{MN[mo.lower()]:02d}',f'{int(d):02d}',n)
        else: tg,_=lookup(tipo,y2,None,None,n2)
        if not tg: out.append(f"{m.group(0)[:60]} -> non trovato su Normattiva"); continue
        T=idx[tg]; s=f"{T['tipo']} {T['date']} n.{T['num']}"
        if T['actmark']: s+=f" ATTO ABROGATO {mdate(T['actmark'])[0]}"
        if art:
            A=T['arts'].get(art)
            if A is None: s+=f" art.{show(art)} NON PRESENTE"
            elif A['mk']: s+=f" art.{show(art)} ABROGATO {mdate(A['mk'])[0]}"
            else: s+=f" art.{show(art)} in vigore"
        out.append(s)
    for m in RR.finditer(r['testo']):
        g=m.groups()
        if g[0]: y,n,dt=int(g[2]),g[3],f"{g[2]}-{MN[g[1].lower()]:02d}-{int(g[0]):02d}"
        elif g[4]: y,n,dt=int(g[5]),g[4],None
        else: y,n,dt=int(g[7]),g[6],None
        L=TAB.get((r['ente'],y,n.lstrip('0')))
        out.append(f"l.r. {n}/{y} cit.data {dt}: "+(';'.join(f"data {a} stato {b} testo {c} maxart {d}" for a,b,c,d in L[:2]) if L else 'NON IN TABELLA'))
    return out
for r in C: r['fatti']=facts(r)
json.dump(C,open('data/campione_reg200_fatti.json','w'),ensure_ascii=False)
def dump(rows,fn):
    with open(fn,'w') as f:
        for r in rows:
            f.write(f"@{r['n']} [{r['ente']} {r['chiave']} {r['data']} {r['testo_tipo']}/{r['stato']} art.{show(r['art'])} c.{show(r['comma']) if r['comma'] else '-'}]\n{r['testo'][:1100]}\n")
            for x in r['fatti']: f.write(f"  # {x}\n")
dump(C,'data/lettura_reg1.txt')
random.seed(6262); C2=C[:]; random.shuffle(C2); dump(C2,'data/lettura_reg2.txt')
