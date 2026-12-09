import json,collections
E=json.load(open('repo/risultati/errori.json'))
R={'totale':len(E),'per_livello':collections.Counter(e['livello'] for e in E)}
rr=[e for e in E if e['classe']=='rinvio_rotto']
for liv in ['certo','probabile']:
    S=[e for e in rr if e['livello']==liv]
    R[f'rinvii_{liv}']={'n':len(S),'atti_citanti':len({e['atto_citante']['codice'] for e in S}),'quando':collections.Counter(e['quando'] for e in S),
       'atti_che_hanno_rotto':len({e['atto_che_ha_rotto'] for e in S}),'top_atti_che_hanno_rotto':collections.Counter(e['atto_che_ha_rotto'] for e in S).most_common(10),
       'top_bersagli':collections.Counter(f"{e['bersaglio']['tipo']} {e['bersaglio']['data']} n. {e['bersaglio']['numero']} art. {e['articolo']}" for e in S).most_common(10)}
R['tabella']=collections.Counter(f"{e['classe']} | {e['sottotipo']} | {e['livello']} | {e['testo_citante']}" for e in E)
for k in ['lean','lint','mech','resolve']: pass
R['lean']=json.load(open('data/gen_stats.json'))
R['resolve']=json.load(open('data/resolve_stats.json'))
R['mech']=json.load(open('data/mech_stats.json'))
R['lint_2027']=json.load(open('data/lint_tu.json'))['esiti']
json.dump(R,open('repo/risultati/riepilogo.json','w'),ensure_ascii=False,indent=1)
print(json.dumps({k:R[k] for k in ['per_livello','rinvii_certo','rinvii_probabile']},ensure_ascii=False,indent=1)[:3500])
print(R['lean'])
