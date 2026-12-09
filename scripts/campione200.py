"""Campione di 200 commi vigenti (testo consolidato) con almeno un rinvio, per la lettura doppia."""
import json,random,collections,sys,re
sys.path.insert(0,'scripts'); import actstore
from desig import show
by=collections.defaultdict(list)
for l in open('data/refs_resolved.jsonl'):
    r=json.loads(l)
    if r['src_cons'] and not r.get('in_nota') and r['where'] and '__para_' in r['where']:
        by[(r['src'],r['where'].split('.__')[0])].append(r)
keys=sorted(by); random.seed(2027); S=sorted(random.sample(keys,200))
out=[]
for i,k in enumerate(S):
    o=actstore.get(k[0]); txt=actstore.provision_text(o,k[1]) or ''
    refs=[]
    for r in by[k][:6]:
        h=''
        if r.get('tgt') and r.get('art') and r['esito'] not in ('esterno','atto_non_in_corpus'):
            try:
                t=actstore.get(r['tgt']); a=[x for x in t['articles'] if not x['quoted'] and x['eid'].split('__')[0]=='art_'+show(r['art'])]
                if a: h=re.sub(r'\s+',' ',(a[0].get('heading') or '') or (a[0]['text'] or '')[:90])[:110]
            except Exception: pass
        refs.append({'testo':r['text'],'esito':r['esito'],'rubrica_bersaglio':h})
    out.append({'n':i+1,'atto':k[0],'dove':k[1],'testo':re.sub(r'\s+',' ',txt)[:700],'rinvii':refs})
json.dump(out,open('data/campione200.json','w'),ensure_ascii=False,indent=0)
# formato compatto per la lettura
with open('data/campione200.txt','w') as f:
    for c in out:
        f.write(f"#{c['n']} {c['atto']} {c['dove']}\nT: {c['testo']}\n")
        for r in c['rinvii']: f.write(f"  R: {r['testo']} | {r['esito']} | {r['rubrica_bersaglio']}\n")
print(len(out), sum(len(c['testo']) for c in out))
