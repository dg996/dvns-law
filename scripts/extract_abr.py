"""Estrae il testo ORIGINALE degli atti statali abrogati che in data/acts hanno solo il guscio dell'ultima versione."""
import json, os, sys, gzip, pickle
from multiprocessing import Pool
sys.path.insert(0,os.path.dirname(__file__))
from extract import parse
C=os.environ.get('DVNS_CORPUS','corpus'); D=os.environ.get('DVNS_DATA','data')
def work(args):
    shard,items=args
    fn=f'{D}/acts_abr/s{shard:03d}.jsonl.gz'
    if os.path.exists(fn): return shard
    out=gzip.open(fn+'.part','wt')
    for x in items:
        try: o=parse(C+'/store/'+x['storage_path'])
        except Exception as e: o={'error':repr(e)[:200],'articles':[],'refs':[]}
        o.update({'codice':x['codice'],'tag':x['tag'],'urn':x.get('urn'),'frbr':x.get('frbr'),'tipo':x.get('tipo'),'data':x.get('data'),'gu_date':x.get('gu_date'),'consolidato':False})
        out.write(json.dumps(o,ensure_ascii=False)+'\n')
    out.close(); os.rename(fn+'.part',fn); return shard
if __name__=='__main__':
    os.makedirs(D+'/acts_abr',exist_ok=True)
    idx,_,_=pickle.load(open(D+'/index.pkl','rb'))
    want={k for k,v in idx.items() if v['stato']=='abrogato' and v['cons']}
    items={}
    for l in open(C+'/nm/versioni.jsonl'):
        x=json.loads(l)
        if x['codice'] in want and x['tag']=='ORIGINALE_V0' and x['codice'] not in items: items[x['codice']]=x
    print('atti',len(want),'con originale',len(items),flush=True)
    items=sorted(items.values(),key=lambda x:x['codice'])
    N=200; shards=[(i,items[i::N]) for i in range(N)]
    with Pool(6) as p:
        for i,s in enumerate(p.imap_unordered(work,shards)):
            if i%20==0: print(i,flush=True)
    print('done')
