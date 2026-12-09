import os
"""Verifica sul testo ufficiale dei candidati guasti (filtri contro i falsi positivi noti)."""
import json, re, sys, pickle, collections
sys.path.insert(0,'scripts')
from tiers import tier
from desig import show, code, LATRE
import actstore
from lettura import MN
idx,_,_=pickle.load(open('data/index.pkl','rb'))
MESI={v:k for k,v in MN.items()}
def in_quotes(ctx,k):
    pre=ctx[:k]
    return pre.count('«')>pre.count('»') or (pre.count('"')%2==1) or pre.count('“')>pre.count('”')
def art_fulltext(o,ac):
    from desig import art_code
    return ' '.join(a['text']+' '+' '.join(p['text']+' '+' '.join(pt['text'] for pt in p['points']) for p in a['commi']) for a in o['articles'] if art_code(a['eid'],a['num'])==ac)
def suf_re(c):
    n,s=divmod(c,100)
    from desig import LAT
    return str(n)+(r'\s*-?\s*'+LAT[s] if s else r'(?![\s-]*(?:'+LATRE+r')\b)')
def mark_names_src(mark,S):
    # il marcatore di abrogazione cita l'atto citante? (es. "ABROGATO DAL D.LGS. 17 GENNAIO 2003, N. 6")
    if not mark or not S['date']: return False
    y,m,d=S['date'].split('-')
    return bool(re.search(rf"{int(d)}\s+{MESI[int(m)]}\s+{y}\s*,\s*N\.\s*{S['num']}\b",mark,re.I))
AMEND=re.compile(r'\b(modificazion|apportat|abrogat|soppress|sostituit|modificat|inserit|aggiunt|introdott|rinumerat|trasfus|ridenominat)',re.I)
import gzip, functools
PICK=json.load(open('data/picked.json'))
@functools.lru_cache(maxsize=64)
def raw(cod):
    b=gzip.open(f'{os.environ.get("DVNS_CORPUS","corpus")}/store/normattiva/{cod}/{PICK[cod]}.xml.gz').read().decode('utf-8','replace')
    i=b.find('<body'); return b[i:] if i>=0 else b
def strip(x): return re.sub(r'\s+',' ',re.sub(r'<[^>]+>',' ',x))
def raw_article(cod,ac):
    b=raw(cod); from desig import show
    eid='art_'+show(ac)
    out=[]
    for m in re.finditer(r'<article[^>]*eId="'+re.escape(eid)+r'"',b):
        j=b.find('<article',m.end()); out.append(b[m.start(): j if j>0 else len(b)])
    return strip(' '.join(out))
def check(r):
    o=actstore.get(r['src']); S=idx[r['src']]; T=idx[r['tgt']]
    tx=actstore.provision_text(o,r['where']); k=tx.find(r['text'][:40])
    why=[]
    if k>=0 and in_quotes(tx,k): why.append('tra_virgolette')
    win=tx[max(0,k-200):k+len(r['text'])+200] if k>=0 else tx
    if '__point' in r['where']:
        win=actstore.provision_text(o,r['where'].split('.__point')[0])[:300]+' … '+win
    e=r['esito']
    if e in ('art_abrogato','comma_abrogato','atto_abrogato'):
        if mark_names_src(r.get('mark') or T.get('actmark'),S): why.append('abrogato_dallo_stesso_atto')
        if AMEND.search(win): why.append('contesto_di_modifica')
        if re.search(r'abrogat|soppress|previgente|gia\' vigente|vigente prima|nel testo (vigente )?anteriore|nella formulazione',win,re.I): why.append('rinvio_storico_esplicito')
    if e=='art_abrogato':
        ra=raw_article(r['tgt'],r['art'])
        rest=re.sub(r'\(\([^)]*\)\)','',ra); rest=re.sub(r'Art(icolo|\.)\s*\d+[\s-]*[a-z]*\.?','',rest,flags=re.I).strip()
        if len(rest)>80: why.append('articolo_con_testo_nel_raw')
    if e in ('art_inesistente','comma_inesistente'):
        to=actstore.get(r['tgt'])
        if e=='art_inesistente':
            full=strip(raw(r['tgt']))
            if re.search(r'\bArt(?:icolo|\.)\s*'+suf_re(r['art'])+r'\b',full): why.append('articolo_trovato_nel_testo')
        else:
            A=T['arts'][r['art']]
            ft=raw_article(r['tgt'],r['art'])
            if re.search(r'(?:^|[\s(«"])'+suf_re(r['com'])+r'\s*\.\s',ft): why.append('comma_trovato_nel_testo')
            nums=[p['num'] for a in to['articles'] for p in a['commi'] if a['eid'] and __import__('desig').art_code(a['eid'],a['num'])==r['art']]
            if any(not n for n in nums): why.append('commi_non_tutti_numerati')
        if AMEND.search(win) and re.search(r'\b(inserit|aggiunt|introdott)',win,re.I): why.append('contesto_di_inserimento')
    return why,win
if __name__=='__main__':
    out=open('data/candidates.jsonl','w'); c=collections.Counter()
    for l in open('data/refs_resolved.jsonl'):
        r=json.loads(l); t=tier(r)
        if not t or 'CERTO' not in t: continue
        why,win=check(r); r['tier']=t; r['filtri']=why; r['contesto']=win
        c[(r['esito'],t,'PASSA' if not why else 'escluso')]+=1
        for w in why: c[(r['esito'],t,'x:'+w)]+=1
        out.write(json.dumps(r,ensure_ascii=False)+'\n')
    for k,v in sorted(c.items()): print(v,k)
