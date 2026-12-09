"""Date impossibili nei rinvii regionali (es. 30 febbraio, 99 dicembre)."""
import os
import json,gzip,sys,calendar,collections
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from reg_common import FONTI,D
from lettura import MN
out=[]; st=collections.Counter()
def valida(dt):
    y,m,d=map(int,dt.split('-')); return 1<=d<=calendar.monthrange(y,m)[1]
for f in FONTI:
    A={a['chiave']:a for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt'))}
    for l in gzip.open(f'{D}/{f}.refs.jsonl.gz','rt'):
        x=json.loads(l)
        dt=x.get('data') if x['k']=='reg' else (x['act'][0] if x.get('act') else None)
        if not dt: continue
        st['con_data']+=1
        if not valida(dt):
            a=A[x['src']]; st[f]+=1
            out.append({'fonte':f,'chiave':x['src'],'ente':a['ente'],'url':a['url'],'testo_tipo':a['testo_tipo'],'stato':a['stato'],'k':x['k'],'a':x['a'],'c':x['c'],'text':' '.join(x['text'].split()),'data':dt,'pos':x['pos']})
json.dump(out,open('data/reg_date_impossibili.json','w'),ensure_ascii=False,indent=0)
print(dict(st),len(out))
for r in out[:60]: print(r['fonte'],r['chiave'],r['testo_tipo'],r['k'],'|',r['text'][-70:])
