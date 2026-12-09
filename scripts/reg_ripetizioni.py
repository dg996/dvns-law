"""Parole (o coppie di parole) ripetute di seguito nei testi regionali: stesso controllo del giro statale."""
import os
import json,re,sys,collections,random,gzip
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from reg_common import FONTI,D,texts,in_quotes
import reg_parse as P
FW={'il','lo','la','i','gli','le','un','una','di','a','da','in','con','su','per','tra','fra','del','dello','della','dei','degli','delle','al','allo','alla','ai','agli','alle','dal','dalla','dai','nel','nella','nei','sul','sulla','e','ed','o','che','non','si'}
R1=re.compile(r"\b([a-zàèéìòù']{1,})\s+\1\b",re.I)
R2=re.compile(r"\b([a-zàèéìòù']{2,}\s+[a-zàèéìòù']{2,})\s+\1\b",re.I)
out=[]; st=collections.Counter()
for f in FONTI:
    if f in ('bolzano_taa','campania'): continue
    A={a['chiave']:a for a in json.load(gzip.open(f'{D}/{f}.acts.json.gz','rt'))}
    for ch,t in texts(f):
        a=A[ch]; _,arts=P.body(t)
        for ac,at in arts:
            full=' '.join(at.split())
            for rx,kind in ((R1,'parola'),(R2,'coppia')):
                for m in rx.finditer(full):
                    g=m.group(1); w=g.lower().split()
                    if kind=='parola' and (w[0] not in FW): continue
                    if kind=='coppia' and not (w[0] in FW or w[1] in FW): continue
                    c=full[max(0,m.start()-140):m.end()+140]; k=m.start()-max(0,m.start()-140)
                    if in_quotes(full[:m.start()][-600:],len(full[:m.start()][-600:])): continue
                    if '...' in c or re.search(r'\d[\d.]*\s+\d[\d.]*\s+\d',c) or full[m.end():m.end()+1]=='-': continue
                    if re.search(r'\b(e|o)\s+\1\b',m.group(0)) and kind=='parola' and w[0] in ('e','o') and re.search(r'\b[a-z]\)\s*$',full[:m.start()][-6:]): continue
                    st[(f,kind)]+=1
                    out.append({'fonte':f,'chiave':ch,'ente':a['ente'],'url':a['url'],'testo_tipo':a['testo_tipo'],'stato':a['stato'],'a':ac,'match':m.group(0),'tipo':kind,'ctx':c})
json.dump(out,open('data/reg_ripetizioni.json','w'),ensure_ascii=False)
print(len(out),collections.Counter(r['fonte'] for r in out).most_common(25))
random.seed(91)
for r in random.sample(out,30): print(r['fonte'],r['chiave'],r['testo_tipo'],'|',r['match'],'|',r['ctx'][60:260])
