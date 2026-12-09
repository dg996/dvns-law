"""Genera i moduli Lean: un valore per ogni atto bersaglio e un teorema per ogni lista di rinvii."""
import json, pickle, os, sys, collections, re, shutil, time
sys.path.insert(0,os.path.dirname(__file__))
D=os.environ.get('DVNS_DATA','data'); R=os.environ.get('DVNS_REPO','.')
idx,_,_=pickle.load(open(D+'/index.pkl','rb'))
SUB=sys.argv[1] if len(sys.argv)>1 else None   # 'sample' per un sottoinsieme
def tree(keys):
    keys=sorted(set(keys))
    def b(lo,hi):
        if lo>=hi: return '.leaf'
        m=(lo+hi)//2
        return f'(.node {b(lo,m)} {keys[m]} {b(m+1,hi)})'
    return b(0,len(keys))
def verif(T): return not T['err'] and bool(T['arts'] or T['aarts'])
def aabr(T): return T['stato']=='abrogato' or bool(T['actmark'])
def lean_esito(T,art,com):
    if aabr(T): return 'attoAbrogato'
    if art==0: return 'ok'
    if not verif(T): return 'nonVerificabile'
    A=T['arts'].get(art)
    if A is None:
        if art in T['orig'] or art in T['aarts']: return 'ok'
        return 'nonVerificabile' if (T['n_attach'] and not T['aarts']) else 'articoloInesistente'
    if A['mk']: return 'articoloAbrogato'
    if com==0 or not A['allnum']: return 'ok'
    if A['commi'].get(com): return 'commaAbrogato'
    if com in A['commi'] or com in T['orig'].get(art,()): return 'ok'
    return 'commaInesistente'
def atto(T):
    if aabr(T):  # basta il flag: l'esito non dipende dagli articoli
        return 'Atto.mk true .leaf .leaf .leaf true false'
    arts=sorted(T['arts'])
    def at(lo,hi):
        if lo>=hi: return '.leaf'
        m=(lo+hi)//2; a=arts[m]; A=T['arts'][a]
        com=set(A['commi'])|set(T['orig'].get(a,()))
        ab=[c for c,v in A['commi'].items() if v]
        art=f"(Articolo.mk {a} {'true' if A['mk'] else 'false'} {'true' if A['allnum'] else 'false'} {tree(com) if A['allnum'] else '.leaf'} {tree(ab) if A['allnum'] else '.leaf'})"
        return f'(.node {at(lo,m)} {art} {at(m+1,hi)})'
    so=[a for a in T['orig'] if a not in T['arts']]
    return f"Atto.mk false {at(0,len(arts))} {tree(so)} {tree(T['aarts'])} {'true' if verif(T) else 'false'} {'true' if (T['n_attach'] and not T['aarts']) else 'false'}"
def name(c): return 'b_'+re.sub(r'[^A-Za-z0-9]','_',c)
def main():
    refs=collections.defaultdict(list); n=0; exp=collections.Counter(); mismatch=0
    PY2LEAN={'atto_abrogato':'attoAbrogato','art_abrogato':'articoloAbrogato','art_inesistente':'articoloInesistente','comma_abrogato':'commaAbrogato','comma_inesistente':'commaInesistente','bersaglio_non_leggibile':'nonVerificabile','non_verificabile_allegato':'nonVerificabile'}
    for i,l in enumerate(open(D+'/refs_resolved.jsonl')):
        r=json.loads(l)
        if not r.get('tgt') or r['esito']=='frammento_non_interpretabile': continue
        art=r.get('art') or 0; com=r.get('com') or 0
        T=idx[r['tgt']]; e=lean_esito(T,art,com)
        # controllo incrociato con la classificazione Python
        pe=PY2LEAN.get(r['esito'],'ok')
        if pe!=e and not (r['esito']=='comma_inesistente' and e=='ok'): mismatch+=1
        refs[r['tgt']].append((i,art,com,e)); exp[e]+=1
    print('rinvii',sum(len(v) for v in refs.values()),'bersagli',len(refs),dict(exp),'discordanze',mismatch,flush=True)
    tg=sorted(refs, key=lambda c:-len(refs[c]))
    if SUB=='sample': tg=tg[:3]+tg[-50:]
    gdir=R+'/DvnsLean/Gen'; shutil.rmtree(gdir,ignore_errors=True); os.makedirs(gdir+'/Bersagli'); os.makedirs(gdir+'/Rinvii')
    # raggruppa bersagli in moduli di dimensione simile (per numero di rinvii e di articoli)
    groups=[]; cur=[]; w=0
    for c in tg:
        cost=len(refs[c])+len(idx[c]['arts'])*3
        cur.append(c); w+=cost
        if w>12000: groups.append(cur); cur=[]; w=0
    if cur: groups.append(cur)
    mods=[]; thm=0; faults=[]
    for gi,g in enumerate(groups):
        bn=f'B{gi:04d}'; rn=f'R{gi:04d}'
        with open(f'{gdir}/Bersagli/{bn}.lean','w') as f:
            f.write('import DvnsLean.Model\nset_option maxRecDepth 200000\nnamespace Dvns.Gen\nopen Dvns\n\n')
            for c in g:
                T=idx[c]
                f.write(f"/-- {T['tipo']} {T['date']} n. {T['num']} ({c}) -/\ndef {name(c)} : Atto :=\n  {atto(T)}\n\n")
            f.write('end Dvns.Gen\n')
        with open(f'{gdir}/Rinvii/{rn}.lean','w') as f:
            f.write(f'import DvnsLean.Gen.Bersagli.{bn}\nset_option maxRecDepth 200000\nset_option maxHeartbeats 0\nnamespace Dvns.Gen\nopen Dvns\n\n')
            for c in g:
                rs=refs[c]
                for k in range(0,len(rs),1500):
                    part=rs[k:k+1500]
                    lst=', '.join(f'⟨{i},{a},{m}⟩' for i,a,m,e in part)
                    bad=[(i,e) for i,a,m,e in part if e!='ok']
                    faults+= [(i,c,e) for i,e in bad]
                    expl=', '.join(f'({i}, .{e})' for i,e in bad)
                    f.write(f"theorem r_{name(c)[2:]}_{k//1500} :\n    guasti {name(c)} [{lst}] =\n    [{expl}] := by decide +kernel\n\n")
                    thm+=1
            f.write('end Dvns.Gen\n')
        mods.append(rn)
    with open(R+'/DvnsLean/Gen.lean','w') as f:
        for m in mods: f.write(f'import DvnsLean.Gen.Rinvii.{m}\n')
    json.dump({'moduli':len(mods),'teoremi':thm,'bersagli':len(tg),'esiti':dict(exp)},open(D+'/gen_stats.json','w'))
    with open(D+'/lean_faults.jsonl','w') as f:
        for i,c,e in faults: f.write(json.dumps({'id':i,'tgt':c,'esito':e})+'\n')
    print('moduli',len(mods),'teoremi',thm)
main()
