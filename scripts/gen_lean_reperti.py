"""Genera DvnsLean/Reperti/*.lean: un teorema verificato dal kernel per ogni reperto pubblicato.
Ogni teorema applica una regola dei moduli Model, Storico o Testo ai fatti estratti dal testo ufficiale."""
import json,re,os,sys,pickle,unicodedata
sys.path.insert(0,os.path.dirname(__file__))
from desig import code as dcode
D='data'; R='repo'
OUT=R+'/DvnsLean/Reperti'; os.makedirs(OUT,exist_ok=True)
PUB=set(json.load(open(D+'/pubblicati_ids.json')))
def dc(s):
    if s is None: return 0
    if isinstance(s,int): return s
    m=re.match(r'^(\d+)(?:\s*-?\s*([a-z]+))?$',str(s).strip().lower())
    if not m: return None
    try: return dcode(m.group(1),m.group(2) or '')
    except Exception: return None
def g(d): return int(d.replace('-','')) if d else 0
def prev(d):
    import datetime; x=datetime.date.fromisoformat(d)-datetime.timedelta(days=1); return int(x.strftime('%Y%m%d'))
def name(i): return 'r_'+re.sub(r'[^A-Za-z0-9]','_',i)
def lstr(ws): return '['+', '.join(json.dumps(w,ensure_ascii=False) for w in ws)+']'
HDR='import DvnsLean.Storico\nimport DvnsLean.Testo\nset_option maxRecDepth 100000\nnamespace Dvns.Reperti\nopen Dvns Dvns.Testo\n\n'
files={}; cnt={}
def add(f,i,doc,thm):
    files.setdefault(f,[]).append(f'/-- {doc} -/\ntheorem {name(i)} : {thm} := by decide +kernel\n'); cnt[f]=cnt.get(f,0)+1
def rinvio(f,i,doc,art,com,rAtto,rArt,rCom,giorno,atteso,extra=None):
    arts=f'[⟨{art}, {rArt}, [{f"({com}, {rCom})" if com and rCom else ""}]⟩]'
    t=f'esitoAl ⟨{rAtto}, {arts}⟩ ⟨0, {art}, {com}, {giorno}⟩ = .{atteso}'
    if extra: t=f'({t}) ∧ ({extra.format(atto=f"⟨{rAtto}, {arts}⟩", r=f"⟨0, {art}, {com}, {{g}}⟩")})'
    add(f,i,doc,t)
skip=[]
GU={(x['atto'],x['where'],x['match']):x['gu'] for x in json.load(open(D+'/mech_data_passata_filtrati.json'))}
# --- giro statale vigente (v1)
idx=None
for e in json.load(open(D+'/errori_v1.json')):
    i=e['id']
    if i not in PUB: continue
    doc=f"{e['id']}: {e['atto_citante']['tipo'].lower()} {e['atto_citante']['data']} n. {e['atto_citante']['numero']}, {e['dove']}: {e['sottotipo']}"
    doc=doc.replace('-/','- /')
    if e['classe'] in('rinvio_rotto','lint_2027'):
        art=dc(e['articolo']); com=dc(e['comma'])
        if art is None or com is None: skip.append(i); continue
        if e['data_rottura'] is None:   # rinvio a disposizione che non esiste: serve l'elenco completo degli articoli
            if idx is None: idx,_,_=pickle.load(open(D+'/index.pkl','rb'))
            T=idx[e['bersaglio']['codice']]
            if 'articolo' in e['sottotipo']:
                ks=sorted(set(T['arts'])|set(T['orig'])|set(T['aarts']))
                add('StatoVigente',i,doc,f'({ks} : List Nat).contains {art} = false')
            else:
                A=T['arts'].get(art) or {}; ks=sorted(set(A.get('commi',{}))|set(T['orig'].get(art,())))
                add('StatoVigente',i,doc,f'({ks} : List Nat).contains {com} = false')
            continue
        d=g(e['data_rottura'])
        if e['classe']=='lint_2027':
            rinvio('StatoVigente',i,doc,art,0,0,20270101,0,20270101,'articoloGiaAbrogato',extra='esitoAl {atto} '+'⟨0, %d, 0, 20261208⟩ = .ok'%art); continue
        liv='comma' if 'comma' in e['sottotipo'] else 'art'
        if liv=='comma': rinvio('StatoVigente',i,doc,art,com,0,0,d,20261208,'commaGiaAbrogato')
        else: rinvio('StatoVigente',i,doc,art,0,0,d,0,20261208,'articoloGiaAbrogato')
    elif e['classe']=='meccanico' and e['sottotipo']=='parola ripetuta':
        m=e['rinvio'] if e['rinvio'] else None
        k=None
        for src in (e['citazione'] or '', e.get('contesto') or ''):
            ws=[w.strip(".,;:()«»\"").lower() for w in src.split()]
            k=next((j for j in range(len(ws)-1) if ws[j]==ws[j+1] and ws[j]),None)
            if k is not None: break
        if k is None: skip.append(i); continue
        win=ws[max(0,k-3):k+5]; pos=min(3,k)
        add('Testo',i,doc,f'{pos} ∈ ripetute {lstr(win)}')
    elif e['classe']=='meccanico':
        t=g(e['data_rottura']); p=GU.get((e['atto_citante']['codice'],e['dove'],e['rinvio']))
        if not p: skip.append(i); continue
        add('Testo',i,doc,f'scadutoAllaPubblicazione {t} {g(p)} = true')
    elif e['classe']=='numerazione':
        add('StatoVigente',i,doc,'Dvns.Numerazione.duplicatiS Dvns.Numerazione.tua = ["art 298-bis"]')
