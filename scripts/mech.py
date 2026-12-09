"""Passo 2: controlli meccanici sul testo (schemi sospetti) e passo 3 (note ufficiali)."""
import gzip, json, glob, re, os, sys, pickle, collections
sys.path.insert(0,os.path.dirname(__file__))
from desig import art_code, para_code, code, show, LATRE
from lettura import MN, MESI
D=os.environ.get('DVNS_DATA','data')
idx,_,_=pickle.load(open(D+'/index.pkl','rb'))
NUMW={'due':2,'tre':3,'quattro':4,'cinque':5,'sei':6,'sette':7,'otto':8,'nove':9,'dieci':10,'undici':11,'dodici':12}
R_LIRE=re.compile(r"\blire\s+(\d{1,3}(?:\.\d{3})+|\d+)(?:\s*(milion[ei]|miliard[oi]))?",re.I)
R_SEG=re.compile(r"\b(?:i|le|gli)\s+seguenti\s+("+'|'.join(NUMW)+r")\b",re.I)
R_REP=re.compile(r"\b([a-zàèéìòù']{2,})\s+\1\b",re.I)
REP_OK={'via','man','mano','tra','più','meno','si','no','ne','pian','così','nn'}
R_DATA=re.compile(r"\bentro\s+il\s+(\d{1,2})(?:°|º)?\s+("+MESI+r")\s+(\d{4})",re.I)
R_CC=re.compile(r"Corte\s+costituzionale.{0,250}?(?:ha\s+dichiarato|dichiara).{0,40}?illegittimita'?\s+costituzionale",re.I|re.S)
R_SELFC=re.compile(r"\bcomm[ai]\s+(\d+)(?:\s*-?\s*("+LATRE+r"))?\s+del\s+presente\s+articolo",re.I)
R_SELFA=re.compile(r"\bart(?:icolo|\.)\s*(\d+)(?:\s*-?\s*("+LATRE+r"))?\s*,?\s+(?:della\s+presente\s+legge|del\s+presente\s+decreto)\b",re.I)
NOTA=re.compile(r"\b(Not[ae])\s+(all'|alle|al)\s*(art|premess|comma)|AGGIORNAMENTO\s*\(\d+\)|-{6,}",re.I)
def clean(t):
    m=NOTA.search(t); return t[:m.start()] if m else t
def gu(T): return T.get('gu') or T['date']
if __name__!='__main__': raise SystemExit
out={k:open(f'{D}/mech_{k}.jsonl','w') for k in ['lire','conteggio','ripetizione','data_passata','corte_cost','autorinvio','numerazione']}
st=collections.Counter()
for f in sorted(glob.glob(D+'/acts/*.gz')):
    for l in gzip.open(f,'rt'):
        o=json.loads(l); T=idx[o['codice']]
        if T['stato']!='vigente' or T['actmark']: continue
        cons=o['consolidato']; st['atti']+=1; st['atti_cons' if cons else 'atti_orig']+=1
        base={'atto':o['codice'],'cons':cons}
        # struttura: designazioni nell'ordine del testo
        seq=[]
        for a in o['articles']:
            if a['quoted']: continue
            ac=art_code(a['eid'],a['num'])
            if ac is None: continue
            seq.append(ac); st['articoli']+=1
            cseq=[]; alln=bool(a['commi'])
            for p in a['commi']:
                pc,isn=para_code(p['eid'],p['num']); alln&=isn
                if pc is not None: cseq.append(pc)
                st['commi']+=1; st['lettere']+=len(p['points'])
                tx=clean(p['text']); full=tx+' '+' '.join(clean(x['text']) for x in p['points'])
                w=p['eid']
                for m in R_LIRE.finditer(full):
                    out['lire'].write(json.dumps({**base,'where':w,'match':m.group(0),'ctx':full[max(0,m.start()-150):m.end()+100]},ensure_ascii=False)+'\n'); st['lire']+=1
                m=R_SEG.search(full)
                if m:
                    n=NUMW[m.group(1).lower()]; st['conteggi_annunciati']+=1
                    direct=[x for x in p['points'] if x['eid'] and x['eid'].count('__point')==1]
                    if direct and m.start()<len(tx):
                        cnt=len(direct); how='lettere_strutturate'
                    else:
                        rest=full[m.end():]
                        # elenco in linea: a) b) c) ... oppure 1) 2) 3) consecutivi
                        cnt=0; how='elenco_in_linea'
                        for sq in ('abcdefghilmnopqrstuvz', None):
                            k=0; pos=0
                            while True:
                                lab=(sq[k] if sq else str(k+1)) if (sq is None or k<len(sq)) else None
                                if lab is None: break
                                mm=re.compile(r'(?:^|[\s;:.])'+re.escape(lab)+r'\)\s').search(rest,pos)
                                if not mm or (k>0 and mm.start()-pos>1500): break
                                k+=1; pos=mm.end()
                            if k>=2: cnt=k; break
                    if cnt>=2 and cnt!=n:
                        out['conteggio'].write(json.dumps({**base,'where':w,'annunciati':n,'trovati':cnt,'come':how,'ctx':full[max(0,m.start()-100):m.start()+700]},ensure_ascii=False)+'\n'); st['conteggio']+=1
                for m in R_REP.finditer(full):
                    wd=m.group(1).lower()
                    if wd in REP_OK or wd.isdigit(): continue
                    out['ripetizione'].write(json.dumps({**base,'where':w,'match':m.group(0),'ctx':full[max(0,m.start()-120):m.end()+120]},ensure_ascii=False)+'\n'); st['ripetizione']+=1
                if not cons:
                    for m in R_DATA.finditer(full):
                        d=f"{int(m.group(3)):04d}-{MN[m.group(2).lower()]:02d}-{int(m.group(1)):02d}"
                        if gu(T) and d<gu(T):
                            out['data_passata'].write(json.dumps({**base,'where':w,'data':d,'gu':gu(T),'match':m.group(0),'ctx':full[max(0,m.start()-200):m.end()+80]},ensure_ascii=False)+'\n'); st['data_passata']+=1
                for m in R_SELFC.finditer(tx):
                    c=code(m.group(1),m.group(2)); st['autorinvii_comma']+=1
                    out['autorinvio'].write(json.dumps({**base,'where':w,'tipo':'comma','art':ac,'cit':c,'match':m.group(0),'ctx':tx[max(0,m.start()-150):m.end()+60]},ensure_ascii=False)+'\n')
                for m in R_SELFA.finditer(tx):
                    c=code(m.group(1),m.group(2)); st['autorinvii_art']+=1
                    out['autorinvio'].write(json.dumps({**base,'where':w,'tipo':'art','art':ac,'cit':c,'match':m.group(0),'ctx':tx[max(0,m.start()-150):m.end()+60]},ensure_ascii=False)+'\n')
            if alln and cseq: out['numerazione'].write(json.dumps({**base,'livello':'commi','art':ac,'seq':cseq})+'\n')
        out['numerazione'].write(json.dumps({**base,'livello':'articoli','seq':seq})+'\n')
        # passo 3: note ufficiali della Corte costituzionale nel testo vigente
        if cons:
            for a in o['articles']:
                t=a['text']+' '+' '.join(p['text'] for p in a['commi'])
                for m in R_CC.finditer(t):
                    out['corte_cost'].write(json.dumps({**base,'where':a['eid'],'ctx':t[max(0,m.start()-60):m.end()+300]},ensure_ascii=False)+'\n'); st['corte_cost']+=1
json.dump(st,open(D+'/mech_stats.json','w'),indent=1); print(dict(st))
