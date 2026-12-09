"""Parser dei rinvii negli atti regionali: articoli, commi, rinvii a leggi statali e regionali."""
import json,re,sys,os,gzip,collections
sys.path.insert(0,os.path.dirname(__file__))
from desig import code, LATRE
from lettura import RA, RB, MN, ORDI, _act, MESI
D=os.environ.get('DVNS_DATA','data')+'/reg'
SUF=r'(?:\s*-\s*|\s+)?('+LATRE+r')?'
HDR=re.compile(r'(?m)^[ \t]*(?:Art\.|Art|ARTICOLO|Articolo|ART\.)\s*:?\s*(\d{1,3})'+SUF+r'\b\.?')
HFIX=re.compile(r'[ \t]+(?=(?:Art\.|Articolo|ARTICOLO)\s*\d{1,3}(?:\s*-?\s*(?:'+LATRE+r'))?\.?[ \t]*(?:\n|-\s|\(|[A-Z][a-z]))')
COMMA=re.compile(r'(?<![\w,./°])(\d{1,3})'+SUF+r'\s*\.\s+(?=[A-ZÀ-Ý«"“(])')
LR=re.compile(r"\b(?:(?:art(?:icolo|\.)\s*(\d+)"+SUF+r"(?:\s*,\s*comma\s+(\d+)"+SUF+r")?\s*,?\s*(?:della|dell'|del)\s*)?)"
              r"(?:legge\s+regionale|legge\s+provinciale|l\.\s?r\.|l\.\s?p\.|L\.R\.|L\.P\.)\s*"
              r"(?:(\d{1,2})(?:°|º)?\s+("+MESI+r")\s+(\d{4})\s*,?\s*n\.\s*(\d+)|n\.\s*(\d+)\s*(?:del|/)\s*(\d{4})|(\d+)\s*/\s*(\d{4}))",re.I)
OTHER=re.compile(r"^\s*(?:\([^)]{0,200}\))?\s*,?\s*(?:della|dalla)\s+(?:Regione|Provincia)\b",re.I)
def body(t):
    t=HFIX.sub('\n',t)
    hs=list(HDR.finditer(t))
    if not hs: return t,[]
    starts=[i for i,h in enumerate(hs) if h.group(1)=='1' and not h.group(2)]
    best=None
    for i in reversed(starts):
        nxt=hs[i+1].start() if i+1<len(hs) else len(t)
        if nxt-hs[i].end()>120: best=i; break
    if best is None: best=starts[-1] if starts else 0
    arts=[]; seen=set(); last=0
    for h in hs[best:]:
        c=code(h.group(1),h.group(2) or '')
        if c is None: continue
        # accetta solo una sequenza ordinata (gli "Art." citati nel testo non sono intestazioni)
        if c in seen or c<last: continue
        arts.append((c,h.start())); seen.add(c); last=c
    out=[]
    for k,(c,s) in enumerate(arts):
        e=arts[k+1][1] if k+1<len(arts) else len(t)
        out.append((c,t[s:e]))
    return t[arts[0][1]:] if arts else t,out
def commi(at):
    cs=[]; last=0
    for m in COMMA.finditer(at):
        c=code(m.group(1),m.group(2) or '')
        if not c: continue
        if c==(last//100+1)*100 or (c//100==last//100 and c>last and last):
            cs.append((c,m.start())); last=c
    return cs
def parse(rec):
    t=rec['text']; _,arts=body(t)
    if arts and sum(len(x) for _,x in arts)/len(arts)<150: rec['_indice']=True
    A=[]; refs=[]
    for c,at in arts:
        cs=commi(at); head=at[:300]
        abro=bool(re.search(r'\b(abrogat[oa]|soppress[oa])\b',at[:400],re.I)) and len(at)<400
        A.append({'art':c,'commi':[x for x,_ in cs],'abrogato':abro,'len':len(at)})
        def where(pos):
            cm=None
            for x,s in cs:
                if s<=pos: cm=x
            return cm
        for m in LR.finditer(at):
            g=m.groups()
            if g[4]: y,n,dt=g[6],g[7],f"{int(g[6]):04d}-{MN[g[5].lower()]:02d}-{int(g[4]):02d}"
            elif g[8]: y,n,dt=g[9],g[8],None
            else: y,n,dt=g[11],g[10],None
            other=bool(OTHER.match(at[m.end():m.end()+220]))
            refs.append({'k':'reg','art':code(g[0],g[1] or '') if g[0] else None,'com':code(g[2],g[3] or '') if g[2] else None,'anno':int(y),'num':n.lstrip('0'),'data':dt,
                         'altra_regione':other,'text':m.group(0),'a':c,'c':where(m.start()),'pos':m.start()})
        for rx,form in ((RB,'B'),(RA,'A')):
            for m in rx.finditer(at):
                g=m.groups()
                if form=='B':
                    com=code(g[0],g[1] or '') if g[0] else code(ORDI[g[2].lower()]); art=code(g[3],g[4] or ''); tipo=g[5]; act=_act(g[6:12])
                else:
                    com=code(g[2],g[3] or '') if g[2] else (code(ORDI[g[4].lower()]) if g[4] else None); art=code(g[0],g[1] or ''); tipo=g[6]; act=_act(g[7:13])
                refs.append({'k':'stato','form':form,'art':art,'com':com,'tipo':tipo,'act':act,'text':m.group(0),'a':c,'c':where(m.start()),'pos':m.start()})
    return A,refs
def run(fonte):
    fi=f'{D}/{fonte}.jsonl.gz'
    acts=[]; R=gzip.open(f'{D}/{fonte}.refs.jsonl.gz','wt'); st=collections.Counter()
    for l in gzip.open(fi,'rt'):
        r=json.loads(l)
        A,refs=parse(r)
        st['atti']+=1; st['articoli']+=len(A); st['commi']+=sum(len(a['commi']) for a in A); st['rinvii_stato']+=sum(x['k']=='stato' for x in refs); st['rinvii_reg']+=sum(x['k']=='reg' for x in refs)
        if not A: st['senza_articolato']+=1
        if r.get('_indice'): st['solo_indice']+=1
        acts.append({k:r[k] for k in ('fonte','chiave','ente','tipo','anno','numero','data','stato','titolo','url','testo_tipo','kind')}|{'arts':A,'solo_indice':bool(r.get('_indice'))})
        for x in refs: x['src']=r['chiave']; R.write(json.dumps(x,ensure_ascii=False)+'\n')
    R.close(); json.dump(acts,gzip.open(f'{D}/{fonte}.acts.json.gz','wt'),ensure_ascii=False)
    print(fonte,dict(st),flush=True); return st
if __name__=='__main__':
    tot=collections.Counter()
    for f in sys.argv[1:]: tot+=run(f)
    print('TOT',dict(tot))
