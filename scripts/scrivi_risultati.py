"""Scrive i file in risultati/: errori, riepilogo, copertura, letture, semplificazione, peso burocratico."""
import json,csv,os,pickle,re,collections
D=os.environ.get('DVNS_DATA','data'); R=os.environ.get('DVNS_REPO','repo')+'/risultati'
P=json.load(open(D+'/pubblicati.json')); S=json.load(open(D+'/statistiche_pubblicati.json')); PS=json.load(open(D+'/pubblicati_stats.json'))
idx,_,_=pickle.load(open(D+'/index.pkl','rb'))
for p in P:
    if p['blocco']=='regionale' and p['atto_citante'].get('fonte')=='abruzzo_archivio': p['atto_citante']['fonte']='abruzzo_archivio'
json.dump(P,open(R+'/errori.json','w'),ensure_ascii=False,indent=1)
cols=['id','blocco','categoria','classe_storica','grado','ente','citante','dove','citazione','rinvio','nota_ufficiale','data_rottura','link_citante','link_bersaglio','link_abrogante','verifica','teorema_lean']
with open(R+'/errori.csv','w',newline='') as f:
    w=csv.writer(f); w.writerow(cols)
    for p in P:
        a=p['atto_citante']; cit=a.get('codice') or f"{a.get('fonte')} {a.get('anno') or ''} {a.get('numero') or a.get('chiave') or ''}".strip()
        w.writerow([p['id'],p['blocco'],p['categoria'],p.get('classe_storica',''),p['grado'],p['ente'],cit,p.get('dove'),p.get('citazione'),p.get('rinvio'),p.get('nota_ufficiale'),p.get('data_rottura'),p.get('link_citante'),p.get('link_bersaglio'),p.get('link_abrogante'),p['verifica'],p['teorema_lean']])
# note ufficiali del giro precedente: citate a parte, non contate
old=[json.loads(l) for l in open(D+'/errori_db.jsonl')] if os.path.exists(D+'/errori_db.jsonl') else []
note=[o for o in old if o.get('classe')=='nota_ufficiale']
json.dump(note,open(R+'/note_ufficiali.json','w'),ensure_ascii=False,indent=1)
# ---- copertura
cop={'universo':{'atti_statali_1861_2026':200156,'atti_statali_vigenti':76921,'atti_statali_abrogati':200156-76921,'leggi_regionali_stimate':52783,'leggi_regionali_vigenti_fine_2025':24869,'totale':252939,'vigenti_tutti_i_livelli':101790},
 'analizzati':{'statale_vigente':76844,'statale_abrogati':123234,'regionali_letti':45112,'regionali_con_articolato':31720,'regionali_vigenti_letti':20271,'regionali_raccolti':46919}}
a=cop['analizzati']; u=cop['universo']
cop['quote']={'statale_vigente':a['statale_vigente']/u['atti_statali_vigenti'],'statale_abrogati':a['statale_abrogati']/u['atti_statali_abrogati'],'regionale':a['regionali_letti']/u['leggi_regionali_stimate'],
 'regionale_con_articolato':a['regionali_con_articolato']/u['leggi_regionali_stimate'],'tutto':(a['statale_vigente']+a['statale_abrogati']+a['regionali_letti'])/u['totale'],
 'tutto_in_vigore':(a['statale_vigente']+a['regionali_vigenti_letti'])/u['vigenti_tutti_i_livelli']}
cop['note']=['Gli atti regionali letti comprendono anche alcuni regolamenti e atti delle Province autonome: la quota regionale e un ordine di grandezza.',
 'Lacune regionali: Bolzano (pagine non leggibili), Abruzzo (solo copia archiviata del sito ufficiale), Campania (nessun link per articolo), Sardegna (stato vigente non affidabile).',
 'Totali: Normattiva; Camera dei deputati, Rapporto sulla legislazione 2026, tab. 9a, piu circa 600 leggi regionali nel 2026.']
