"""Date impossibili nel testo dei rinvii degli atti statali (vigenti e abrogati)."""
import os
import json,re,calendar,collections,sys
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from lettura import MESI,MN
RX=re.compile(r'\b(\d{1,2})(?:°|º)?\s+('+MESI+r')\s+(\d{4})\b',re.I)
out=[]; st=collections.Counter()
for f,blk in (('data/refs_resolved.jsonl','vigente'),('data/refs_storico.jsonl','storico')):
    for l in open(f):
        r=json.loads(l); t=r.get('text') or ''
        for m in RX.finditer(t):
            st[blk]+=1
            d,mo,y=int(m.group(1)),MN[m.group(2).lower()],int(m.group(3))
            if not (1<=d<=calendar.monthrange(y,mo)[1]):
                out.append({'blocco':blk,'src':r['src'],'where':r.get('where'),'text':t,'href':r.get('href'),'data':m.group(0),'tgt':r.get('tgt')})
print(dict(st),len(out))
json.dump(out,open('data/date_impossibili_stato.json','w'),ensure_ascii=False,indent=0)
for r in out: print(r['blocco'],r['src'],r.get('where'),'|',r['text'][:90],'|',r['href'])
