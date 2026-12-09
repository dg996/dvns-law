import json,random,sys,pickle
sys.path.insert(0,'scripts')
from desig import show
idx,_,_=pickle.load(open('data/index.pkl','rb'))
es,tr,n,seed=sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4])
rows=[json.loads(l) for l in open('data/candidates.jsonl')]
rows=[r for r in rows if r['esito']==es and r['tier']==tr and not r['filtri']]
random.seed(seed)
for i,r in enumerate(random.sample(rows,min(n,len(rows)))):
    S=idx[r['src']];T=idx[r['tgt']]
    print(f"#{i} {r['src']} [{S['tipo']} {S['date']} n.{S['num']} vdate={S['vdate']}] {r['where']} -> {T['tipo']} {T['date']} n.{T['num']} art {show(r['art']) if r.get('art') else ''} com {show(r['com']) if r.get('com') else ''}")
    print('   MARK:',r.get('mark'),'| REF:',r['text'][:100]); print('   CTX:',r['contesto'][:480].replace('\n',' '))
