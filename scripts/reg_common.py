import os
import re,gzip,json
from datetime import date
MESI='gennaio|febbraio|marzo|aprile|maggio|giugno|luglio|agosto|settembre|ottobre|novembre|dicembre'
MN={m:i+1 for i,m in enumerate(MESI.split('|'))}
D=os.environ.get('DVNS_DATA','data')+'/reg'
FONTI=['abruzzo_archivio','basilicata','bolzano_taa','calabria','campania','emilia_romagna','fvg','gu_regioni','lazio','liguria','lombardia','marche','molise','piemonte','puglia','sardegna','toscana','trento','umbria','vda','veneto']
R1=re.compile(r'(?:LEGGE\s+(?:REGIONALE|PROVINCIALE)|Legge\s+(?:regionale|provinciale))\s*(?:n\.\s*\d+\s+del\s+)?(\d{1,2})(?:°|º)?\s+('+MESI+r')\s+(\d{4})',re.I)
R2=re.compile(r'N\.\s*\d+\s+DEL\s+(\d\d)/(\d\d)/(\d{4})',re.I)
def reg_date(a,text=''):
    if a.get('data'): return a['data']
    for s in (a.get('titolo') or '', text[:3000]):
        m=R2.search(s)
        if m: return f'{m.group(3)}-{m.group(2)}-{m.group(1)}'
        m=R1.search(s)
        if m: return f'{int(m.group(3)):04d}-{MN[m.group(2).lower()]:02d}-{int(m.group(1)):02d}'
    return None
def reg_num(a):
    if a.get('numero'): return str(a['numero']).lstrip('0')
    m=re.search(r'n\.\s*(\d+)',a.get('titolo') or '',re.I)
    return m.group(1) if m else None
def days(a,b):
    try: return (date.fromisoformat(b)-date.fromisoformat(a)).days
    except Exception: return None
def in_quotes(ctx,k):
    pre=ctx[:k]
    return pre.count('«')>pre.count('»') or (pre.count('"')%2==1) or pre.count('“')>pre.count('”')
AMEND=re.compile(r'\b(modificazion|apportat|abrogat|soppress|sostituit|modificat|inserit|aggiunt|introdott|rinumerat|trasfus|ridenominat)',re.I)
STORICO=re.compile(r"abrogat|soppress|previgente|gia' vigente|già vigente|vigente prima|nel testo (vigente )?anteriore|nella formulazione|ora\s+(?:art|sostituit)|oggi\s",re.I)
def texts(f):
    for l in gzip.open(f'{D}/{f}.jsonl.gz','rt'):
        r=json.loads(l); yield r['chiave'],r['text']

GIA=re.compile(r"\bgi[aà]'?\s+(?:esercitat|attribuit|previst|operant|istituit|costituit|disciplinat)|continua(?:no)? ad avvalersi|le parole",re.I)
def in_titolo(tx,k):
    pre=tx[max(0,k-400):k]; depth=0
    for i in range(len(pre)-1,-1,-1):
        ch=pre[i]
        if ch==')': depth+=1
        elif ch=='(':
            if depth==0:
                return bool(re.search(r'(n\.\s*\d+|\d{4}|\b[A-Z]{2,}[a-z]*\.?)\s*,?\s*$',pre[:i]))
            depth-=1
    return False
TIPI={'legge':'legge','decretolegislativo':'decretolegislativo','dlgs':'decretolegislativo','decretolegge':'decretolegge','dl':'decretolegge',
 'decretodelpresidentedellarepubblica':'decretodelpresidentedellarepubblica','dpr':'decretodelpresidentedellarepubblica','regiodecreto':'regiodecreto','rd':'regiodecreto',
 'regiodecretolegge':'regiodecretolegge','regiodecretolegislativo':'regiodecretolegislativo','leggecostituzionale':'leggecostituzionale',
 'decretodelpresidentedelconsigliodeiministri':'decretodelpresidentedelconsigliodeiministri'}
def tipo_ok(testo_tipo,typ):
    t=TIPI.get(re.sub(r'[^a-z]','',testo_tipo.lower()))
    if t is None: return True
    return t==typ or (t=='legge' and typ=='leggecostituzionale')
