"""Designazioni (articoli e commi) del testo ORIGINALE per gli atti che hanno anche un testo vigente."""
import json, os, sys, gzip
from multiprocessing import Pool
sys.path.insert(0,os.path.dirname(__file__))
from extract import parse
from desig import art_code, para_code
C=os.environ.get('DVNS_CORPUS','corpus'); D=os.environ.get('DVNS_DATA','data')
def work(cod):
    p=f'{C}/store/normattiva/{cod}/ORIGINALE_V0.xml.gz'
    if not os.path.exists(p): return cod,None
    try: o=parse(p)
    except Exception: return cod,None
    arts={}
    for a in o['articles']:
        if a['quoted']: continue
        ac=art_code(a['eid'],a['num'])
        if ac is None: continue
        arts.setdefault(ac,set()).update(c for c in (para_code(p['eid'],p['num'])[0] for p in a['commi']) if c is not None)
    return cod,{str(k):sorted(v) for k,v in arts.items()}
if __name__=='__main__':
    picked=json.load(open(D+'/picked.json'))
    cods=[c for c,t in picked.items() if t.startswith('VIGENZA')]
    out={}
    with Pool(7) as p:
        for i,(c,r) in enumerate(p.imap_unordered(work,cods,chunksize=200)):
            if r is not None: out[c]=r
            if i%10000==0: print(i,flush=True)
    json.dump(out,open(D+'/orig_desig.json','w')); print('done',len(out))
