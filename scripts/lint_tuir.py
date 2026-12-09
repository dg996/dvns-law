import os
"""Lint TUIR 2027: per ogni rinvio vigente al d.P.R. 917/1986 cerca l'articolo corrispondente nel nuovo testo unico (d.lgs. 117/2026)."""
import re,gzip,json,collections,sys
sys.path.insert(0,'scripts')
from desig import code, show, LATRE
PICK=json.load(open('data/picked.json'))
b=gzip.open(f"{os.environ.get('DVNS_CORPUS','corpus')}/store/normattiva/26G00131/{PICK['26G00131']}.xml.gz").read().decode('utf-8','replace')
t=re.sub(r'\s+',' ',re.sub(r'<[^>]+>',' ',b[b.find('<body'):]))
corr=collections.defaultdict(set)
heads=list(re.finditer(r"ART\.\s*(\d+)(?:\s*-?\s*("+LATRE+r"))?\b",t))
for i,m in enumerate(heads):
    new=code(m.group(1),m.group(2))
    seg=t[m.end():heads[i+1].start() if i+1<len(heads) else len(t)][:700]
    j=seg.find('(')
    if j<0: continue
    d=0; k=j
    for k in range(j,len(seg)):
        d+= (seg[k]=='(') - (seg[k]==')')
        if d==0: break
    for part in seg[j+1:k].split(';'):
        if '917' not in part: continue
        part=re.sub(r"\d+\s+\w+\s+\d{4},\s*n\.\s*\d+","",part)
        part=re.sub(r"comm[ai]\s+[\d\w\s,-]*?(?=articol|$)","",part)
        part=re.sub(r"lettera\s+\w\)","",part)
        for a in re.finditer(r"articol[oi]\s+(.*?)(?=articol|$)",part):
            for x in re.finditer(r"(?<![\w-])(\d+)(?:\s*-\s*("+LATRE+r"))?\b",a.group(1)):
                corr[code(x.group(1),x.group(2))].add(new)
print('articoli TUIR 1986 con corrispondente',len(corr))
rows=[json.loads(l) for l in open('data/lint2027.jsonl')]
rows=[r for r in rows if r['tgt']=='086U0917']
st=collections.Counter(); senza=collections.Counter()
for r in rows:
    a=r.get('art')
    if not a: st['rinvio_al_testo_unico_intero']+=1
    elif a in corr: st['articolo_con_corrispondente']+=1
    else: st['articolo_senza_corrispondente']+=1; senza[a]+=1
print(dict(st)); print([(show(a),n) for a,n in senza.most_common(20)])
json.dump({'corrispondenze':{show(k):[show(x) for x in sorted(v)] for k,v in sorted(corr.items())},'esiti':st,'senza':{show(a):n for a,n in senza.items()}},open('data/lint_tuir.json','w'),indent=1)
