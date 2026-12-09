import os
"""Lint 2027: per i rinvii che dal 1/1/2027 puntano a norme abrogate dai nuovi testi unici fiscali,
cerca la disposizione corrispondente indicata nella rubrica di ciascun articolo del testo unico
(clausola: 'il riferimento si intende alle corrispondenti disposizioni del presente testo unico')."""
import re,gzip,json,collections,sys,pickle
sys.path.insert(0,'scripts')
from desig import code, show, LATRE
idx,bk,_=pickle.load(open('data/index.pkl','rb'))
PICK=json.load(open('data/picked.json'))
MESI='gennaio febbraio marzo aprile maggio giugno luglio agosto settembre ottobre novembre dicembre'.split()
def txt(c):
    b=gzip.open(f"{os.environ.get('DVNS_CORPUS','corpus')}/store/normattiva/{c}/{PICK[c]}.xml.gz").read().decode('utf-8','replace')
    return re.sub(r'\s+',' ',re.sub(r'<[^>]+>',' ',b[b.find('<body'):]))
def tu_of(mark):
    m=re.search(r"DAL (D\.LGS\.|D\.P\.R\.|D\.L\.|L\.)\s*(\d+)\s+(\w+)\s+(\d{4}),\s*N\.\s*(\d+)",mark)
    if not m: return None
    d=f"{m.group(4)}-{MESI.index(m.group(3).lower())+1:02d}-{int(m.group(2)):02d}"
    c=bk.get((d,m.group(5))); return c[0] if c else None
CACHE={}
def corr(tu):
    if tu in CACHE: return CACHE[tu]
    t=txt(tu); cc=collections.defaultdict(set); has=bool(re.search(r"fanno riferimento a disposizioni espressamente abrogate|riferimenti contenuti nelle norme vigenti a disposizioni abrogate dal presente testo unico si intendono",t))
    heads=list(re.finditer(r"(?:ART\.|Art\.)\s*(\d+)(?:\s*-?\s*("+LATRE+r"))?\b\.?",t))
    for i,m in enumerate(heads):
        new=code(m.group(1),m.group(2)); seg=t[m.end():heads[i+1].start() if i+1<len(heads) else len(t)][:900]
        j=seg.find('(')
        if j<0 or j>300: continue
        d=0
        for k in range(j,len(seg)):
            d+=(seg[k]=='(')-(seg[k]==')')
            if d==0: break
        for part in seg[j+1:k].split(';'):
            a=re.search(r"(\d{4}),\s*n\.\s*(\d+)",part); b2=re.search(r"n\.\s*(\d+)\s+del\s+(\d{4})",part)
            if a: key=(a.group(1),a.group(2))
            elif b2: key=(b2.group(2),b2.group(1))
            else: continue
            p=re.sub(r"\d+\s+\w+\s+\d{4},\s*n\.\s*\d+|n\.\s*\d+\s+del\s+\d{4}","",part)
            p=re.sub(r"comm[ai]\s+[\d\w\s,()-]*?(?=articol|$)","",p); p=re.sub(r"lettera\s+\w\)","",p)
            for aa in re.finditer(r"articol[oi]\s+(.*?)(?=articol|$)",p):
                for x in re.finditer(r"(?<![\w-])(\d+)(?:\s*-\s*("+LATRE+r"))?\b",aa.group(1)):
                    cc[key].add((code(x.group(1),x.group(2)),new))
    CACHE[tu]=(has,cc); return CACHE[tu]
rows=[json.loads(l) for l in open('data/lint2027.jsonl')]
st=collections.Counter(); per=collections.Counter(); esempi=[]
for r in rows:
    tu=tu_of(r['mark2027']); T=idx[r['tgt']]; key=(T['date'][:4],T['num'])
    if not tu: st['abrogante_non_trovato']+=1; continue
    has,cc=corr(tu)
    if not has: st['nessuna_clausola_di_salvezza']+=1; per[(r['tgt'],tu,'no_clausola')]+=1; continue
    olds={o for o,n in cc.get(key,())}
    if not r.get('art'):
        st['rinvio_ad_atto_intero_salvato_da_clausola' if olds else 'atto_intero_senza_tabella']+=1
    elif r['art'] in olds: st['articolo_con_corrispondente']+=1
    else:
        st['articolo_senza_corrispondente']+=1; per[(r['tgt'],tu,show(r['art']))]+=1
        esempi.append({k:r.get(k) for k in ('src','where','text','tgt','art','mark2027')}|{'art_s':show(r['art'])})
print(dict(st))
for k,v in per.most_common(30): print(v,k)
json.dump({'esiti':st,'senza_corrispondente':esempi},open('data/lint_tu.json','w'),ensure_ascii=False,indent=1)
