"""Raccoglie gli errori pubblicabili in repo/risultati (CSV/JSON) e data/errori_db.jsonl."""
import json,csv,re,pickle,sys,collections
sys.path.insert(0,'scripts')
from desig import show
exec(open('scripts/origine.py').read().split("rows=[json")[0])   # mdate
idx,_,_=pickle.load(open('data/index.pkl','rb'))
DATA_RIF='2026-12-08'
def act(c):
    T=idx.get(c) or {}
    return {'codice':c,'tipo':T.get('tipo'),'data':T.get('date'),'numero':T.get('num'),'titolo':(T.get('titolo') or '')[:200],'url':T.get('url')}
EXTRA=[('nota_editoriale',re.compile(r"Nota al titolo|Note alle premesse|Note all'art",re.I)),
       ('rinvio_storico_come_vigente',re.compile(r"come vigente (?:al|alla|prima)",re.I)),
       ('disposizione_di_modifica',re.compile(r"^\s*(?:Al|All'|Alla|Allo|Agli|Ai|Alle)\s.{0,200}:\s*$")),
       ('nota_di_aggiornamento',re.compile(r"ha disposto \(con l'art|AGGIORNAMENTO \(\d+"))]
PREC={'art_abrogato:vig':'20/20','comma_abrogato:vig':'10/12','art_abrogato:orig':'11/12','comma_abrogato:orig':'9/10'}
SOTTO={'art_abrogato':'rinvio ad articolo abrogato','comma_abrogato':'rinvio a comma abrogato','art_inesistente':'rinvio ad articolo che non esiste','comma_inesistente':'rinvio a comma che non esiste'}
out=[]; esclusi=collections.Counter()
for l in open('data/candidates.jsonl'):
    r=json.loads(l)
    if r['filtri']: continue
    ctx=r.get('contesto') or ''
    tail=ctx.split('…')[-1]
    bad=[k for k,rx in EXTRA if rx.search(ctx if k!='disposizione_di_modifica' else tail)]
    if bad: esclusi[bad[0]]+=1; continue
    tier=r['tier'].split(':')[0]
    d,name=mdate(r.get('mark')); name=re.sub(r'^La ','',name) if name else name
    quando=None
    if d: quando='scritto_dopo_l_abrogazione' if r['src_date']>d else 'rotto_dopo'
    cls=r['esito']; key=f"{cls}:{tier}"
    livello='certo' if key=='art_abrogato:vig' else 'probabile'
    if cls in ('art_inesistente','comma_inesistente'): livello='probabile'
    out.append({'classe':'rinvio_rotto','sottotipo':SOTTO[cls],'livello':livello,
      'metodo':'prova Lean (decide +kernel) + seconda lettura indipendente del testo + verifica sul file XML ufficiale',
      'testo_citante':'vigente consolidato' if tier=='vig' else 'solo testo originale (modifiche successive non visibili)',
      'atto_citante':act(r['src']),'dove':r['where'],'rinvio':r['text'],
      'bersaglio':act(r['tgt']),'articolo':show(r['art']) if r.get('art') else None,'comma':show(r['com']) if r.get('com') else None,
      'nota_ufficiale':r.get('mark'),'atto_che_ha_rotto':name,'data_rottura':d,'quando':quando,
      'contesto':ctx[-700:],'precisione_campione':PREC.get(key),'data_riferimento':DATA_RIF})
# duplicato confermato
out.append({'classe':'numerazione','sottotipo':'due articoli con la stessa designazione','livello':'certo',
  'metodo':'prova Lean (duplicatiS) + nota ufficiale Normattiva','testo_citante':'vigente consolidato',
  'atto_citante':act('006G0171'),'dove':'art_298-bis','rinvio':'art. 298-bis (due volte)','bersaglio':None,'articolo':'298-bis','comma':None,
  'nota_ufficiale':"AGGIORNAMENTO (76): il D.Lgs. 4 marzo 2014, n. 46 ha introdotto l'art. 298-bis senza tener conto che la L. 6 agosto 2013, n. 97 aveva gia' introdotto un articolo con la medesima numerazione",
  'atto_che_ha_rotto':'D.Lgs. 4 marzo 2014, n. 46','data_rottura':'2014-03-04','quando':'rotto_dopo','contesto':None,'precisione_campione':None,'data_riferimento':DATA_RIF})
