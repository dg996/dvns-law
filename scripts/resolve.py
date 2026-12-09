"""Risolve ogni rinvio <ref> degli atti statali vigenti e classifica l'esito."""
import gzip, json, glob, re, os, sys, pickle, collections
sys.path.insert(0,os.path.dirname(__file__))
from desig import art_code, para_code, parse_frag, code, LATRE, show
from index import MARK, tnorm
from lettura import leggi
NOTA=re.compile(r"\b(Not[ae]|NOT[AE])\s+(all'|alle|al)\s*(art|premess|comma)|AGGIORNAMENTO\s*\(\d+\)|-{6,}",re.I)
D=os.environ.get('DVNS_DATA','data')
idx,bykey,byyear=pickle.load(open(D+'/index.pkl','rb'))
EXT={'direttivaue','regolamento','regolamentoue','decisione','costituzione','trattato','convenzione'}
HREF=re.compile(r'^/akn/it/act/([^/]*)/([^/]*)/(\d{4})(?:-(\d\d)-(\d\d))?/([^/!#]+)/?(?:!main)?(?:#(.*))?$')
# lettura indipendente del testo del rinvio
RT_ART=re.compile(r'\bart(?:icol[oi]|t?\.)\s*(\d+)\s*[-\s]?\s*('+LATRE+r')?\b',re.I)
RT_COM=re.compile(r'\bcomm[ai]\s+(\d+)\s*[-\s]?\s*('+LATRE+r')?\b',re.I)
def lookup(typ,y,mo,d,num):
    num=num.lower().lstrip('0')
    if mo:
        c=bykey.get((f'{y}-{mo}-{d}',num))
        if c: return c[0],'data'
    c=byyear.get((y,num))
    if c:
        cands=[x for x in c if idx[x]['typ'] and (tnorm(typ) in idx[x]['typ'] or idx[x]['typ'] in tnorm(typ))]
        if len(cands)==1: return cands[0],'anno+tipo'
        if len(c)==1 and not mo: return c[0],'anno'
    return None,None
def run():
    out=open(D+'/refs_resolved.jsonl','w'); st=collections.Counter()
    for f in sorted(glob.glob(D+'/acts/*.gz')):
        for l in gzip.open(f,'rt'):
            o=json.loads(l)
            src=idx[o['codice']]
            if src['stato']!='vigente': continue
            # provvedimento abrogato nel testo vigente: escludi
            if src['actmark']: st['citante_abrogato_nel_testo']+=1; continue
            st['atti_citanti']+=1
            cmk={}; ptxt={}
            for a in o['articles']:
                ptxt[a['eid']]=a['text']
                for p in a['commi']:
                    cmk[p['eid']]=bool(MARK.search(p['text'])) and len(re.sub(r'\(\([^)]*\)\)','',p['text']).strip())<20
                    ptxt[p['eid']]=p['text']
                    for pt in p['points']: ptxt[pt['eid']]=pt['text']
            for r in o['refs']:
                st['ref_tot']+=1
                if r['quoted']: st['ref_in_testo_citato']+=1; continue
                if r['where'] is None: st['ref_fuori_articolato']+=1; continue
                w=r['where']; para=w.split('.__point')[0]
                if cmk.get(para): st['ref_in_comma_abrogato']+=1; continue
                tx=ptxt.get(w,''); k=tx.find(r['text'][:40]); nm=NOTA.search(tx)
                in_nota=bool(nm and (k<0 or nm.start()<k))
                rec={'in_nota':in_nota,'src':o['codice'],'src_cons':o['consolidato'],'src_vdate':src['vdate'],'src_date':src['date'],'where':w,'href':r['href'],'text':r['text']}
                m=HREF.match(r['href'] or '')
                if not m: rec['esito']='href_malformato'
                else:
                    typ,auth,y,mo,d,num,frag=m.groups()
                    if tnorm(typ) in EXT or (auth not in ('stato','') and auth!='stato') or tnorm(typ).endswith('ue'):
                        rec['esito']='esterno'
                    else:
                        tg,how=lookup(typ,y,mo,d,num)
                        rec['tgt']=tg; rec['how']=how
                        if not tg: rec['esito']='atto_non_in_corpus'
                        else:
                            T=idx[tg]; fr=parse_frag(frag) if frag else None
                            rec['frag']=frag
                            if frag and not fr: rec['esito']='frammento_non_interpretabile'
                            elif T['stato']=='abrogato' or T['actmark']:
                                rec['esito']='atto_abrogato'; rec['mark']=T['actmark']
                            elif not fr: rec['esito']='ok_atto'
                            else:
                                ac=fr['art']; rec['art']=ac; rec['com']=fr['com']
                                A=T['arts'].get(ac)
                                if T['err'] or not T['arts'] and not T['aarts']: rec['esito']='bersaglio_non_leggibile'
                                elif A is None:
                                    if ac in T['orig']: rec['esito']='art_solo_originale'
                                    elif ac in T['aarts']: rec['esito']='ok_art_allegato'
                                    elif T['n_attach'] and not T['aarts']: rec['esito']='non_verificabile_allegato'
                                    else: rec['esito']='art_inesistente'
                                elif A['mk']: rec['esito']='art_abrogato'; rec['mark']=A['mk']
                                elif fr['com'] is None: rec['esito']='ok_art'
                                elif fr['com'] in A['commi'] or fr['com'] in T['orig'].get(ac,()):
                                    if fr['com'] not in A['commi']: rec['esito']='ok_comma_originale'
                                    else:
                                        rec['esito']='comma_abrogato' if A['commi'][fr['com']] else 'ok_comma'
                                        if A['commi'][fr['com']]: rec['mark']=A['commi'][fr['com']]
                                elif False:
                                    rec['esito']='comma_abrogato' if A['commi'][fr['com']] else 'ok_comma'
                                    if A['commi'][fr['com']]: rec['mark']=A['commi'][fr['com']]
                                else:
                                    rec['esito']='comma_inesistente'; rec['numbered']=A['numbered']; rec['ncommi']=len(A['commi'])
                                rec['tgt_conv']=bool(re.match(r'\s*conversione',T['titolo'] or '',re.I))
                                rec['tgt_cons']=T['cons']; rec['tgt_vdate']=T['vdate']; rec['tgt_attach']=T['n_attach']
                                # seconda lettura: il testo del rinvio dice lo stesso articolo?
                                ta=[code(x,s) for x,s in RT_ART.findall(r['text'])]
                                tc=[code(x,s) for x,s in RT_COM.findall(r['text'])]
                                rec['testo_art']=(ac in ta) if ta else None
                                rec['testo_com']=(fr['com'] in tc) if (tc and fr['com']) else None
                                rec['allegato']=bool(re.search(r'allegat',r['text'],re.I))
                                L=leggi(r['text'])
                                if L is None: rec['l2']='assente'
                                else:
                                    dt,yy,nn=L['act']
                                    same_act=(nn==T['num'] and yy==(T['date'] or '')[:4] and (dt is None or dt==T['date']))
                                    same=same_act and L['art']==ac and (fr['com'] is None or L['com']==fr['com'])
                                    rec['l2']='conferma' if same else ('diverge_atto' if not same_act else 'diverge_disp')
                                    rec['l2_read']=[L['art'],L['com'],L['act']]
                st[rec['esito']]+=1
                out.write(json.dumps(rec,ensure_ascii=False)+'\n')
    json.dump(st,open(D+'/resolve_stats.json','w'),indent=1); print(st)
run()
