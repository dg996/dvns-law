"""Filtri sul contesto per i candidati storici (stessi filtri del giro sul vigente)."""
import os
import json,re,sys,gzip,glob,collections,pickle
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from verify import in_quotes, mark_names_src, AMEND, idx
from datetime import date
D='data'
def load_texts(codes):
    T={}
    for f in sorted(glob.glob(D+'/acts_abr/*.gz'))+sorted(glob.glob(D+'/acts/*.gz')):
        for l in gzip.open(f,'rt'):
            j=l.find('"codice": "')
            o=json.loads(l)
            if o['codice'] in codes and o['codice'] not in T and not (f.startswith(D+'/acts/') and idx[o['codice']]['cons']): T[o['codice']]=o
    return T
def ptext(o,eid):
    for a in o['articles']:
        if a['eid']==eid: return a['text']+' '+' '.join(p['text'] for p in a['commi'])
        for p in a['commi']:
            if p['eid']==eid: return p['text']
            for q in p['points']:
                if q['eid']==eid: return q['text']
    return ''
def days(a,b):
    try: return (date.fromisoformat(b)-date.fromisoformat(a)).days
    except Exception: return None
rows=[json.loads(l) for l in open(D+'/refs_storico.jsonl')]
C=[r for r in rows if r.get('quando') in ('nascita','vita') and r['liv']!='atto']
texts=load_texts({r['src'] for r in C})
out=open(D+'/candidati_storici.jsonl','w'); c=collections.Counter()
for r in C:
    o=texts.get(r['src']); S=idx[r['src']]
    tx=ptext(o,r['where']) if o else ''; k=tx.find(r['text'][:40])
    win=tx[max(0,k-200):k+len(r['text'])+200] if k>=0 else tx[:500]
    why=[]
    if r.get('in_nota'): why.append('in_nota')
    if r.get('l2')!='conferma': why.append('l2_'+str(r.get('l2')))
    if k>=0 and in_quotes(tx,k): why.append('tra_virgolette')
    if mark_names_src(r.get('mark'),S): why.append('abrogato_dallo_stesso_atto')
    if AMEND.search(win): why.append('contesto_di_modifica')
    if re.search(r'abrogat|soppress|previgente|gia\' vigente|vigente prima|nel testo (vigente )?anteriore|nella formulazione',win,re.I): why.append('rinvio_storico_esplicito')
    if r['liv'].endswith('per_atto'): why.append('solo_atto_abrogato')
    g=days(r['rA'],r['dC']) if r['quando']=='nascita' else None
    r['gap_giorni']=g
    if r['quando']=='nascita' and g is not None and g<365: why.append('meno_di_un_anno')
    r['filtri']=why; r['contesto']=win
    c[(r['liv'],r['quando'],'PASSA' if not why else 'escluso')]+=1
    for w in why: c[(r['liv'],r['quando'],'x:'+w)]+=1
    out.write(json.dumps(r,ensure_ascii=False)+'\n')
for k,v in sorted(c.items()): print(v,k)
