"""Lint: cosa si rompe il 1° gennaio 2027, quando entrano in vigore modifiche gia' pubblicate.
Sostituisce nell'indice i bersagli con la loro versione futura (<= 2027-01-01) e ricontrolla i rinvii oggi validi."""
import json, pickle, sys, os, re, collections, copy
sys.path.insert(0,os.path.dirname(__file__))
from extract import parse
from desig import art_code, para_code, show
from index import MARK
D=os.environ.get('DVNS_DATA','data'); C=os.environ.get('DVNS_CORPUS','corpus')
idx,_,_=pickle.load(open(D+'/index.pkl','rb'))
fut={}
for l in open(C+'/nm/versioni.jsonl'):
    x=json.loads(l); t=x['tag']
    if t.startswith('VIGENZA'):
        d=t.split('_')[1]
        if '2026-12-08'<d<='2027-01-01':
            if x['codice'] not in fut or d>fut[x['codice']][0]: fut[x['codice']]=(d,x['storage_path'])
print('atti con versione futura',len(fut))
newarts={}; newmark={}
for c,(d,p) in fut.items():
    try: o=parse(C+'/store/'+p)
    except Exception: continue
    arts={}; am=None
    for a in o['articles']:
        if a['quoted']: continue
        ac=art_code(a['eid'],a['num'])
        if ac is None: continue
        t=a['text']+' '+' '.join(q['text'] for q in a['commi'])
        mm=MARK.search(t); mk=mm.group(0) if (mm and len(re.sub(r'\(\([^)]*\)\)','',t).strip())<40) else None
        if mm and mm.group(1)=='PROVVEDIMENTO': am=am or mm.group(0)
        arts[ac]=mk
    newarts[c]=arts; newmark[c]=am
out=open(D+'/lint2027.jsonl','w'); st=collections.Counter(); by=collections.Counter()
for l in open(D+'/refs_resolved.jsonl'):
    r=json.loads(l)
    if r['esito'] not in ('ok_art','ok_comma','ok_atto') or r.get('tgt') not in newarts or not r['src_cons'] or r.get('in_nota'): continue
    c=r['tgt']; br=None
    if newmark[c]: br=('atto_abrogato_2027',newmark[c])
    elif r.get('art') and newarts[c].get(r['art']): br=('art_abrogato_2027',newarts[c][r['art']])
    if br and r.get('l2') in ('conferma',None) :
        st[br[0]]+=1; by[(c,br[1][:120])]+=1
        r['lint']=br[0]; r['mark2027']=br[1]; out.write(json.dumps(r,ensure_ascii=False)+'\n')
print(dict(st))
for (c,m),v in by.most_common(15): print(v,c,idx[c]['tipo'],idx[c]['date'],idx[c]['num'],m)
