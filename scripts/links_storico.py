import os
import json,re,sys,pickle
from datetime import date,timedelta
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from desig import show, art_code, para_code
idx,_,_=pickle.load(open('data/index.pkl','rb'))
def base(c): return (idx[c]['url'] or '').split('!')[0]
def artsuf(ac): return show(ac).replace('-','')
def prima(d):
    try: return (date.fromisoformat(d)-timedelta(days=1)).isoformat()
    except Exception: return None
def citante_art(where):
    m=re.match(r'art_([0-9]+[a-z]*)',where or ''); 
    ac=art_code(where.split('__')[0],'') if where else None
    pm=re.search(r'__para_([0-9]+[a-z]*)',where or '')
    return ac,(pm.group(1) if pm else None)
def add(r):
    vig=r['dC'] if r['quando']=='nascita' else prima(r['rC'])
    ac,com=citante_art(r['where'])
    r['vig_link']=vig
    r['citante_articolo']=show(ac) if ac else None; r['citante_comma']=com
    r['link_citante']=base(r['src'])+(f'~art{artsuf(ac)}' if ac else '')+(f'!vig={vig}' if vig else '')
    r['link_bersaglio']=base(r['tgt'])+f"~art{artsuf(r['art'])}"+(f'!vig={vig}' if vig else '')
    r['link_abrogante']=base(r['abrogante']) if r.get('abrogante') else None
    return r
if __name__=='__main__':
    R=[add(r) for r in json.load(open('data/storici_classificati.json'))]
    json.dump(R,open('data/storici_classificati.json','w'),ensure_ascii=False)
    print(R[0]['link_citante'],R[0]['link_bersaglio'],R[0]['link_abrogante'])
