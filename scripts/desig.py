import re
LAT=['','','bis','ter','quater','quinquies','sexies','septies','octies','novies','decies','undecies','duodecies','terdecies','quaterdecies','quinquiesdecies','sexiesdecies','septiesdecies','octiesdecies','noviesdecies','vicies','viciessemel','viciesbis','viciester','viciesquater','viciesquinquies','viciessexies','viciessepties','viciesocties','viciesnovies','tricies']
LATIDX={s:i for i,s in enumerate(LAT) if s}
LATRE='|'.join(sorted((s for s in LAT if s),key=len,reverse=True))
def code(n,suf=''):
    suf=(suf or '').lower().replace('-','').replace(' ','')
    if suf and suf not in LATIDX: return None
    return int(n)*100+(LATIDX[suf] if suf else 0)
def show(c):
    n,s=divmod(c,100); return f"{n}-{LAT[s]}" if s else str(n)
RX_EID_ART=re.compile(r'^art_(\d+)(?:-?('+LATRE+r'))?$')
RX_EID_PARA=re.compile(r'__para_(\d+)(?:-?('+LATRE+r'))?$')
RX_NUM=re.compile(r'(\d+)\s*(?:-|\s)?\s*('+LATRE+r')?\b',re.I)
def art_code(eid,num):
    m=RX_EID_ART.match(eid or '')
    if m: return code(m.group(1),m.group(2))
    t=(num or '').lower()
    if 'unico' in t: return code(1)
    m=RX_NUM.search(t)
    if m: return code(m.group(1),m.group(2))
    return None
def para_code(eid,num):
    t=(num or '').strip().lower()
    m=re.match(r'^(\d+)\s*-?\s*('+LATRE+r')?\s*\.?',t)
    if m: return code(m.group(1),m.group(2)), True
    m=RX_EID_PARA.search(eid or '')
    if m: return code(m.group(1),m.group(2)), False
    return None, False
# frammenti href: art_17bis-com3ter-leta-num2
RX_FRAG=re.compile(r'^art_(\d+)?('+LATRE+r')?(?:-com(\d+)('+LATRE+r')?)?(?:-let([a-z]+))?(?:-num(\d+))?$')
def parse_frag(f):
    m=RX_FRAG.match(f or '')
    if not m or not m.group(1): return None
    return {'art':code(m.group(1),m.group(2)),'com':code(m.group(3),m.group(4)) if m.group(3) else None,'let':m.group(5),'num':m.group(6)}
