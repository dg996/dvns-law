"""Mette insieme i reperti pubblicabili dei tre blocchi, con le regole di pubblicazione e il teorema Lean di ciascuno."""
import json,csv,collections,re,os
D='data'; R='repo/risultati'
FC=json.load(open(D+'/fc_esiti.json'))
fc2={}
for _f in ("fc_reg4_out","fc_reg2_out","fc_reg3_out"):
  if os.path.exists(f"{D}/{_f}.jsonl"):
    for l in open(f"{D}/{_f}.jsonl"): x=json.loads(l); fc2[x["id"]]=x
fcr={json.loads(l)['id']:json.loads(l) for l in open(D+'/fc_reg_out.jsonl')}
def lean(i,f): return f'DvnsLean/Reperti/{f}.lean: r_{re.sub(r"[^A-Za-z0-9]","_",i)}'
pub=[]; esclusi=collections.Counter(); verif=collections.Counter()
# ---------- statale vigente (v1)
CAT={'rinvio ad articolo abrogato':'rinvio_a_norma_abrogata','rinvio a comma abrogato':'rinvio_a_norma_abrogata','rinvio ad articolo che non esiste':'rinvio_a_disposizione_inesistente','rinvio a comma che non esiste':'rinvio_a_disposizione_inesistente','parola ripetuta':'parola_ripetuta',"termine gia' scaduto alla pubblicazione":'termine_scaduto_alla_pubblicazione','due articoli con la stessa designazione':'numerazione_doppia'}
LEANSKIP={'E00893'}
for e in json.load(open(D+'/errori_v1.json')):
    if e.get('blocco'): continue   # file gia ricostruito
    i=e['id']
    if e['classe']=='nota_ufficiale': esclusi['v1_nota_ufficiale_non_lean']+=1; continue
    if i in LEANSKIP: esclusi['v1_rifiutato_da_lean']+=1; continue
    s=FC['fc_v1'].get(i,'manca')
    if 'bersaglio_non_confermato' in s: esclusi['v1_bersaglio_non_confermato_online']+=1; continue
    if s.startswith('online'): v='online'
    elif s=='pagina_senza_corpo' and e['testo_citante'].startswith('vigente consolidato'): v='copia_ufficiale'
    else: esclusi['v1_verifica_online_non_conclusiva']+=1; continue
    verif['statale_vigente|'+v]+=1
    cat='rinvio_che_si_rompera_il_2027' if e['classe']=='lint_2027' else CAT[e['sottotipo']]
    f='Testo' if cat in('parola_ripetuta','termine_scaduto_alla_pubblicazione') else 'StatoVigente'
    pub.append({'id':i,'blocco':'statale_vigente','categoria':cat,'grado':e['livello'],'ente':'Stato','atto_citante':e['atto_citante'],'dove':e['dove'],'citazione':e['citazione'],'rinvio':e['rinvio'],
      'bersaglio':e['bersaglio'],'nota_ufficiale':e['nota_ufficiale'],'data_rottura':e['data_rottura'],'quando':e['quando'],'link_citante':e['link_citante'],'link_bersaglio':e['link_bersaglio'],'link_abrogante':e['link_abrogante'],
      'verifica':v,'teorema_lean':lean(i,f),'testo_citante':e['testo_citante']})
# ---------- blocco 1: atti abrogati
for s in json.load(open(D+'/storici_classificati.json')):
    i=s['id']; st=FC['fc_b1'].get(i,'manca')
    if 'bersaglio_non_confermato' in st: esclusi['b1_bersaglio_non_confermato_online']+=1; continue
    if not st.startswith('online'): esclusi['b1_verifica_online_non_conclusiva']+=1; continue
    verif['statale_abrogati|online']+=1
    pub.append({'id':i,'blocco':'statale_abrogati','categoria':'rinvio_a_norma_abrogata','classe_storica':s['classe_storica'],'quando':s['quando'],'grado':'certo','ente':'Stato',
      'atto_citante':{'codice':s['src'],'data':s['dC'],'abrogato_il':s['rC']},'dove':s['where'],'citazione':s['contesto'],'rinvio':s['text'],'bersaglio':{'codice':s['tgt'],'articolo':s['art']},
      'nota_ufficiale':s['mark'],'data_rottura':s['rA'],'anni_rotto':s.get('anni_rotto'),'link_citante':s['link_citante'],'link_bersaglio':s['link_bersaglio'],'link_abrogante':s['link_abrogante'],
      'verifica':'online','teorema_lean':lean(i,'Abrogati')})
