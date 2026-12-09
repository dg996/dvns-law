import gzip,json,glob,os,pickle
D=os.environ.get('DVNS_DATA','data')
def shardmap():
    f=D+'/shardmap.pkl'
    if os.path.exists(f): return pickle.load(open(f,'rb'))
    m={}
    for fn in glob.glob(D+'/acts/*.gz'):
        for l in gzip.open(fn,'rt'): m[json.loads(l)['codice']]=fn
    pickle.dump(m,open(f,'wb')); return m
_m=None; _cache={}
def get(cod):
    global _m
    if _m is None: _m=shardmap()
    fn=_m[cod]
    if fn not in _cache:
        if len(_cache)>30: _cache.clear()
        _cache[fn]={json.loads(l)['codice']:l for l in gzip.open(fn,'rt')}
    return json.loads(_cache[fn][cod])
def provision_text(o,eid):
    for a in o['articles']:
        if a['eid']==eid: return a['text']+' '+' '.join(p['text'] for p in a['commi'])
        for p in a['commi']:
            if p['eid']==eid: return p['text']
            for pt in p['points']:
                if pt['eid']==eid: return pt['text']
    return ''