# ---- stime
C=json.load(open(D+'/confronto_reg200.json'))
pool=C['popolazione_commi_con_rinvio']; vig=pool*128/200; sc=24869/20271
lo,hi=C['wilson95']; p=C['tasso']
reg=[round(vig*x) for x in (lo,p,hi)]; regall=[round(x*sc) for x in reg]
old_cop=json.load(open(R+'/copertura.json')) if os.path.exists(R+'/copertura.json') else {}
st=(old_cop.get('stima') or {}).get('errori_stretti',{}).get('vigente_statale',[2623,6421,14258])
cop['stima']={'statale_vigente':st,'regionale_vigente_letti':reg,'regionale_vigente_tutti':regall,'tutto_vigente':[st[i]+regall[i] for i in range(3)],
 'metodo':'tasso di commi con errore stretto nella doppia lettura (statale 11/200, regionale 12/200), intervallo di Wilson al 95%, applicato ai commi con rinvii; per le Regioni riscalato ai vigenti non letti'}
json.dump(cop,open(R+'/copertura.json','w'),indent=1)
# ---- letture regionali
json.dump({'confronto':C,'lettura1':open(D+'/lettura_reg1.tsv').read(),'lettura2':open(D+'/lettura_reg2.tsv').read()},open(R+'/lettura_doppia_regioni.json','w'),ensure_ascii=False,indent=1)
# ---- semplificazione
X=json.load(open(D+'/scaduti.json'))
def link(c,art):
    T=idx.get(c) or {}; u=T.get('url') or ''
    n=re.sub(r'[^0-9a-z]','',str(art).lower().replace('art.','').replace('articolo',''))
    return (u+'~art'+n+'!vig=2026-12-08') if u and n and n!='unico' else u
scad=[{'atto':c['atto'],'titolo':(idx.get(c['atto']) or {}).get('titolo','')[:160],'articolo':c['art'],'ultimo_anno':c['anno_max'],'esempio':c['esempio'],'link':link(c['atto'],c['art'])} for c in X['filtrati']]
G=collections.defaultdict(list)
for q in P:
    if q['categoria']=='rinvio_a_norma_abrogata' and q['blocco']!='statale_abrogati': G[(q.get('nota_ufficiale') or '')[:120]].append(q['id'])
grp=sorted(([k,len(v),v[:40]] for k,v in G.items()),key=lambda x:-x[1])[:25]
sem={'rinvii_da_correggere':{'statali_vigenti':sum(1 for q in P if q['blocco']=='statale_vigente' and q['categoria'].startswith('rinvio_a')),'regionali_vigenti':sum(1 for q in P if q['blocco']=='regionale' and q['categoria']=='rinvio_a_norma_abrogata'),
   'di_cui_salvati_da_clausola':sum(1 for q in P if q['blocco']!='statale_abrogati' and q.get('classe_storica')=='salvato_da_clausola'),'per_abrogazione':grp},
 'articoli_con_soli_termini_scaduti':{'candidati':len(scad),'precisione_campione':'17/20 (secondo campione, dopo i filtri); primo campione 16/20','stima_veri':round(len(scad)*17/20),'elenco':scad},
 'catene_di_rinvii':json.load(open(D+'/catene.json')),
 'atti_mai_consolidati':'non misurato: la distinzione tra testo solo originale e testo aggiornato nella nostra copia non dice se la banca dati ufficiale offre il testo aggiornato'}
