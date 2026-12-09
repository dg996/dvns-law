"""Estrae struttura (articoli/commi/lettere), rinvii (<ref>) e testo da Akoma Ntoso Normattiva."""
import gzip, json, re, sys, os
from lxml import etree
NS='{http://docs.oasis-open.org/legaldocml/ns/akn/3.0}'
def ln(t): return t.split('}')[-1] if isinstance(t,str) else ''
def txt(e):
    return re.sub(r'\s+',' ',''.join(e.itertext())).strip()
SKIP={'num','heading'}
def own_text(e):
    # testo del nodo escludendo num/heading e figli strutturali (paragraph/point) per articoli
    parts=[]
    def rec(n):
        for c in n:
            l=ln(c.tag)
            if l in SKIP: 
                if c.tail: parts.append(c.tail); 
                continue
            if l in ('paragraph','point','article'):
                continue
            if c.text: parts.append(c.text)
            rec(c)
            if c.tail: parts.append(c.tail)
    if e.text: parts.append(e.text)
    rec(e)
    return re.sub(r'\s+',' ',''.join(parts)).strip()
def numtext(e):
    n=e.find(NS+'num')
    return re.sub(r'\s+',' ',''.join(n.itertext())).strip() if n is not None else ''
def parse(path):
    raw=gzip.open(path).read().rstrip(b' \t\r\n\x00')
    root=etree.fromstring(raw,etree.XMLParser(huge_tree=True))
    act=root[0]
    body=act.find(NS+'body')
    out={'articles':[], 'refs':[], 'n_attach':0}
    if body is None: return out
    for art in body.iter(NS+'article'):
        # articoli dentro allegati/quote (mod) sono testo citato: li marchiamo
        anc=[ln(a.tag) for a in art.iterancestors()]
        quoted=any(a in ('quotedStructure','mod','quotedText','embeddedStructure') for a in anc)
        a={'eid':art.get('eId'),'num':numtext(art),'heading':txt(art.find(NS+'heading')) if art.find(NS+'heading') is not None else '',
           'quoted':quoted,'commi':[],'text':own_text(art)}
        for p in art.iter(NS+'paragraph'):
            if p.getparent() is None: continue
            # solo commi diretti di questo articolo (non dentro testo citato)
            pa=[ln(x.tag) for x in p.iterancestors()]
            if pa.index('article')!=0 and any(z in ('quotedStructure','mod') for z in pa[:pa.index('article')]): continue
            c={'eid':p.get('eId'),'num':numtext(p),'text':own_text(p),'points':[]}
            for pt in p.iter(NS+'point'):
                c['points'].append({'eid':pt.get('eId'),'num':numtext(pt),'text':txt(pt)[:2000]})
            a['commi'].append(c)
        out['articles'].append(a)
    for r in body.iter(NS+'ref'):
        anc=list(r.iterancestors())
        where=None; quoted=False
        for x in anc:
            l=ln(x.tag)
            if l in ('quotedStructure','mod','quotedText'): quoted=True
            if where is None and l in ('point','paragraph','article') and x.get('eId'): where=x.get('eId')
        out['refs'].append({'href':r.get('href'),'text':re.sub(r'\s+',' ',''.join(r.itertext())).strip(),'where':where,'quoted':quoted})
    att=act.findall('.//'+NS+'attachment')
    out['n_attach']=len(att)
    out['attach_arts']=[]
    for at in att:
        for a2 in at.iter(NS+'article'):
            out['attach_arts'].append('E:'+(a2.get('eId') or numtext(a2)))
        for dd in at.iter(NS+'doc'):
            if dd.get('name'): out['attach_arts'].append('N:'+dd.get('name'))
    # rinvii nelle note/allegati: contati a parte
    out['n_refs_outside_body']=len(act.findall('.//'+NS+'ref'))-len(out['refs'])
    return out
if __name__=='__main__':
    o=parse(sys.argv[1]); print(json.dumps({k:(v[:3] if isinstance(v,list) else v) for k,v in o.items()},ensure_ascii=False,indent=1)[:6000]); print(len(o['articles']),len(o['refs']))
