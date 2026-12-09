import os
"""Cerca nelle note ufficiali di Normattiva (AGGIORNAMENTO) le segnalazioni di errori del legislatore."""
import json,gzip,re,pickle,collections
idx,_,_=pickle.load(open('data/index.pkl','rb'))
PICK=json.load(open('data/picked.json'))
PAT={
 'numerazione_duplicata': r"medesima numerazione|stessa numerazione|numerazione gia'? (?:utilizzata|attribuita|presente)",
 'senza_tener_conto': r"senza tener conto",
 'citazione_errata': r"citando erroneamente|erroneamente (?:indicat|citat|riferit|richiamat)|anziche'? (?:al|all'|alla|il|l'|la)\s*(?:art|comma|present)",
 'abrogazione_o_modifica_erronea': r"erroneamente (?:abrogat|apportat|modificat|sostituit|soppress|inserit)",
 'modifica_non_eseguibile': r"non (?:e'|sono) stat[aei] (?:riportat|eseguit|recepit)[aei]|non (?:e'|risulta) (?:materialmente )?eseguibile|non ha potuto avere attuazione|non puo' trovare applicazione in quanto",
 'refuso_errore_materiale': r"per mero errore|refuso|errore materiale",
}
out=open('data/note_redazionali.jsonl','w'); st=collections.Counter(); atti=collections.defaultdict(set); nnote=0; natti=0
SPLIT=re.compile(r"AGGIORNAMENTO\s*\(\d+[a-z]?\)")
for c,T in idx.items():
    if T.get('stato')!='vigente' or not T.get('cons'): continue
    try: b=gzip.open(f'{os.environ.get("DVNS_CORPUS","corpus")}/store/normattiva/{c}/{PICK[c]}.xml.gz').read().decode('utf-8','replace')
    except Exception: continue
    t=re.sub(r'\s+',' ',re.sub(r'<[^>]+>',' ',b[b.find('<body'):]))
    starts=[m.start() for m in SPLIT.finditer(t)]
    if starts: natti+=1
    for i,s0 in enumerate(starts):
        e=starts[i+1] if i+1<len(starts) else len(t)
        seg=t[s0:e]; m2=re.search(r"\s(?:Art\.|ARTICOLO|Articolo)\s+\d|-{5,}",seg[20:])
        if m2: seg=seg[:20+m2.start()]
        nnote+=1
        for k,p in PAT.items():
            if re.search(p,seg,re.I):
                st[k]+=1; atti[k].add(c)
                out.write(json.dumps({'atto':c,'classe':k,'nota':seg[:1500]},ensure_ascii=False)+'\n')
print('note AGGIORNAMENTO lette',nnote,'in atti',natti)
print({k:(st[k],len(atti[k])) for k in PAT})
