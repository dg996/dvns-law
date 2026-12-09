import json,collections
def tier(r):
    e=r['esito']
    if e not in ('art_inesistente','comma_inesistente','art_abrogato','comma_abrogato','atto_abrogato'): return None
    if e=='atto_abrogato':
        return ('A_vig' if r['src_cons'] else 'A_orig')+(':nota' if r.get('in_nota') else '')
    q=[]
    if r.get('in_nota'): q.append('in_nota')
    if r.get('tgt_conv') and e=='art_inesistente': q.append('legge_conversione')
    if r.get('l2')!='conferma': q.append('l2_'+str(r.get('l2')))
    if not r.get('tgt_cons'): q.append('tgt_orig')
    if r.get('allegato'): q.append('allegato')
    if e=='comma_inesistente' and not r.get('numbered'): q.append('commi_non_numerati')
    if r['src_cons'] and r.get('src_vdate') and r.get('tgt_vdate') and r['src_vdate']>r['tgt_vdate']: q.append('citante_piu_recente')
    return ('vig' if r['src_cons'] else 'orig')+':'+('CERTO' if not q else ','.join(q))
if __name__=='__main__':
    c=collections.Counter()
    for l in open('data/refs_resolved.jsonl'):
        r=json.loads(l); t=tier(r)
        if t: c[(r['esito'],t)]+=1
    for k,v in sorted(c.items()): print(v,k)