# ---------- blocco 2: regioni, rinvi a norme statali abrogate
STORICI_OK={'bolzano_taa','campania','lombardia','veneto'}
for r in json.load(open(D+'/reg_stato_classificati.json')):
    if r['grado'] not in('certo_vigente','certo_storico'): continue
    i=r['id']
    if r['grado']=='certo_storico':
        if 'sicilia' in (r['fonte']+r['chiave']).lower(): esclusi['reg_storico_falso_alla_lettura']+=1; continue
        v='lettura_manuale'
    else:
        x=fcr.get(i) or fc2.get(i)
        if x is None: esclusi['reg_non_ancora_verificato']+=1; continue
        if not x.get('bersaglio_abrogato'): esclusi['reg_bersaglio_non_confermato']+=1; continue
        if x.get('citante_ok'): v='online'
        elif x.get('citante_ok') is None or x.get('len_c',0)<8000: v='copia_ufficiale'
        else: esclusi['reg_verifica_online_non_conclusiva']+=1; continue
    verif['regionale|'+v]+=1
    pub.append({'id':i,'blocco':'regionale','categoria':'rinvio_a_norma_abrogata','classe_storica':r['classe'],'grado':'certo','ente':r['ente'],
      'atto_citante':{'fonte':r['fonte'],'anno':r['anno'],'numero':r['numero'],'data':r['dR'],'testo':r['testo_tipo'],'stato':r['stato']},'dove':f"art. {r['citante_articolo']}"+(f", comma {r['citante_comma']}" if r.get('citante_comma') else ''),
      'citazione':r['citazione'],'rinvio':r['rinvio'],'bersaglio':{'codice':r['tgt'],'articolo':r['art']},'nota_ufficiale':r['mark'],'data_rottura':r['rA'],
      'link_citante':r['link_citante'],'link_bersaglio':r['link_bersaglio'],'link_abrogante':r['link_abrogante'],'verifica':v,'teorema_lean':lean(i,'Regioni'),'nota_grado':'certo_storico: testo originale, rinvio nato rotto' if r['grado']=='certo_storico' else 'testo consolidato vigente'})
# ---------- date impossibili
for x in json.load(open(D+'/date_impossibili_stato.json')):
    st=FC['fc_date'].get(x['id'],'')
    if x['id'] in ('D009','D010'): esclusi['date_stato_in_nota_redazionale_banca_dati']+=1; continue
    if not st.startswith('online'): esclusi['date_stato_non_verificate']+=1; continue
    verif['date_stato|online']+=1
    pub.append({'id':x['id'],'blocco':'statale_vigente' if x['blocco']=='vigente' else 'statale_abrogati','categoria':'data_impossibile','grado':'certo','ente':'Stato','atto_citante':{'codice':x['src']},'dove':x['where'],
      'citazione':x['text'],'rinvio':x['text'],'data_citata':x['data'],'link_citante':x['link_citante'],'verifica':'online','teorema_lean':lean(x['id'],'Testo')})
for x in json.load(open(D+'/reg_date_impossibili.json')):
    if x['fonte']=='abruzzo_archivio': esclusi['date_regionali_copia_archiviata_solo_conteggio']+=1; continue
    v='online' if FC['fc_date'].get(x['id'],'').startswith('online') else 'lettura_manuale'
    verif['date_regionali|'+v]+=1
    pub.append({'id':x['id'],'blocco':'regionale','categoria':'data_impossibile','grado':'certo','ente':x['ente'],'atto_citante':{'fonte':x['fonte'],'chiave':x['chiave'],'testo':x['testo_tipo']},'dove':f"art. {x['a']//100}",
      'citazione':x['text'],'rinvio':x['text'],'data_citata':x['data'],'link_citante':x['url'],'verifica':v,'teorema_lean':lean(x['id'],'Testo')})
# ---------- ripetizioni regionali
for x in json.load(open(D+'/reg_ripetizioni_finali.json')):
    if x['grado']!='certo': esclusi['ripetizioni_regionali_probabili_solo_conteggio']+=1; continue
    y=fc2.get(x['id'])
    if y is None: v='copia_ufficiale'
    elif y.get('citante_ok'): v='online'
    elif y.get('len_c',0)<8000: v='copia_ufficiale'
    else: esclusi['ripetizioni_verifica_online_non_conclusiva']+=1; continue
    verif['ripetizioni_regionali|'+v]+=1
    c=x['ctx']; k=c.find(x['match'])
    pub.append({'id':x['id'],'blocco':'regionale','categoria':'parola_ripetuta','grado':'certo','ente':x['ente'],'atto_citante':{'fonte':x['fonte'],'chiave':x['chiave'],'testo':x['testo_tipo']},'dove':f"art. {x['a']//100}",
      'citazione':c[max(0,k-120):k+len(x['match'])+120].strip(),'rinvio':x['match'],'link_citante':x['url'],'verifica':v,'teorema_lean':lean(x['id'],'Testo')})
PRE=re.compile(r"\b(Vist[oaie]|Ritenut[ao]|Sentit[oaie]|Udit[oaie])\b[^.;]*$")
def preambolo(p):
    if p['categoria']!='rinvio_a_norma_abrogata': return False
    c=p['citazione'] or ''; k=c.find((p.get('rinvio') or '')[:25]); seg=c[max(0,k-200):k] if k>=0 else ''
    return bool(PRE.search(seg))
n0=len(pub); pre=[p for p in pub if preambolo(p)]
for p in pre: esclusi[p['blocco']+'_rinvio_nel_preambolo']+=1
pub=[p for p in pub if not preambolo(p)]
json.dump([p['id'] for p in pub],open(D+'/pubblicati_ids.json','w'))
C=collections.Counter((p['blocco'],p['categoria']) for p in pub)
json.dump({'totale':len(pub),'per_blocco_categoria':{f'{a}|{b}':n for (a,b),n in sorted(C.items())},'verifica':dict(verif),'esclusi':dict(esclusi)},open(D+'/pubblicati_stats.json','w'),indent=1)
json.dump(pub,open(D+'/pubblicati.json','w'),ensure_ascii=False)
print(len(pub)); print(json.dumps(json.load(open(D+'/pubblicati_stats.json')),indent=1))
