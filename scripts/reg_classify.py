import os
import json,sys,collections,re
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
src=open('scripts/classify_storico.py').read().split('R=[json.loads')[0]
exec(src)
R=[json.loads(l) for l in open('data/reg_stato_cand.jsonl')]
P=[r for r in R if not r['filtri']]
c=collections.Counter()
for i,r in enumerate(P):
    ab=abrogante(r['mark']); r['abrogante']=ab
    if ab and taglia(ab): k='taglia_leggi'
    elif ab and has_clause(ab): k='salvato_da_clausola'
    elif not ab: k='abrogante_fuori_corpus'
    else: k='rotto_mai_corretto'
    r['classe']=k; c[(r['grado'],k)]+=1
for k,v in sorted(c.items()): print(v,k)
json.dump(P,open('data/reg_stato_classificati.json','w'),ensure_ascii=False)
