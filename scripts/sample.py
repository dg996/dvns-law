import json,random,sys,pickle,re
sys.path.insert(0,'scripts')
from tiers import tier
from desig import show
import actstore
idx,_,_=pickle.load(open('data/index.pkl','rb'))
es,tr,n,seed=sys.argv[1],sys.argv[2],int(sys.argv[3]),int(sys.argv[4]) if len(sys.argv)>4 else 0
rows=[json.loads(l) for l in open('data/refs_resolved.jsonl')]
rows=[r for r in rows if r['esito']==es and tier(r)==tr]
random.seed(seed); smp=random.sample(rows,min(n,len(rows)))
for i,r in enumerate(smp):
    o=actstore.get(r['src']); T=idx[r['tgt']]; S=idx[r['src']]
    txt=actstore.provision_text(o,r['where'])
    k=txt.find(r['text'][:30])
    ctx=txt[max(0,k-250):k+250] if k>=0 else txt[:400]
    arts=sorted(T['arts']); a=r.get('art')
    near=[show(x) for x in arts if a and abs(x//100-a//100)<=2]
    A=T['arts'].get(a) if a else None
    print(f"#{i} {r['src']} [{S['tipo']} {S['date']} n.{S['num']}] {r['where']} -> {r['tgt']} [{T['tipo']} {T['date']} n.{T['num']}] vdate={T['vdate']} frag={r.get('frag')}")
    print('   REF:',r['text'][:120],'| mark:',r.get('mark'))
    print('   CTX:',ctx.replace('\n',' '))
    print('   target arts near:',near,'| tot',len(arts),'| commi:',[show(x) for x in sorted(A['commi'])] if A else None)
