"""Rinvii interni ("articolo N del presente decreto"): l'articolo o il comma citato esiste nello stesso atto?"""
import json,pickle,collections,sys,re
sys.path.insert(0,'scripts')
from desig import show
idx,_,_=pickle.load(open('data/index.pkl','rb'))
st=collections.Counter(); out=[]
for l in open('data/mech_autorinvio.jsonl'):
    r=json.loads(l); T=idx.get(r['atto'])
    if not T: continue
    arts=T['arts']; aa=T.get('aarts') or {}
    if r['tipo']=='art':
        ok=r['cit'] in arts or r['cit'] in aa
        if not ok and arts and max(arts)<r['cit']: k='articolo_oltre_ultimo'
        elif not ok: k='articolo_mancante'
        else:
            mk=arts.get(r['cit'],{}).get('mk'); k='articolo_abrogato' if mk else 'ok'
    else:
        a=arts.get(r['art_cit'] if 'art_cit' in r else r.get('art'))
        k='comma_ok_o_non_verificabile'
        if a and a.get('allnum'):
            k='ok' if r['cit'] in a['commi'] else 'comma_mancante'
            if k=='ok' and a['commi'].get(r['cit']): k='comma_abrogato'
    st[(k,r['cons'])]+=1
    if k not in ('ok','comma_ok_o_non_verificabile'): out.append({**r,'esito':k})
print(sorted(st.items()))
with open('data/autorinvii_candidati.jsonl','w') as f:
    for o in out: f.write(json.dumps(o,ensure_ascii=False)+'\n')
