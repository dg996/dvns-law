"""Testo semplice di ogni atto regionale, per fonte, con lo stato del testo (vigente consolidato / originale / non noto)."""
import json,re,sys,os,gzip,html,subprocess,collections
C=os.environ.get('DVNS_CORPUS','corpus'); D=os.environ.get('DVNS_DATA','data')+'/reg'
def dec(b):
    for enc in ('utf-8','cp1252'):
        try: return b.decode(enc)
        except UnicodeDecodeError: pass
    return b.decode('utf-8','replace')
def readb(p):
    p=C+'/store/'+p
    b=open(p,'rb').read()
    if p.endswith('.gz'): b=gzip.decompress(b)
    return b
def h2t(s):
    s=re.sub(r'(?is)<(script|style|head|nav|footer)\b.*?</\1>',' ',s)
    s=re.sub(r'(?i)<br\s*/?>|</(p|div|li|tr|h\d|td|article|section)>','\n',s)
    s=re.sub(r'<[^>]+>',' ',s); s=html.unescape(s)
    s=re.sub(r'[ \t\xa0]+',' ',s); s=re.sub(r'\n\s*\n+','\n',s)
    return s
def x2t(s):
    s=re.sub(r'(?is)<(meta|ndr|annessi)\b.*?</\1>',' ',s)
    s=re.sub(r'(?i)</(comma|articolo|el|en|num|rubrica|corpo|p|paragraph|point|heading|content)>','\n',s)
    return h2t(s)
def pdf2t(p):
    try: return subprocess.run(['pdftotext','-layout','-l','60',C+'/store/'+p,'-'],capture_output=True,timeout=120).stdout.decode('utf-8','replace')
    except Exception: return ''
def text_of(a):
    sp=a.get('storage_paths') or {}; f=a['fonte_id']
    for k in ('akn_bulk','nir_xml','xml'):
        if k in sp: return x2t(dec(readb(sp[k]))), k
    for k in ('main','html'):
        if k in sp: return h2t(dec(readb(sp[k]))), k
    for k in ('txt','testo_txt'):
        if k in sp: return dec(readb(sp[k])), k
    if 'pdf' in sp: return pdf2t(sp['pdf']), 'pdf'
    if 'rtf' in sp: return re.sub(r'\\[a-z]+-?\d* ?|[{}]','',dec(readb(sp['rtf']))), 'rtf'
    return None, None
def tipo_testo(a,raw_kind,t):
    f=a['fonte_id']; ex=a.get('extra') or {}
    s=(ex.get('stato_mfr') or '').upper()
    if 'VIGENTE' in s: return 'consolidato'
    if 'ORIGINALE' in s: return 'originale'
    if f=='emilia_romagna':
        m=re.search(r'tipo="(\w+)"',t[:3000]); return 'consolidato' if m and m.group(1)!='originale' else 'originale'
    if f=='toscana' and raw_kind=='akn_bulk': return 'originale'
    if re.search(r'testo coordinato|testo vigente|versione vigente',(t or '')[:3000],re.I): return 'consolidato'
    if f in ('gu_regioni','abruzzo_burat','bolzano_taa','campania'): return 'originale'
    return 'non_noto'
def run(fonte):
    out=gzip.open(f'{D}/{fonte}.jsonl.gz.part','wt'); c=collections.Counter()
    for l in open(C+'/clean/atti.jsonl'):
        a=json.loads(l)
        if a['fonte_id']!=fonte: continue
        try: t,k=text_of(a)
        except Exception as e: t,k=None,'errore'
        c[k]+=1
        if not t: c['vuoto']+=1; continue
        raw_head=t[:3000]
        if fonte=='emilia_romagna':
            raw_head=dec(readb(a['storage_paths']['nir_xml']))[:3000]
        rec={'fonte':fonte,'chiave':a['chiave'],'ente':a['ente'],'tipo':a['tipo'],'anno':a['anno'],'numero':a['numero'],'data':a['data'],'stato':a['stato'],
             'titolo':(a['titolo'] or '')[:300],'url':a['original_url'],'kind':k,'testo_tipo':tipo_testo(a,k,raw_head),'text':t}
        c[rec['testo_tipo']]+=1
        out.write(json.dumps(rec,ensure_ascii=False)+'\n')
    out.close(); os.rename(f'{D}/{fonte}.jsonl.gz.part',f'{D}/{fonte}.jsonl.gz'); print(fonte,dict(c),flush=True)
if __name__=='__main__':
    for f in sys.argv[1:]:
        if not os.path.exists(f'{D}/{f}.jsonl.gz'): run(f)
