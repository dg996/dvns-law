"""Analisi storica: rinvii negli atti statali abrogati (testo ORIGINALE) confrontati con lo stato del bersaglio nel tempo."""
import gzip, json, glob, re, os, sys, pickle, collections
sys.path.insert(0,os.path.dirname(__file__))
from desig import parse_frag, code
from index import tnorm
from lettura import leggi
from resolve_helpers import lookup, HREF, EXT, NOTA, idx
from origine_date import mdate
D=os.environ.get('DVNS_DATA','data')
def ptexts(o):
    pt={}
    for a in o['articles']:
        pt[a['eid']]=a['text']
        for p in a['commi']:
            pt[p['eid']]=p['text']
            for q in p['points']: pt[q['eid']]=q['text']
    return pt
def files():
    for f in sorted(glob.glob(D+'/acts_abr/*.gz')): yield f,True
    for f in sorted(glob.glob(D+'/acts/*.gz')): yield f,False
def run():
    out=open(D+'/refs_storico.jsonl','w'); st=collections.Counter()
    for f,isabr in files():
        for l in gzip.open(f,'rt'):
            o=json.loads(l); S=idx[o['codice']]
            if S['stato']!='abrogato': continue
            if not isabr and S['cons']: continue
            st['atti_citanti']+=1
            dC=S['date'] if S['date'] and len(S['date'])==10 else o.get('gu_date')
            rC,_=mdate(S['actmark']) if S['actmark'] else (None,None)
            pt=ptexts(o)
            st['articoli']+=len(o['articles']); st['commi']+=sum(len(a['commi']) for a in o['articles'])
            for r in o['refs']:
                st['ref_tot']+=1
                if r['quoted']: st['ref_in_testo_citato']+=1; continue
                if r['where'] is None: st['ref_fuori_articolato']+=1; continue
                m=HREF.match(r['href'] or '')
                if not m: st['href_malformato']+=1; continue
                typ,auth,y,mo,d,num,frag=m.groups()
                if tnorm(typ) in EXT or (auth not in ('stato','')) or tnorm(typ).endswith('ue'): st['esterno']+=1; continue
                tg,how=lookup(typ,y,mo,d,num)
                if not tg: st['atto_non_in_corpus']+=1; continue
                T=idx[tg]; fr=parse_frag(frag) if frag else None
                if frag and not fr: st['frammento_non_interpretabile']+=1; continue
                rec={'src':o['codice'],'dC':dC,'rC':rC,'where':r['where'],'text':r['text'],'href':r['href'],'tgt':tg}
                rT,_=mdate(T['actmark']) if T['actmark'] else (None,None)
                rec['rT']=rT
                if not fr:
                    e='atto'; rA=rT
                else:
                    ac=fr['art']; rec['art']=ac; rec['com']=fr['com']
                    A=T['arts'].get(ac)
                    if A is None: st['art_non_trovato']+=1; continue
                    rA=None; e='art'
                    if A['mk']: rA,_=mdate(A['mk']); rec['mark']=A['mk']
                    elif fr['com'] and A['commi'].get(fr['com']):
                        rA,_=mdate(A['commi'][fr['com']]); e='comma'; rec['mark']=A['commi'][fr['com']]
                    if rT and (not rA or rT<rA): rA=rT; e=e+'_per_atto'
                    if (A['mk'] or (fr['com'] and A['commi'].get(fr['com']))) and not rA: st['mark_senza_data']+=1
                rec['liv']=e; rec['rA']=rA
                st['ref_controllati']+=1
                if not rA: st['bersaglio_mai_abrogato_o_data_ignota']+=1; continue
                if dC and rA<dC: q='nascita'
                elif rC and dC and dC<=rA<rC: q='vita'
                else: q='dopo_o_ignoto'
                rec['quando']=q; st[(e,q).__str__()]+=1
                tx=pt.get(r['where'],''); k=tx.find(r['text'][:40]); nm=NOTA.search(tx)
                rec['in_nota']=bool(nm and (k<0 or nm.start()<k))
                L=leggi(r['text'])
                if fr and L:
                    dt,yy,nn=L['act']; same_act=(nn==T['num'] and yy==(T['date'] or '')[:4] and (dt is None or dt==T['date']))
                    rec['l2']='conferma' if (same_act and L['art']==fr['art'] and (fr['com'] is None or L['com']==fr['com'])) else 'diverge'
                elif fr: rec['l2']='assente'
                out.write(json.dumps(rec,ensure_ascii=False)+'\n')
    st={str(k):v for k,v in st.items()}
    json.dump(st,open(D+'/resolve_storico_stats.json','w'),indent=1); print(json.dumps(st,indent=1))
run()
