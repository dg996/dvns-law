"""Catene di rinvii negli atti statali vigenti: quanti atti bisogna aprire per applicare un articolo."""
import os
import json,re,collections,random,statistics
A=re.compile(r'#art_([0-9]+[a-z]*)')
S=re.compile(r'^art_([0-9]+[a-z]*)')
out=collections.defaultdict(set)      # (atto,art) -> set di (atto,art|None)
srcs=set()
for l in open('data/refs_resolved.jsonl'):
    r=json.loads(l)
    if r.get('in_nota') or not r.get('tgt'): continue
    m=S.match(r.get('where') or ''); 
    if not m: continue
    a=A.search(r.get('href') or '')
    n=(r['src'],m.group(1)); srcs.add(r['src'])
    if r['tgt']==r['src']: continue
    out[n].add((r['tgt'],a.group(1) if a else None))
L1=[len({t for t,_ in v}) for v in out.values()]
def q(x,p): x=sorted(x); return x[min(len(x)-1,int(p*len(x)))]
def closure(n,maxd=50):
    seen={n}; fr=[n]; acts=set(); d=0
    while fr and d<maxd:
        nx=[]
        for u in fr:
            for v in out.get(u,()):
                acts.add(v[0])
                if v[1] is not None and v not in seen: seen.add(v); nx.append(v)
        if nx: d+=1
        fr=nx
    acts.discard(n[0]); return len(acts),d
random.seed(4242); keys=list(out); samp=random.sample(keys,4000)
C=[closure(n) for n in samp]
ac=[c[0] for c in C]; dp=[c[1] for c in C]
top=sorted(((closure(n),n) for n in random.sample(keys,20000)),reverse=True)[:5]
res={'articoli_con_rinvii':len(out),'atti_citanti':len(srcs),
 'diretti':{'media':round(statistics.mean(L1),2),'mediana':q(L1,.5),'p90':q(L1,.9),'p99':q(L1,.99),'max':max(L1)},
 'chiusura_campione':{'n':len(samp),'atti_media':round(statistics.mean(ac),1),'mediana':q(ac,.5),'p90':q(ac,.9),'p99':q(ac,.99),'max':max(ac),
   'profondita_mediana':q(dp,.5),'profondita_p90':q(dp,.9),'profondita_max':max(dp),
   'quota_oltre_10_atti':round(sum(x>10 for x in ac)/len(ac),3),'quota_oltre_50_atti':round(sum(x>50 for x in ac)/len(ac),3)},
 'esempi_piu_profondi':[{'atto':n[0],'art':n[1],'atti':c[0],'profondita':c[1]} for c,n in top],
 'nota':'solo rinvii ad articolo preciso vengono seguiti oltre il primo passo: e un limite inferiore'}
json.dump(res,open('data/catene.json','w'),indent=1); print(json.dumps(res,indent=1))

# entro due passi: articoli citati e articoli citati da quelli
def due(n):
    acts=set(); 
    for v in out.get(n,()):
        acts.add(v[0])
        if v[1] is not None:
            for w in out.get(v,()): acts.add(w[0])
    acts.discard(n[0]); return len(acts)
D2=[due(n) for n in keys]
res['entro_due_passi']={'media':round(statistics.mean(D2),2),'mediana':q(D2,.5),'p90':q(D2,.9),'p99':q(D2,.99),'max':max(D2),'quota_oltre_10':round(sum(x>10 for x in D2)/len(D2),3),'quota_oltre_25':round(sum(x>25 for x in D2)/len(D2),3)}
bi=max(keys,key=due); res['entro_due_passi']['esempio_max']={'atto':bi[0],'art':bi[1],'atti':due(bi)}
mx=max(keys,key=lambda n:len({t for t,_ in out[n]})); res['diretti']['esempio_max']={'atto':mx[0],'art':mx[1]}
json.dump(res,open('data/catene.json','w'),indent=1); print(json.dumps({k:res[k] for k in ('diretti','entro_due_passi')},indent=1))
