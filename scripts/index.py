"""Indice degli atti statali (bersagli dei rinvii): designazioni, stato, marcatori di abrogazione."""
import gzip, json, glob, re, os, sys, pickle, collections
sys.path.insert(0,os.path.dirname(__file__))
from desig import art_code, para_code
D=os.environ.get('DVNS_DATA','data'); C=os.environ.get('DVNS_CORPUS','corpus')
MARK=re.compile(r'\(\(\s*(PROVVEDIMENTO|ARTICOLO|COMMA|LETTERA|NUMERO|PERIODO|PARTE|CAPO|TITOLO|ALLEGATO)?\s*(ABROGAT[OAIE]|SOPPRESS[OAIE])([^)]{0,160})\)\)')
def tnorm(t): return re.sub(r'[^a-z]','',(t or '').lower())
def build():
    stato={}
    for l in open(C+'/clean/atti.jsonl'):
        a=json.loads(l)
        if a['fonte_id']=='normattiva': stato[a['chiave']]=(a['stato'],a['tipo'],a['titolo'],a['original_url'],a['id'])
    orig=json.load(open(D+'/orig_desig.json'))
    idx={}; bykey=collections.defaultdict(list); byyear=collections.defaultdict(list)
    for f in sorted(glob.glob(D+'/acts/*.gz')):
        for l in gzip.open(f,'rt'):
            o=json.loads(l)
            m=re.match(r'/akn/it/act/([^/]+)/[^/]+/(\d{4})(?:-(\d\d)-(\d\d))?/([^/]+)',o.get('frbr') or '')
            typ,date,num=(tnorm(m.group(1)),f"{m.group(2)}-{m.group(3)}-{m.group(4)}" if m.group(3) else m.group(2),m.group(5).lower().lstrip('0')) if m else (None,None,None)
            arts={}; actmark=None; dup=[]
            for a in o['articles']:
                if a['quoted']: continue
                ac=art_code(a['eid'],a['num'])
                if ac is None: continue
                t=a['text']+' '+' '.join(p['text'] for p in a['commi'])
                mk=None
                mm=MARK.search(t)
                if mm and len(re.sub(r'\(\([^)]*\)\)','',t).strip())<40: mk=mm.group(0)
                if mm and (mm.group(1)=='PROVVEDIMENTO'): actmark=actmark or mm.group(0)
                commi={}; numbered=False; allnum=bool(a['commi'])
                for p in a['commi']:
                    pc,isnum=para_code(p['eid'],p['num']); numbered|=isnum; allnum&=isnum
                    if pc is None: continue
                    pm=MARK.search(p['text'])
                    commi[pc]=pm.group(0) if (pm and len(re.sub(r'\(\([^)]*\)\)','',p['text']).strip())<20) else None
                if ac in arts: dup.append(ac)
                if ac in arts:
                    commi={**arts[ac]['commi'],**commi}; allnum=allnum and arts[ac]['allnum']; mk=mk if (mk and arts[ac]['mk']) else None
                arts[ac]={'mk':mk,'commi':commi,'numbered':numbered,'allnum':allnum}
            aarts=set()
            for z in o.get('attach_arts',[]):
                if z.startswith('E:'):
                    c=art_code(z[2:],'')
                else:
                    mm2=re.search(r'art\.?\s*(\d+)\s*-?\s*([a-z]*)\s*$',z[2:],re.I)
                    c=None
                    if mm2:
                        from desig import code as _code
                        c=_code(mm2.group(1),mm2.group(2)) if (not mm2.group(2) or mm2.group(2).lower() in __import__('desig').LATIDX) else None
                if c is not None: aarts.add(c)
            st=stato.get(o['codice'],(None,None,None,None,None))
            od=orig.get(o['codice'],{})
            vd=o['tag'].split('_')[1] if o['consolidato'] else None
            idx[o['codice']]={'typ':typ,'date':date,'num':num,'stato':st[0],'tipo':st[1],'titolo':st[2],'url':st[3],'dbid':st[4],
                'cons':o['consolidato'],'vdate':vd,'arts':arts,'orig':{int(k):set(v) for k,v in od.items()},
                'n_attach':o.get('n_attach',0),'aarts':aarts,'dup_arts':dup,'actmark':actmark,'gu':o.get('gu_date'),'err':o.get('error')}
            if date:
                bykey[(date,num)].append(o['codice']); byyear[(date[:4],num)].append(o['codice'])
    return idx,dict(bykey),dict(byyear)
if __name__=='__main__':
    idx,bk,by=build()
    pickle.dump((idx,bk,by),open(D+'/index.pkl','wb'),protocol=5)
    print(len(idx),len(bk),sum(1 for v in bk.values() if len(v)>1))
