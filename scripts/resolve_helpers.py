"""Risolve ogni rinvio <ref> degli atti statali vigenti e classifica l'esito."""
import gzip, json, glob, re, os, sys, pickle, collections
sys.path.insert(0,os.path.dirname(__file__))
from desig import art_code, para_code, parse_frag, code, LATRE, show
from index import MARK, tnorm
from lettura import leggi
NOTA=re.compile(r"\b(Not[ae]|NOT[AE])\s+(all'|alle|al)\s*(art|premess|comma)|AGGIORNAMENTO\s*\(\d+\)|-{6,}",re.I)
D=os.environ.get('DVNS_DATA','data')
idx,bykey,byyear=pickle.load(open(D+'/index.pkl','rb'))
EXT={'direttivaue','regolamento','regolamentoue','decisione','costituzione','trattato','convenzione'}
HREF=re.compile(r'^/akn/it/act/([^/]*)/([^/]*)/(\d{4})(?:-(\d\d)-(\d\d))?/([^/!#]+)/?(?:!main)?(?:#(.*))?$')
# lettura indipendente del testo del rinvio
RT_ART=re.compile(r'\bart(?:icol[oi]|t?\.)\s*(\d+)\s*[-\s]?\s*('+LATRE+r')?\b',re.I)
RT_COM=re.compile(r'\bcomm[ai]\s+(\d+)\s*[-\s]?\s*('+LATRE+r')?\b',re.I)
def lookup(typ,y,mo,d,num):
    num=num.lower().lstrip('0')
    if mo:
        c=bykey.get((f'{y}-{mo}-{d}',num))
        if c: return c[0],'data'
    c=byyear.get((y,num))
    if c:
        cands=[x for x in c if idx[x]['typ'] and (tnorm(typ) in idx[x]['typ'] or idx[x]['typ'] in tnorm(typ))]
        if len(cands)==1: return cands[0],'anno+tipo'
        if len(c)==1 and not mo: return c[0],'anno'
    return None,None
