"""Controlli interni ai rinvii tra leggi della stessa regione/provincia: data e numero coerenti, legge esistente, articolo esistente."""
import json,gzip,sys,os,collections,re
sys.path.insert(0,os.path.dirname(__file__))
from reg_common import *
import reg_parse as P
TAB=collections.defaultdict(list)   # (ente, anno, num) -> atti
ACTS={}
for f in FONTI:
    for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt')):
        if f=='trento' and not a['chiave'].startswith('legger'): continue
        if a['tipo']=='statuto': continue
        n=reg_num(a); 
        if not n or not a['anno']: continue
        a['fonte']=f; a['_n']=n
        TAB[(a['ente'],int(a['anno']),n)].append(a); ACTS[(f,a['chiave'])]=a
# date: per gli atti senza data nei metadati, data dal testo
for f in FONTI:
    need={a['chiave'] for (ff,_),a in ACTS.items() if ff==f and not a.get('data')}
    if not need: continue
    for ch,t in texts(f):
        if ch in need: ACTS[(f,ch)]['data']=reg_date(ACTS[(f,ch)],t)
MAXN=collections.defaultdict(int); CNT=collections.Counter()
for (e,y,n),L in TAB.items():
    if n.isdigit(): MAXN[(e,y)]=max(MAXN[(e,y)],int(n)); CNT[(e,y)]+=1
def maxart(L):
    best=None
    for a in L:
        if a['arts'] and not a.get('solo_indice') is None:
            m=max(x['art'] for x in a['arts'])//100
            if a['testo_tipo']=='consolidato' or a.get('solo_indice'): best=max(best or 0,m)
    return best
out=open(D+'/../reg_interni_cand.jsonl','w'); st=collections.Counter()
for f in FONTI:
    A={a['chiave']:a for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt'))}
    R=collections.defaultdict(list)
    for l in gzip.open(f'{D}/{f}.refs.jsonl.gz','rt'):
        x=json.loads(l)
        if x['k']=='reg' and not x['altra_regione']: R[x['src']].append(x)
    for ch,t in texts(f):
        if ch not in R: continue
        a=A[ch]; e=a['ente']; dR=(ACTS.get((f,ch)) or a).get('data') or reg_date(a,t)
        _,arts=P.body(t); AT=dict(arts)
        if f=='gu_regioni': pass
        for x in R[ch]:
            st['rinvii']+=1
            y=x['anno']; n=x['num']
            if dR and y>int(dR[:4]): st['anno_futuro']+=1; continue
            key=(e,y,n); L=TAB.get(key)
            tx=AT.get(x['a'],''); k=x['pos']; win=tx[max(0,k-220):k+len(x['text'])+220]
            why=[]
            if in_quotes(tx,k): why.append('tra_virgolette')
            base={'fonte':f,'chiave':ch,'ente':e,'dR':dR,'url':a['url'],'testo_tipo':a['testo_tipo'],'stato':a['stato'],'a':x['a'],'c':x['c'],'text':x['text'],'anno':y,'num':n,'data_citata':x['data'],'art_citato':x['art'],'contesto':win,'filtri':why}
            if not L:
                st['non_in_tabella']+=1
                mx=MAXN.get((e,y),0)
                if n.isdigit() and mx and int(n)>mx and CNT[(e,y)]>=0.9*mx and y<2026:
                    st['legge_oltre_ultimo_numero']+=1
                    out.write(json.dumps(base|{'check':'legge_inesistente','max_num_anno':mx,'n_leggi_anno':CNT[(e,y)]},ensure_ascii=False)+'\n')
                continue
            st['in_tabella']+=1
            ds={b.get('data') for b in L if b.get('data')}
            if x['data'] and ds and x['data'] not in ds:
                # c'e' una legge con quella data? (numero sbagliato) oppure solo la data e' sbagliata
                other=[b for (ee,yy,nn),LL in TAB.items() if ee==e and yy==y for b in LL if b.get('data')==x['data']] if False else None
                st['data_diversa']+=1
                out.write(json.dumps(base|{'check':'data_diversa','date_tabella':sorted(ds)},ensure_ascii=False)+'\n')
            if x['art']:
                ma=maxart(L)
                if ma and x['art']//100>ma:
                    st['articolo_oltre_ultimo']+=1
                    out.write(json.dumps(base|{'check':'articolo_inesistente','max_art':ma,'tt_bersaglio':[b['testo_tipo'] for b in L]},ensure_ascii=False)+'\n')
    print(f,flush=True)
st={str(k):v for k,v in st.items()}; json.dump(st,open(D+'/../reg_interni_stats.json','w'),indent=1); print(json.dumps(st,indent=1))
