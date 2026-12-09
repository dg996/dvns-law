"""Genera DvnsLean/Gen/Numerazione.lean: teoremi su duplicati e salti di numerazione verificati sul testo grezzo."""
import json,sys,re,collections
sys.path.insert(0,'scripts')
import actstore
from desig import code, LATRE
def seq(c):
    o=actstore.get(c); s=[]; raw=[]
    for a in o['articles']:
        if a['quoted']: continue
        n=(a['num'] or '').strip()
        m=re.match(r"\s*(?:art(?:icolo|\.)?)\s*(\d+)\s*[-.]?\s*("+LATRE+r")?\s*(\.\d+)?",n,re.I)
        if not m: continue
        if m.group(3): continue   # designazioni decimali (35.1): fuori dal modello, vedi limiti
        s.append(code(m.group(1),m.group(2))); raw.append(n)
    return s
def nums(c):
    o=actstore.get(c)
    return [re.sub(r'[\s.()]+',' ',(a['num'] or '')).strip().lower() for a in o['articles'] if not a['quoted'] and (a['num'] or '').strip()]
def lst(xs): return '[' + ', '.join(str(x) for x in xs) + ']'
def lsts(xs): return '[' + ', '.join(json.dumps(x,ensure_ascii=False) for x in xs) + ']'
L=['import DvnsLean.Model','set_option maxRecDepth 100000','','namespace Dvns.Numerazione','open Dvns','',
 '/-- Duplicati su designazioni testuali ("art 298-bis"), per non dipendere dalla codifica numerica dei suffissi. -/',
 'def duplicatiS : List String → List String',
 '  | [] => []',
 '  | a :: t => if t.contains a then a :: duplicatiS t else duplicatiS t','']
st={}
n=nums('006G0171')
import collections as C
d=sorted(k for k,v in C.Counter(n).items() if v>1)
st['006G0171_duplicati']=d
L.append("/-- d.lgs. 3 aprile 2006, n. 152 (Codice dell'ambiente), testo vigente: designazioni degli articoli nel corpo. -/")
L.append('def tua : List String := '+lsts(n))
L.append('theorem tua_duplicati : duplicatiS tua = '+lsts(d)+' := by decide +kernel')
L.append('')
for c in ['039U0636','090G0052','091G0441','047U0399','099G0514','047U1058','093G0163','047U0691','089G0150']:
    s=seq(c); sl=[(x,y) for x,y in zip(s,s[1:]) if y//100>x//100+1]
    st[c]=sl
    L.append(f'def s_{c} : List Desig := '+lst(s))
    L.append(f'theorem salti_{c} : salti s_{c} = '+lst(sl)+' := by decide +kernel')
    L.append('')
L.append('end Dvns.Numerazione')
open('repo/DvnsLean/Gen/Numerazione.lean','w').write('\n'.join(L)+'\n')
json.dump(st,open('data/lean_numerazione.json','w'))
print(st)
