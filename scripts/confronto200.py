import json,csv,collections
order=json.load(open('data/campione200_b_order.json'))
def load(f):
    d={}
    for r in csv.DictReader(open(f),delimiter='\t'): d[int(r.get('n') or r.get('pos'))]=(r['verdetto'],r['nota'])
    return d
L1=load('data/lettura1.tsv'); L2r=load('data/lettura2.tsv')
L2={order[p-1]+1:v for p,v in L2r.items()}   # posizione -> n originale
NONERR={'ok','ok_storico','rumore_dati','rumore_resolver','lacuna_corpus','falso_positivo','falso_positivo_probabile','falso_positivo_resolver','falso_positivo_dati'}
def fam(v):
    if v in NONERR: return 'nessuno'
    if 'refuso' in v: return 'refuso'
    if 'obsolesc' in v: return 'obsolescenza'
    if 'salvato' in v: return 'rinvio_superato_salvato'
    if 'abrogat' in v or v.startswith('conferma'): return 'rinvio_a_norma_abrogata'
    if v in ('nuovo_errore','errore','rinvio_sbagliato'): return 'errore_di_rinvio'
    if v in ('da_verificare','dubbio'): return 'dubbio'
    return v
rows=[]; agree=0; both=0; only1=0; only2=0
cm=collections.Counter()
for n in range(1,201):
    a=fam(L1.get(n,('ok',''))[0]); b=fam(L2.get(n,('ok',''))[0])
    s1=a!='nessuno'; s2=b!='nessuno'
    cm[(s1,s2)]+=1
    if s1 or s2: rows.append((n,a,b,L1.get(n,('',''))[1] or L2.get(n,('',''))[1]))
po=(cm[(True,True)]+cm[(False,False)])/200
p1=(cm[(True,True)]+cm[(True,False)])/200; p2=(cm[(True,True)]+cm[(False,True)])/200
pe=p1*p2+(1-p1)*(1-p2); kappa=(po-pe)/(1-pe)
print('matrice (L1,L2):',dict(cm),'accordo',round(po,3),'kappa',round(kappa,2))
fams=collections.Counter()
for n,a,b,nota in rows:
    print(n,a,'|',b,'|',nota[:110]); 
    if a==b: fams[a]+=1
print('concordi per famiglia',dict(fams))
json.dump({'matrice':{f"{k[0]}_{k[1]}":v for k,v in cm.items()},'accordo':po,'kappa':kappa,'righe':rows,'concordi':fams},open('data/confronto200.json','w'),ensure_ascii=False,indent=1)
