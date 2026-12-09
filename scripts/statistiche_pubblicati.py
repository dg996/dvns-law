"""Numeri per Page e README: per blocco, classe storica, ente, aree che toccano le imprese."""
import os
import json,collections,re,gzip,sys,statistics,pickle
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from reg_common import D as RD
P=json.load(open('data/pubblicati.json'))
idx,_,_=pickle.load(open('data/index.pkl','rb'))
tit={}
for f in set(p['atto_citante'].get('fonte') for p in P if p['blocco']=='regionale'):
    if not f: continue
    for a in json.load(gzip.open(f'{RD}/{f}.acts.json.gz','rt')): tit[(f,str(a['anno']),str(a['numero']))]=a.get('titolo') or ''
def titolo(p):
    a=p['atto_citante']
    if p['blocco']=='regionale': return tit.get((a.get('fonte'),str(a.get('anno')),str(a.get('numero'))),'')
    c=a.get('codice'); return (idx.get(c) or {}).get('titolo','') if c else ''
AREE=[('lavoro e previdenza',r'lavor|previden|occupazion|pension|contribut|ammortizzator'),('fisco e tributi',r'impost|tribut|fiscal|\biva\b|tass|accis|contribuent'),('ambiente e rifiuti',r'ambient|rifiut|acqu|inquinam|emission|bonific|paesagg|parch'),
 ('edilizia e urbanistica',r'ediliz|urbanist|costruzion|abitativ|governo del territorio'),('appalti e contratti pubblici',r'appalt|contratti pubblici|lavori pubblici|opere pubbliche|forniture'),
 ('imprese, commercio, agricoltura, turismo',r'impres|commerc|artigian|industr|attivita\' produttive|attività produttive|agricol|turis|cooperativ|economic')]
out={'per_blocco':collections.Counter(p['blocco'] for p in P),'per_blocco_categoria':collections.Counter(p['blocco']+'|'+p['categoria'] for p in P),'per_verifica':collections.Counter(p['blocco']+'|'+p['verifica'] for p in P)}
B1=[p for p in P if p['blocco']=='statale_abrogati' and p['categoria']=='rinvio_a_norma_abrogata']
out['b1_classe']=collections.Counter(p['classe_storica'] for p in B1); out['b1_quando']=collections.Counter(p['quando'] for p in B1)
an=[p['anni_rotto'] for p in B1 if p.get('anni_rotto') is not None]
out['b1_anni_rotto']={'mediana':statistics.median(an),'media':round(statistics.mean(an),1),'max':max(an),'oltre_10':sum(a>10 for a in an)}
out['b1_decennio_rottura']=collections.Counter((p['data_rottura'] or '0000')[:3]+'0' for p in B1)
out['b1_decennio_citante']=collections.Counter((p['atto_citante']['data'] or '0000')[:3]+'0' for p in B1)
out['b1_abrogante_rottura_top']=collections.Counter((p['nota_ufficiale'] or '')[:90] for p in B1).most_common(6)
REG=[p for p in P if p['blocco']=='regionale' and p['categoria']=='rinvio_a_norma_abrogata']
out['reg_ente']=collections.Counter(p['ente'] for p in REG).most_common(); out['reg_classe']=collections.Counter(p['classe_storica'] for p in REG)
out['reg_bersagli_top']=collections.Counter((p['nota_ufficiale'] or '')[:80]+' | '+p['bersaglio']['codice'] for p in REG).most_common(8)
out['reg_ripetizioni_ente']=collections.Counter(p['ente'] for p in P if p['blocco']=='regionale' and p['categoria']=='parola_ripetuta').most_common()
ar=collections.Counter(); arb=collections.Counter()
for p in P:
    if p['categoria'] not in('rinvio_a_norma_abrogata','rinvio_a_disposizione_inesistente') or p['blocco']=='statale_abrogati': continue
    t=(titolo(p) or '').lower(); hit=[n for n,rx in AREE if re.search(rx,t)]
    ar['imprese_almeno_una' if hit else 'altro']+=1
    for h in hit: arb[h+'|'+p['blocco']]+=1
out['aree_imprese']={'totale_rinvi_vigenti':sum(ar.values()),**ar,'per_area':dict(sorted(arb.items()))}
json.dump(out,open('data/statistiche_pubblicati.json','w'),indent=1,ensure_ascii=False,default=str); print(json.dumps(out,indent=1,ensure_ascii=False,default=str))
