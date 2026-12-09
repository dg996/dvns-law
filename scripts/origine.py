"""Da dove vengono gli errori: atto che ha abrogato il bersaglio, e se il rinvio era gia' rotto quando e' stato scritto."""
import json,re,collections,sys
MESI='gennaio febbraio marzo aprile maggio giugno luglio agosto settembre ottobre novembre dicembre'.split()
RX=re.compile(r"DA(?:L|LLA|LL')\s*([A-Z.' ]+?)\s*(\d+)\s+([A-Z]+)\s+(\d{4}),?\s*N\.\s*(\d+)")
def mdate(mark):
    """data dell'atto abrogante; se 'come modificato da', conta l'ultimo atto (che ha reso efficace l'abrogazione)"""
    ms=list(RX.finditer(mark or ''))
    if not ms: return None,None
    best=None
    for m in ms:
        try: d=f"{m.group(4)}-{MESI.index(m.group(3).lower())+1:02d}-{int(m.group(2)):02d}"
        except ValueError: continue
        if best is None or d>best[0]: best=(d,m)
    if not best: return None,None
    m=ms[0]; name=f"{m.group(1).strip().title()} {int(m.group(2))} {m.group(3).lower()} {m.group(4)}, n. {m.group(5)}"
    return best[0], name
rows=[json.loads(l) for l in open('data/candidates.jsonl')]
P=[r for r in rows if not r['filtri']]
res={}
for cls in ['art_abrogato','comma_abrogato']:
  for tier in ['vig','orig']:
    S=[r for r in P if r['esito']==cls and r['tier'].startswith(tier)]
    by=collections.Counter(); when=collections.Counter(); anni=collections.Counter()
    for r in S:
        d,name=mdate(r['mark'])
        if not d: when['abrogante_non_letto']+=1; continue
        name=re.sub(r"^La ","",name); by[name]+=1
        # se il rinvio si trova in testo aggiunto da una modifica (( )) la data di scrittura e' ignota
        ctx=r.get('contesto') or ''
        if '((' in ctx and r['text'] in ctx[ctx.find('(('):]: when['scritto_da_modifica_data_ignota']+=1
        elif r['src_date']>d: when['gia_rotto_alla_nascita']+=1
        else: when['rotto_dopo']+=1; anni[int(d[:4])-int(r['src_date'][:4])]+=1
    res[f'{cls}_{tier}']={'n':len(S),'quando':dict(when),'abroganti_top':by.most_common(12),'anni_tra_rinvio_e_abrogazione_mediana':(sorted([k for k,v in anni.items() for _ in range(v)])[sum(anni.values())//2] if anni else None)}
json.dump(res,open('data/origine.json','w'),ensure_ascii=False,indent=1)
for k,v in res.items(): print(k,v['n'],v['quando'],v['anni_tra_rinvio_e_abrogazione_mediana']); print('   ',v['abroganti_top'][:6])
