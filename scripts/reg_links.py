"""Link esatti per i rinvii regionali: pagina ufficiale dell'atto regionale, articolo statale su Normattiva, atto abrogante, frase esatta."""
import os
import json,re,sys,random
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from desig import show
from links_storico import base, artsuf, idx
def frase(ctx,rinvio):
    t=' '.join(ctx.split()); r=' '.join(rinvio.split()); i=t.find(r)
    if i<0: return t[:450]
    a=max(t.rfind('. ',0,i),t.rfind('; ',0,i),t.rfind(': ',0,i)); a=0 if a<0 else a+2
    ends=[x for x in (t.find('. ',i+len(r)),t.find('; ',i+len(r))) if x>=0]; b=min(ends) if ends else len(t)
    s=t[a:b+1].strip(); return s[:450]+('...' if len(s)>450 else '')
P=json.load(open('data/reg_stato_classificati.json'))
for k,r in enumerate(P):
    r['id']=f'R{k+1:05d}'
    vig=r['dR'] if r['quando']=='nascita' else '2026-12-08'
    r['link_citante']=None if r['fonte']=='campania' else r['url']
    r['citante_articolo']=show(r['a']) if r['a'] else None; r['citante_comma']=show(r['c']) if r['c'] else None
    r['link_bersaglio']=base(r['tgt'])+f"~art{artsuf(r['art'])}!vig={vig}"
    r['link_abrogante']=base(r['abrogante']) if r.get('abrogante') else None
    r['citazione']=frase(r['contesto'],r['text'])
    r['rinvio']=' '.join(r['text'].split())
json.dump(P,open('data/reg_stato_classificati.json','w'),ensure_ascii=False)
pub=[r for r in P if r['grado'] in ('certo_vigente','certo_storico') and r['link_citante']]
random.seed(80); S=random.sample([r for r in pub if r['grado']=='certo_vigente'],60)+[r for r in pub if r['grado']=='certo_storico']
with open('data/fc_reg_in.jsonl','w') as f:
    for r in S:
        # parole del rinvio senza numero d'articolo iniziale (robusto a impaginazione): data/numero dell'atto citato
        f.write(json.dumps({'id':r['id'],'link_citante':r['link_citante'],'cerca':[r['rinvio']],'link_bersaglio':r['link_bersaglio']})+'\n')
print(len(P),len(pub),len(S)); print(S[0]['link_bersaglio'],S[0]['citazione'][:200])
