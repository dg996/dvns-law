"""Duplicati e salti nella numerazione di articoli e commi (dati di mech_numerazione.jsonl)."""
import json,collections,sys
sys.path.insert(0,'scripts')
from desig import show
out=[]; st=collections.Counter()
for l in open('data/mech_numerazione.jsonl'):
    r=json.loads(l); s=r['seq']
    seen=set()
    for i,x in enumerate(s):
        if x in seen: out.append({**r,'seq':None,'tipo':'duplicato','des':show(x),'pos':i}); st[('duplicato',r['livello'],r['cons'])]+=1
        seen.add(x)
    base=[x//100 for x in s]
    for i in range(1,len(base)):
        a,b=base[i-1],base[i]
        if b>a+1 and not any(y//100 in range(a+1,b) for y in s):
            out.append({**r,'seq':None,'tipo':'salto','da':show(s[i-1]),'a':show(s[i]),'pos':i}); st[('salto',r['livello'],r['cons'])]+=1
print(sorted(st.items()))
with open('data/numerazione_candidati.jsonl','w') as f:
    for o in out: f.write(json.dumps(o)+'\n')