json.dump(sem,open(R+'/semplificazione.json','w'),ensure_ascii=False,indent=1)
# ---- peso burocratico
pb={'avvertenza':'Stima indiretta. Nessuna cifra in euro e attribuita agli errori trovati: le cifre in euro sono misure ufficiali citate come contesto, il collegamento con i nostri indicatori e una ipotesi.',
 'indicatori':{'atti_da_aprire_per_articolo_diretti':sem['catene_di_rinvii']['diretti'],'atti_da_aprire_entro_due_passi':sem['catene_di_rinvii']['entro_due_passi'],'rinvii_rotti_vigenti_in_materie_che_toccano_le_imprese':S['aree_imprese']},
 'misure_ufficiali':[
  {'fonte':'Piano per la semplificazione amministrativa 2010-2012 (Presidenza del Consiglio, Dipartimento della funzione pubblica)','dato':'oltre 21,5 miliardi di euro annui di oneri amministrativi misurati sulle imprese nelle materie statali; tagli per 5,5 miliardi annui','url':'https://www.funzionepubblica.gov.it/it/il-dipartimento/area-di-interesse/semplificazione/la-misurazione-degli-oneri/'},
  {'fonte':'Misurazione degli oneri amministrativi (MOA), 93 aree, stima al 31/12/2012, dati Presidenza del Consiglio riportati da CGIA','dato':'30,98 miliardi di euro annui per le PMI; lavoro e previdenza 9,94; sicurezza sul lavoro 4,60; edilizia 4,44; ambiente 3,41; fisco 2,76; privacy 2,59; prevenzione incendi 1,41; appalti 1,21','url':'https://www.diarioditalia.it/economia/burocrazia-alle-pmi-un-costo-improprio-per-31-miliardi-di-euro/'},
  {'fonte':'Dipartimento della funzione pubblica, progetto Voci (2026)','dato':'turismo: 826 milioni di euro annui, 3.613 euro medi per impresa, 73% per consulenti esterni; agroalimentare: 2,1 miliardi annui','url':'https://www.osservatoriorecovery.it/burocrazia-e-imprese-con-voci-la-pa-misura-gli-oneri-amministrativi/'}],
 'ipotesi':'Le aree con piu oneri misurati (lavoro e previdenza, ambiente, fisco) sono anche quelle con piu rinvii rotti trovati: 52+80 lavoro, 45+46 ambiente, 61+13 fisco (statali + regionali). Questo e coerente con l idea che i rinvii rotti aumentino il lavoro di consulenza, che nel turismo vale il 73% degli oneri, ma non lo misura.'}
json.dump(pb,open(R+'/peso_burocratico.json','w'),ensure_ascii=False,indent=1)
# ---- riepilogo
rie={'nome_studio':'DVNS Law','metodo':'DVNS Lean v1','data_riferimento':'2026-12-08','pubblicati':len(P),'per_blocco':S['per_blocco'],'per_blocco_categoria':S['per_blocco_categoria'],'verifica':S['per_verifica'],'esclusi':PS['esclusi'],
 'lean':json.load(open(D+'/reperti_stats.json')),'blocco1':{'classe':S['b1_classe'],'anni_rotto':S['b1_anni_rotto'],'decennio_rottura':S['b1_decennio_rottura']},'blocco2':{'ente':S['reg_ente'],'classe':S['reg_classe'],'ripetizioni_ente':S['reg_ripetizioni_ente']},
 'precisione':{'statale_vigente_rinvii':'20/20 articolo abrogato (testi consolidati), 11/12 e 9/10 (testi originali), 10/12 comma abrogato; poi conferma sul testo ufficiale in vigore','parole_ripetute_statali':'20/22','termini_scaduti':'16/22','blocco1':'15/15 su campione dopo la verifica online (24 + 20 letti prima della verifica)','regionali_rinvii':'46/47 (campioni di 30 e 20), certo_storico 7/8 letti tutti','date_impossibili':'36/36 lette tutte','ripetizioni_regionali':'23/25 su campione nuovo (campioni di taratura 20/30 e 23/30)'},
 'verifiche_a_mano':{'reperti_letti_in_questo_giro':15+44+58+36+85,'commi_letti_due_volte':200,'link_aperti_campione':'18/22 (4 pagine regionali non leggibili da qui: risposta vuota o pagina dinamica)'}}
json.dump(rie,open(R+'/riepilogo.json','w'),ensure_ascii=False,indent=1)
print(json.dumps(cop['quote'],indent=1),cop['stima'])