# note ufficiali che segnalano errori del legislatore
NOTE_OK={('048U0867','abrogazione_o_modifica_erronea'),('029U0658','citazione_errata'),('057U0003','abrogazione_o_modifica_erronea'),('082U0335','citazione_errata')}
for l in open('data/note_redazionali.jsonl'):
    r=json.loads(l)
    if (r['atto'],r['classe']) not in NOTE_OK: continue
    out.append({'classe':'nota_ufficiale','sottotipo':{'citazione_errata':"l'atto modificante cita la norma sbagliata",'abrogazione_o_modifica_erronea':'modifica o abrogazione applicata per errore'}[r['classe']],
      'livello':'certo','metodo':'nota ufficiale Normattiva (AGGIORNAMENTO) letta a mano','testo_citante':'vigente consolidato',
      'atto_citante':act(r['atto']),'dove':None,'rinvio':None,'bersaglio':None,'articolo':None,'comma':None,'nota_ufficiale':r['nota'][:900],
      'atto_che_ha_rotto':None,'data_rottura':None,'quando':None,'contesto':None,'precisione_campione':None,'data_riferimento':DATA_RIF})
# controlli meccanici
for f,sotto,prec in [('data/mech_data_passata_filtrati.json','termine gia\' scaduto alla pubblicazione','16/22'),('data/mech_ripetizione_filtrati.json','parola ripetuta','20/22')]:
    for r in json.load(open(f)):
        out.append({'classe':'meccanico','sottotipo':sotto,'livello':'probabile','metodo':'script + lettura a campione','testo_citante':'vigente consolidato' if r.get('cons') else 'solo testo originale',
          'atto_citante':act(r['atto']),'dove':r.get('where'),'rinvio':r.get('match'),'bersaglio':None,'articolo':None,'comma':None,'nota_ufficiale':None,
          'atto_che_ha_rotto':None,'data_rottura':r.get('data'),'quando':'gia_alla_pubblicazione' if 'data' in r else None,'contesto':r.get('ctx'),'precisione_campione':prec,'data_riferimento':DATA_RIF})
# lint 2027
for r in json.load(open('data/lint_tu.json'))['senza_corrispondente']:
    out.append({'classe':'lint_2027','sottotipo':"dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico",'livello':'probabile',
      'metodo':'confronto con versione futura + tabella di corrispondenza dalle rubriche','testo_citante':'vigente consolidato','atto_citante':act(r['src']),'dove':r['where'],'rinvio':r['text'],
      'bersaglio':act(r['tgt']),'articolo':r['art_s'],'comma':None,'nota_ufficiale':r['mark2027'],'atto_che_ha_rotto':None,'data_rottura':'2027-01-01','quando':'futuro','contesto':None,'precisione_campione':None,'data_riferimento':DATA_RIF})
for i,o in enumerate(out): o['id']=f"E{i+1:05d}"
c=collections.Counter((o['classe'],o['sottotipo'],o['livello'],o['testo_citante']) for o in out)
for k,v in sorted(c.items()): print(v,k)
print('esclusi extra',dict(esclusi),'totale',len(out))
json.dump(out,open('repo/risultati/errori.json','w'),ensure_ascii=False,indent=1)
with open('repo/risultati/errori.csv','w',newline='') as f:
    w=csv.writer(f); cols=['id','classe','sottotipo','livello','testo_citante','citante_codice','citante','dove','rinvio','bersaglio','articolo','comma','atto_che_ha_rotto','data_rottura','quando','precisione_campione','url']
    w.writerow(cols)
    for o in out:
        a=o['atto_citante']; b=o['bersaglio'] or {}
        w.writerow([o['id'],o['classe'],o['sottotipo'],o['livello'],o['testo_citante'],a['codice'],f"{a['tipo']} {a['data']} n. {a['numero']}",o['dove'],o['rinvio'],
                    (f"{b.get('tipo')} {b.get('data')} n. {b.get('numero')}" if b else ''),o['articolo'],o['comma'],o['atto_che_ha_rotto'],o['data_rottura'],o['quando'],o['precisione_campione'],a['url']])
with open('data/errori_db.jsonl','w') as f:
    for o in out: f.write(json.dumps(o,ensure_ascii=False)+'\n')
