"""Classifica i rinvii rotti nella storia: clausola di salvataggio nell'atto abrogante, taglia-leggi, rotto e mai corretto."""
import os
import json,re,sys,pickle,collections,gzip,glob
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from origine_date import RX, MESI
idx,bykey,byyear=pickle.load(open('data/index.pkl','rb'))
import actstore
def abrogante(mark):
    best=None
    for m in RX.finditer(mark or ''):
        try: d=f"{m.group(4)}-{MESI.index(m.group(3).lower())+1:02d}-{int(m.group(2)):02d}"
        except ValueError: continue
        c=bykey.get((d,m.group(5).lstrip('0')))
        if c and (best is None or d>best[0]): best=(d,c[0])
    return best[1] if best else None
CLAUS=re.compile(r"(riferiment|rinvi|richiam)[^.;]{0,250}?(si intend[eo]no|s'intend[eo]no|si intende|deve intendersi|devono intendersi)[^.;]{0,250}?(corrispondent|present[ei] (decreto|codice|testo unico|legge))",re.I)
TAGLIA={'008G0223','008G0135','010G0236','009G0187'}
def taglia(c):
    if c in TAGLIA: return True
    T=idx.get(c) or {}
    return bool(re.search(r'semplificazione|taglia|abrogazione di disposizioni|disposizioni legislative statali anteriori|abrogazione.*(atti|disposizioni).*(anteriori|prerepubblican)',T.get('titolo') or '',re.I))
cache={}
def has_clause(c):
    if c not in cache:
        try:
            o=actstore.get(c); t=' '.join(a['text']+' '+' '.join(p['text'] for p in a['commi']) for a in o['articles'])
            cache[c]=bool(CLAUS.search(t))
        except Exception: cache[c]=None
    return cache[c]
R=[json.loads(l) for l in open('data/candidati_storici.jsonl')]
P=[r for r in R if not r['filtri']]
c=collections.Counter(); out=[]
for r in P:
    ab=abrogante(r.get('mark')); r['abrogante']=ab
    rab=abrogante(idx[r['src']]['actmark']); r['abrogante_citante']=rab
    if ab and taglia(ab): k='taglia_leggi'
    elif ab and has_clause(ab): k='salvato_da_clausola'
    elif not ab: k='abrogante_fuori_corpus'
    else: k='rotto_mai_corretto'
    if r['quando']=='nascita': k='nascita:'+k
    r['classe_storica']=k; c[k]+=1
    if r['rC'] and r['rA']: r['anni_rotto']=round((int(r['rC'][:4])*12+int(r['rC'][5:7])-int(r['rA'][:4])*12-int(r['rA'][5:7]))/12,1)
    out.append(r)
json.dump(out,open('data/storici_classificati.json','w'),ensure_ascii=False)
print(c)
import statistics
m=[r['anni_rotto'] for r in out if r['classe_storica']=='rotto_mai_corretto' and 'anni_rotto' in r]
print('rotto_mai_corretto: anni mediana',statistics.median(m) if m else None, 'atti citanti',len({r['src'] for r in out if r['classe_storica']=='rotto_mai_corretto'}))
print(collections.Counter(idx[r['abrogante']]['titolo'][:60] for r in out if r['classe_storica']=='rotto_mai_corretto' and r['abrogante']).most_common(10))
