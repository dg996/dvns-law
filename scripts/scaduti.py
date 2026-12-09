"""Articoli vigenti che contengono solo termini o autorizzazioni di spesa gia scaduti: candidati all'abrogazione."""
import gzip,json,glob,re,os,sys,pickle,collections,random
sys.path.insert(0,os.path.dirname(__file__))
from desig import art_code
from lettura import MESI
D=os.environ.get('DVNS_DATA','data')
idx,_,_=pickle.load(open(D+'/index.pkl','rb'))
Y=r"((?:19|20)\d\d)"
PAT=[re.compile(r"\bentro\s+(?:e\s+non\s+oltre\s+)?il\s+\d{1,2}(?:°|º)?\s+(?:"+MESI+r")\s+"+Y,re.I),
     re.compile(r"\bfino\s+al\s+\d{1,2}(?:°|º)?\s+(?:"+MESI+r")\s+"+Y,re.I),
     re.compile(r"\bper\s+l'(?:anno|esercizio)\s+(?:finanziario\s+)?"+Y,re.I),
     re.compile(r"\bper\s+(?:gli\s+anni|il\s+(?:biennio|triennio))\s+"+Y+r"(?:\s*(?:,|e|-)\s*"+Y+r")*(?:\s*(?:e|-)\s*"+Y+r")?",re.I),
     re.compile(r"\bnell'anno\s+"+Y,re.I)]
OPEN=re.compile(r"a\s+decorrere|a\s+partire|a\s+regime|ciascun\s+anno|ogni\s+anno|anni\s+successivi|annualmente|\bdal\s+\d{1,2}?\s*(?:"+MESI+r")?\s*(?:19|20)\d\d\s+(?!al)|\bdall'anno|in\s+poi|successive\s+modificazioni\s+degli\s+importi|ABROGAT|SOPPRESS",re.I)
ANYY=re.compile(r"(?<![\d.])((?:19|20)\d\d)(?!\d)")
CIT=re.compile(r"\d{1,2}(?:°|º)?\s+(?:"+MESI+r")\s+((?:19|20)\d\d)\s*,?\s*n\.",re.I)
LIM=2023
st=collections.Counter(); cand=[]
for f in sorted(glob.glob(D+'/acts/*.gz')):
    for l in gzip.open(f,'rt'):
        o=json.loads(l); T=idx[o['codice']]
        if T['stato']!='vigente' or T['actmark'] or not o['consolidato']: continue
        st['atti']+=1
        for a in o['articles']:
            if a['quoted'] or art_code(a['eid'],a['num']) is None or not a['commi']: continue
            st['articoli']+=1
            ok=True; yrs=[]; quote=None
            for p in a['commi']:
                full=p['text']+' '+' '.join(x['text'] for x in p['points'])
                if not full.strip(): continue
                if OPEN.search(full): ok=False; break
                ys=[]; 
                for P in PAT:
                    for m in P.finditer(full):
                        ys+= [int(g) for g in m.groups() if g]; quote=quote or m.group(0)
                if not ys: ok=False; break
                cy={int(m.group(1)) for m in CIT.finditer(full)}
                other=[int(y) for y in ANYY.findall(full) if int(y) not in cy]
                if max(ys+other)>LIM: ok=False; break
                yrs+=ys
            if ok and yrs:
                st['articoli_scaduti']+=1
                cand.append({'atto':o['codice'],'art':a['num'],'eid':a['eid'],'anno_max':max(yrs),'esempio':quote,'n_commi':len(a['commi']),'testo':' '.join(p['text'] for p in a['commi'])[:700]})
json.dump({'stats':st,'candidati':cand},open(D+'/scaduti.json','w'),ensure_ascii=False)
print(st, collections.Counter(c['anno_max']//10*10 for c in cand))
random.seed(55)
for i,c in enumerate(random.sample(cand,20)): print(i,c['atto'],c['art'],c['anno_max'],'|',c['testo'][:420],'\n')
