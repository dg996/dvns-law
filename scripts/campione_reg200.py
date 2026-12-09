"""Campione di 200 commi regionali con almeno un rinvio, per la lettura doppia."""
import os
import json,gzip,random,sys,collections,re,pickle
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from reg_common import *
import reg_parse as P
from resolve_helpers import lookup, idx
from origine_date import mdate
random.seed(5151)
pool=[]
for f in FONTI:
    A={a['chiave']:a for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt'))}
    for ch,t in texts(f):
        a=A[ch]
        if a.get('solo_indice'): continue
        _,arts=P.body(t)
        for ac,at in arts:
            cs=P.commi(at)
            if not cs: cs=[(0,0)]
            for i,(c,s) in enumerate(cs):
                e=cs[i+1][1] if i+1<len(cs) else len(at)
                tx=at[s:e]
                if re.search(r"\b(legge|decreto|l\.\s?r\.|d\.\s?lgs|d\.\s?p\.\s?r|l\.\s?p\.)",tx,re.I) and re.search(r"n\.\s*\d+",tx):
                    pool.append((f,ch,ac,c,len(tx)))
print('commi con rinvio',len(pool),collections.Counter(p[0] for p in pool))
S=random.sample(pool,200)
want={(f,ch) for f,ch,_,_,_ in S}
out=[]
for f in FONTI:
    A={a['chiave']:a for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt'))}
    for ch,t in texts(f):
        if (f,ch) not in want: continue
        _,arts=P.body(t); AT=dict(arts)
        for (ff,cc,ac,c,_) in S:
            if ff!=f or cc!=ch: continue
            at=AT[ac]; cs=P.commi(at) or [(0,0)]
            k=[i for i,(x,_) in enumerate(cs) if x==c][0]; s=cs[k][1]; e=cs[k+1][1] if k+1<len(cs) else len(at)
            tx=' '.join(at[s:e].split())
            a=A[ch]; ann=[]
            rec={'n':None,'fonte':f,'chiave':ch,'ente':a['ente'],'data':reg_date(a,t),'testo_tipo':a['testo_tipo'],'stato':a['stato'],'url':a['url'],'art':ac,'comma':c,'testo':tx[:1500]}
            out.append(rec)
order={(f,ch,ac,c):i for i,(f,ch,ac,c,_) in enumerate(S)}
out.sort(key=lambda r:order[(r['fonte'],r['chiave'],r['art'],r['comma'])])
for i,r in enumerate(out): r['n']=i+1
json.dump({'pool':len(pool),'per_fonte':collections.Counter(p[0] for p in pool),'campione':out},open('data/campione_reg200.json','w'),ensure_ascii=False)
