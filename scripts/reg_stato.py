"""Rinvii dalle leggi regionali ad articoli di atti statali: confronto con lo stato del bersaglio su Normattiva."""
import json,gzip,sys,os,collections,re
sys.path.insert(0,os.path.dirname(__file__))
from reg_common import *
from resolve_helpers import lookup, idx
from origine_date import mdate
import reg_parse as P
ABBR={'d.lgs.':'decreto legislativo','d.l.':'decreto-legge','d.p.r.':'decreto del presidente della repubblica','r.d.':'regio decreto'}
OGGI='2026-12-08'
out=open(D+'/../reg_stato_cand.jsonl','w'); st=collections.Counter()
for f in FONTI:
    A={a['chiave']:a for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt'))}
    refs=collections.defaultdict(list)
    for l in gzip.open(f'{D}/{f}.refs.jsonl.gz','rt'):
        x=json.loads(l)
        if x['k']=='stato': refs[x['src']].append(x)
    for ch,t in texts(f):
        if ch not in refs: continue
        a=A[ch]; dR=reg_date(a,t)
        _,arts=P.body(t); AT=dict(arts)
        for x in refs[ch]:
            st['rinvii']+=1
            tipo=x['tipo'].lower().replace(' ',''); tipo=ABBR.get(re.sub(r'\s','',x['tipo'].lower()),x['tipo'])
            dt,y,n=x['act']; mo=d=None
            if dt: y,mo,d=dt.split('-')
            tg,how=lookup(tipo,y,mo,d,n)
            if not tg: st['atto_non_in_corpus']+=1; continue
            T=idx[tg]; Aa=T['arts'].get(x['art'])
            if Aa is None: st['art_non_trovato']+=1; continue
            st['controllati']+=1
            rA=None; liv='art'; mk=None
            if Aa['mk']: rA,_=mdate(Aa['mk']); mk=Aa['mk']
            elif x['com'] and Aa['commi'].get(x['com']): rA,_=mdate(Aa['commi'][x['com']]); liv='comma'; mk=Aa['commi'][x['com']]
            if not rA and T['actmark']:
                rA,_=mdate(T['actmark']); liv='atto'; mk=T['actmark']
            if not rA: continue
            st['bersaglio_abrogato']+=1
            tx=AT.get(x['a'],''); k=x['pos']; win=tx[max(0,k-220):k+len(x['text'])+220]
            why=[]
            if in_quotes(tx,k): why.append('tra_virgolette')
            if AMEND.search(win): why.append('contesto_di_modifica')
            if STORICO.search(win): why.append('rinvio_storico_esplicito')
            if liv=='atto': why.append('solo_atto_abrogato')
            if not tipo_ok(x['tipo'],T['typ']): why.append('tipo_diverso')
            if in_titolo(tx,k): why.append('dentro_titolo_di_altro_atto')
            if GIA.search(win): why.append('rinvio_storico_esplicito')
            if not dR: why.append('data_citante_ignota')
            g=days(rA,dR) if dR else None
            quando='nascita' if (g is not None and g>0) else 'dopo'
            if quando=='nascita' and g<365: why.append('meno_di_un_anno')
            tt=a['testo_tipo']; sa=a['stato']
            if quando=='nascita' and tt in ('originale',) : grado='certo_storico'
            elif quando=='nascita': grado='probabile_storico'
            elif tt=='consolidato' and sa=='vigente' and f not in ('campania',): grado='certo_vigente'
            elif tt=='consolidato' and sa=='abrogato': grado='storico_abrogato'
            else: grado='probabile'
            rec={'fonte':f,'chiave':ch,'ente':a['ente'],'anno':a['anno'],'numero':reg_num(a),'dR':dR,'url':a['url'],'testo_tipo':tt,'stato':sa,
                 'a':x['a'],'c':x['c'],'text':x['text'],'tgt':tg,'art':x['art'],'com':x['com'],'liv':liv,'rA':rA,'mark':mk,'gap':g,'quando':quando,'grado':grado,'filtri':why,'contesto':win,'how':how}
            st[(grado,'PASSA' if not why else 'escluso')]+=1
            out.write(json.dumps(rec,ensure_ascii=False)+'\n')
    print(f,flush=True)
st={str(k):v for k,v in st.items()}; json.dump(st,open(D+'/../reg_stato_stats.json','w'),indent=1); print(json.dumps(st,indent=1))
