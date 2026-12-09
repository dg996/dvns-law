import json, os, sys, gzip, collections, traceback
from multiprocessing import Pool
sys.path.insert(0,os.path.dirname(__file__))
from extract import parse
DATA_RIF='2026-12-08'  # data di vigenza dell'export Normattiva
C=os.environ.get('DVNS_CORPUS','corpus'); D=os.environ.get('DVNS_DATA','data')
def pick():
    best={}
    for l in open(C+'/nm/versioni.jsonl'):
        x=json.loads(l); t=x['tag']
        if t.startswith('VIGENZA'):
            d=t.split('_')[1]
            if d>DATA_RIF: continue   # versione futura: non ancora in vigore alla data di riferimento
            key=(1,d, 0 if t.endswith('_V0') else 1)
        else: key=(0,'',0)
        cur=best.get(x['codice'])
        if cur is None or key>cur[0]: best[x['codice']]=(key,x)
    return best
def work(args):
    shard,items=args
    fn=f'{D}/acts/s{shard:03d}.jsonl.gz'
    if os.path.exists(fn): return shard
    out=gzip.open(fn+'.part','wt')
    for x in items:
        try: o=parse(C+'/store/'+x['storage_path'])
        except Exception as e: o={'error':repr(e)[:200],'articles':[],'refs':[]}
        o.update({'codice':x['codice'],'tag':x['tag'],'urn':x.get('urn'),'frbr':x.get('frbr'),'tipo':x.get('tipo'),'data':x.get('data'),'gu_date':x.get('gu_date'),'consolidato':x['tag'].startswith('VIGENZA')})
        out.write(json.dumps(o,ensure_ascii=False)+'\n')
    out.close(); os.rename(fn+'.part',fn); return shard
if __name__=='__main__':
    os.makedirs(D+'/acts',exist_ok=True)
    best=pick(); items=sorted((v[1] for v in best.values()),key=lambda x:x['codice'])
    json.dump({k:v[1]['tag'] for k,v in best.items()},open(D+'/picked.json','w'))
    N=400; shards=[(i,items[i::N]) for i in range(N)]
    with Pool(7) as p:
        for i,s in enumerate(p.imap_unordered(work,shards)):
            if i%20==0: print(i,flush=True)
    print('done')
