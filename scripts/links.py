"""Link esatti Normattiva (N2Ls) per citante, bersaglio e atto abrogante, piu' la frase esatta del rinvio."""
import json,re,pickle,sys,csv
sys.path.insert(0,'scripts')
import actstore
idx,bk,_=pickle.load(open('data/index.pkl','rb'))
exec(open('scripts/origine.py').read().split("rows=[json")[0])  # RX, MESI
E=json.load(open('repo/risultati/errori.json'))
def art_suffix(s):
    if not s: return None
    m=re.match(r"(\d+)(?:[-\s.]*([a-z]+))?$",str(s).strip().lower())
    return (m.group(1)+(m.group(2) or '')) if m else None
def art_from_eid(dove):
    if not dove: return None,None
    m=re.match(r"art_([0-9]+(?:-[a-z]+)?)",dove); a=m.group(1) if m else None
    c=re.search(r"__para_([0-9]+(?:-[a-z]+)?)",dove)
    return a,(c.group(1) if c else None)
def link(url,art):
    if not url: return None
    s=art_suffix(art)
    return url+(f"~art{s}" if s else '')+"!vig=2026-12-08"
def abrogante(mark):
    ms=list(RX.finditer(mark or ''))
    if not ms: return None,None
    m=ms[0]
    try: d=f"{m.group(4)}-{MESI.index(m.group(3).lower())+1:02d}-{int(m.group(2)):02d}"
    except ValueError: return None,None
    c=bk.get((d,m.group(5)))
    if not c: return None,None
    c=[x for x in c if idx[x].get('url')]
    return (c[0], idx[c[0]]['url']) if c else (None,None)
def frase(ctx,rinvio):
    if not ctx: return None
    t=ctx.split('…')[-1] if rinvio and rinvio in ctx.split('…')[-1] else ctx
    if rinvio and rinvio in t:
        i=t.find(rinvio); a=max(t.rfind('. ',0,i),t.rfind('; ',0,i),t.rfind(': ',0,i)); a=0 if a<0 else a+2
        b=min([x for x in (t.find('. ',i+len(rinvio)),t.find('; ',i+len(rinvio))) if x>=0] or [len(t)])
        s=t[a:b+1].strip()
    else: s=t.strip()
    return s[:450]+('...' if len(s)>450 else '')
n=0
for e in E:
    a,c=art_from_eid(e.get('dove'))
    e['citante_articolo'],e['citante_comma']=a,c
    e['link_citante']=link(e['atto_citante'].get('url'),a)
    b=e.get('bersaglio') or {}
    e['link_bersaglio']=link(b.get('url'),e.get('articolo')) if b else None
    ab,u=abrogante(e.get('nota_ufficiale') if e['classe'] in ('rinvio_rotto','lint_2027') else None)
    e['abrogante_codice'],e['link_abrogante']=ab,u
    full=None
    if e.get('dove') and e['classe'] in ('rinvio_rotto','lint_2027','meccanico'):
        try: full=actstore.provision_text(actstore.get(e['atto_citante']['codice']),e['dove'])
        except Exception: full=None
    e['citazione']=frase(full if (full and e.get('rinvio') and e['rinvio'] in full) else e.get('contesto'),e.get('rinvio'))
    n+=bool(e['link_citante'])
json.dump(E,open('repo/risultati/errori.json','w'),ensure_ascii=False,indent=1)
import collections
print('link_citante',n,'con articolo',sum(1 for e in E if e['citante_articolo']),'link_bersaglio',sum(1 for e in E if e['link_bersaglio']),'link_abrogante',sum(1 for e in E if e['link_abrogante']),'citazione',sum(1 for e in E if e['citazione']))
cols=['id','classe','sottotipo','livello','testo_citante','citante','citante_articolo','citante_comma','link_citante','citazione','bersaglio','articolo','comma','link_bersaglio','atto_che_ha_rotto','link_abrogante','data_rottura','quando','precisione_campione']
with open('repo/risultati/errori.csv','w',newline='') as f:
    w=csv.writer(f); w.writerow(cols)
    for e in E:
        a=e['atto_citante']; b=e['bersaglio'] or {}
        w.writerow([e['id'],e['classe'],e['sottotipo'],e['livello'],e['testo_citante'],f"{a['tipo']} {a['data']} n. {a['numero']}",e['citante_articolo'],e['citante_comma'],e['link_citante'],e['citazione'],
          (f"{b.get('tipo')} {b.get('data')} n. {b.get('numero')}" if b else ''),e['articolo'],e['comma'],e['link_bersaglio'],e['atto_che_ha_rotto'],e['link_abrogante'],e['data_rottura'],e['quando'],e['precisione_campione']])
