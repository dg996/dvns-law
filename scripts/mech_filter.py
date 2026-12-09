import json,re,random,sys
FUT=re.compile(r"\b(possono|puo'|può|devono|deve|presenta(no)?|provvede(no)?|adotta(no)?|emana(no)?|trasmett(e|ono)|comunica(no)?|e' emanato|sono emanati|e' adottato|sono adottati|e' presentat[ao]|sono presentat[ei]|e' effettuat[ao]|sono effettuat[ei]|presentare|trasmettere|adottare|emanare|effettuare|provvedere|esercitare|e' esercitata|chiedere|richiedere)\b",re.I)
PAST=re.compile(r"\b(abbiano|abbia|siano stat[ei]|sia stat[ao]|sono stat[ei]|e' stat[ao]|erano|era|avevano|aveva|scadut[ei]|conclus[ei]|avvenut[ao]|intervenut[ao]|concess[ei]|emess[ei]|iscritt[ei]|versat[ei]|pagat[ei]|eseguit[ei]|presentat[ei]|maturat[ei]|chius[oaie]|acquisit[ie]|inoltrat[ae]|siansi|effettuat[ie]|comunicat[ei]|richiest[ei]|sostenut[ei]|stipulat[ei]|si interpreta)\b",re.I)
def in_q(pre): return pre.count('«')>pre.count('»') or pre.count('"')%2==1
def dp(r):
    c=r['ctx']; k=c.find(r['match']); pre=c[max(0,k-110):k]
    if in_q(c[:k]) or re.search(r'parole|sostituit|soppress',c,re.I): return False
    pre2=c[max(0,k-110):k+len(r['match'])]
    return bool(FUT.search(pre)) and not PAST.search(pre2)
def rep(r):
    m=r['match']; a,b=m.split()[0],m.split()[-1]
    FW={'il','lo','la','i','gli','le','un','una','di','a','da','in','con','su','per','tra','fra','del','dello','della','dei','degli','delle','al','allo','alla','ai','agli','alle','dal','dalla','dai','nel','nella','nei','sul','sulla','e','ed','o','che','non','si'}
    if a!=b or a not in FW: return False
    k=r['ctx'].find(m)
    if k>=0 and r['ctx'][k+len(m):k+len(m)+1]=='-': return False
    c=r['ctx']
    if '...' in c or re.search(r'\d[\d.]*\s+\d[\d.]*\s+\d',c): return False
    return True
if __name__=='__main__':
    for k,f in [('data_passata',dp),('ripetizione',rep)]:
        rows=[json.loads(l) for l in open(f'data/mech_{k}.jsonl')]
        ok=[r for r in rows if f(r)]
        json.dump(ok,open(f'data/mech_{k}_filtrati.json','w'),ensure_ascii=False)
        print('==',k,len(rows),'->',len(ok))
        random.seed(11)
        for r in random.sample(ok,min(int(sys.argv[1]),len(ok))): print(' ',r['atto'],r.get('gu',''),'|',r['match'],'|',r['ctx'][:240].replace('\n',' '))
