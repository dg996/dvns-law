"""Copertura dell'analisi e stima (estrapolazione) degli errori a scala piena. Solo numeri pubblici e conteggi."""
import json,math
def wilson(k,n,z=1.96):
    p=k/n; d=1+z*z/n; c=(p+z*z/(2*n))/d; h=z*math.sqrt(p*(1-p)/n+z*z/(4*n*n))/d; return c-h,c+h
# --- copertura (atti)
stato_tot=200156; stato_vig=76921; analizzati=76844; cons=4917
reg_prom=52183; reg_vig=24869          # Camera, Rapporto legislazione 2026, tab. 9a (al 31/12/2025; Bolzano e Sardegna n.d. per i vigenti)
reg_2026=600                            # stima: circa 600 leggi regionali l'anno (stesso rapporto)
reg_corpus=247075-200156
tot_storico=stato_tot+reg_prom+reg_2026
tot_vig=stato_vig+reg_vig
cop={'a_vigente_statale':{'totale':stato_vig,'analizzati':analizzati,'pct':analizzati/stato_vig,
      'con_testo_consolidato':cons,'pct_consolidato':cons/stato_vig},
     'b_statale_1861_2026':{'totale':stato_tot,'raccolti':stato_tot,'analizzati_controlli_rinvii':analizzati,'pct':analizzati/stato_tot},
     'c_tutto_incl_regionale':{'totale_stimato_storico':tot_storico,'raccolti':247075,'pct_raccolti':247075/tot_storico,
        'analizzati':analizzati,'pct_analizzati':analizzati/tot_storico,
        'vigenti_stimati_tutti_i_livelli':tot_vig,'pct_vigenti_analizzati':analizzati/tot_vig,
        'regionali_raccolti':reg_corpus,'regionali_promulgati_fine_2025':reg_prom,'regionali_vigenti_fine_2025':reg_vig}}
# --- estrapolazione dal campione di 200 commi (testo consolidato, con rinvii)
N_cons=52541; N_orig=64207
k_stretto=11; k_largo=17; n=200
est={}
for nome,k in (('errori_stretti',k_stretto),('problemi_inclusi_rinvii_salvati',k_largo)):
    lo,hi=wilson(k,n); p=k/n
    c={'p':p,'ic95':[lo,hi],'consolidati':[round(lo*N_cons),round(p*N_cons),round(hi*N_cons)]}
    # testi solo originali: stesso tasso con incertezza extra x0.5..x1.5 (ipotesi)
    c['solo_originali']=[round(lo*0.5*N_orig),round(p*N_orig),round(hi*1.5*N_orig)]
    c['vigente_statale']=[c['consolidati'][i]+c['solo_originali'][i] for i in range(3)]
    per_atto=[x/analizzati for x in c['vigente_statale']]
    # regionali vigenti: stima per atto, con fattore 0.5..1.5 (ipotesi, non misurato)
    c['regionale_vigente']=[round(per_atto[0]*0.5*reg_vig),round(per_atto[1]*reg_vig),round(per_atto[2]*1.5*reg_vig)]
    c['tutto_vigente']=[c['vigente_statale'][i]+c['regionale_vigente'][i] for i in range(3)]
    est[nome]=c
out={'copertura':cop,'stima':est,'popolazione':{'commi_con_rinvii_consolidati':N_cons,'commi_con_rinvii_solo_originale':N_orig},
     'fonti':{'normattiva':'https://www.normattiva.it','camera_rapporto_2026':'https://www.camera.it/temiap/2026/11/05/OCD177-9387.pdf',
              'osservatorio_cpi':'https://osservatoriocpi.unicatt.it/ocpi-pubblicazioni-quantita-e-qualita-della-produzione-legislativa'}}
json.dump(out,open('repo/risultati/copertura.json','w'),indent=1)
print(json.dumps(out,indent=1))