# --- blocco 1: atti abrogati
for s in json.load(open(D+'/storici_classificati.json')):
    i=s['id']
    if i not in PUB: continue
    doc=f"{i}: atto {s['src']} ({s['dC']}), {s['where']}, rinvio a {s['tgt']} art {s['art']}; classe {s['classe_storica']}"
    liv=s['liv']; art=s['art'] or 0; com=s['com'] or 0; rA=g(s['rA'])
    if s['quando']=='nascita':
        if liv=='comma': rinvio('Abrogati',i,doc,art,com,0,0,rA,g(s['dC']),'commaGiaAbrogato')
        else: rinvio('Abrogati',i,doc,art,0,0,rA,0,g(s['dC']),'articoloGiaAbrogato')
    else:
        fine=prev(s['rC']) if s['rC'] else 20261208
        at=f'⟨0, [⟨{art}, {0 if liv=="comma" else rA}, [{f"({com}, {rA})" if liv=="comma" else ""}]⟩]⟩'
        add('Abrogati',i,doc,f'rottoInVita {at} ⟨0, {art}, {com if liv=="comma" else 0}, {g(s["dC"])}⟩ {fine} = true')
# --- blocco 2: regioni, rinvii a norme statali abrogate
for r in json.load(open(D+'/reg_stato_classificati.json')):
    i=r['id']
    if i not in PUB: continue
    doc=f"{i}: {r['ente']} legge {r['anno']} n. {r['numero']}, rinvio a {r['tgt']} art {r['art']}; {r['grado']}"
    art=r['art'] or 0; com=r['com'] or 0; rA=g(r['rA']); liv=r['liv']
    day=g(r['dR']) if r['grado']=='certo_storico' else 20261208
    if liv=='comma': rinvio('Regioni',i,doc,art,com,0,0,rA,day,'commaGiaAbrogato')
    else: rinvio('Regioni',i,doc,art,0,0,rA,0,day,'articoloGiaAbrogato')
# --- date impossibili
MESI={m:k+1 for k,m in enumerate('gennaio febbraio marzo aprile maggio giugno luglio agosto settembre ottobre novembre dicembre'.split())}
for f in ('date_impossibili_stato','reg_date_impossibili'):
    for x in json.load(open(f'{D}/{f}.json')):
        i=x['id']
        if i not in PUB: continue
        d=x['data']
        m=re.match(r'(\d+)\s+(\w+)\s+(\d{4})',d)
        if m: gg,mm,aa=int(m.group(1)),MESI[m.group(2).lower()],int(m.group(3))
        else: aa,mm,gg=map(int,d.split('-'))
        add('Testo',i,f"{i}: data citata \"{x['text'][:90]}\"",f'dataValida {gg} {mm} {aa} = false')
# --- ripetizioni nei testi regionali
for x in json.load(open(D+'/reg_ripetizioni_finali.json')):
    i=x['id']
    if i not in PUB: continue
    ws=x['match'].lower().split()
    fn='ripetute' if len(ws)==2 else 'coppieRipetute'
    add('Testo',i,f"{i}: {x['ente']} {x['chiave']}: \"{x['match']}\"",f'0 ∈ {fn} {lstr(ws)}')
mods=[]
for f,th in files.items():
    hdr=HDR if f!='StatoVigente' else HDR.replace('import DvnsLean.Testo','import DvnsLean.Testo\nimport DvnsLean.Reperti.Numerazione')
    open(f'{OUT}/{f}.lean','w').write(hdr+'\n'.join(th)+'\nend Dvns.Reperti\n'); mods.append(f)
open(R+'/DvnsLean/Reperti.lean','w').write(''.join(f'import DvnsLean.Reperti.{m}\n' for m in sorted(mods)))
json.dump({'teoremi':cnt,'totale':sum(cnt.values()),'saltati':skip},open(D+'/reperti_stats.json','w'),indent=1)
print(cnt,sum(cnt.values()),'saltati',skip)
