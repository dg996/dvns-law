"""Applica a risultati/ le verifiche già accettate dopo la v1.

Ingressi, tutti nel repository:
- contributi/verifica_probabili/verifica.csv (issue #3): proposta per ognuno dei 604 errori probabili;
- contributi/clausole/clausole.tsv (issue #9, punto 1): rinvii coperti da una clausola di corrispondenza.

Regole:
- proposta «certo» -> grado certo; «probabile» -> resta probabile;
- proposta «superato» -> l'errore non è più nel testo vigente: esce dai pubblicati e dai teoremi;
- esito clausola «salvato_da_clausola» -> classe_storica salvato_da_clausola (resta pubblicato,
  non conta tra i rinvii da correggere);
- esito clausola «condizione_non_controllata» -> resta probabile;
- esiti «da_verificare» e «non_applicato» non cambiano nulla.

Lo script è idempotente: rieseguito sui file già aggiornati non cambia niente.
Uso: python3 scripts/applica_verifiche.py   (dalla cartella del repository)
"""
import collections, csv, json, re

R = 'risultati'
NOTA_CERTO = 'confermato sul testo vigente il 9 dicembre 2026 (contributi/verifica_probabili)'


def carica():
    errori = json.load(open(f'{R}/errori.json'))
    verifica = {r['id']: r for r in csv.DictReader(open('contributi/verifica_probabili/verifica.csv'))}
    clausole = {r['id']: r for r in csv.DictReader(open('contributi/clausole/clausole.tsv'), delimiter='\t')}
    return errori, verifica, clausole


def con_classe(e, classe):
    """Inserisce classe_storica subito dopo categoria, come nei record regionali e storici."""
    if e.get('classe_storica') == classe:
        return e
    out = {}
    for k, v in e.items():
        if k == 'classe_storica':
            continue
        out[k] = v
        if k == 'categoria':
            out['classe_storica'] = classe
    return out


def applica(errori, verifica, clausole):
    superati, nuovi = [], []
    for e in errori:
        i = e['id']
        v = verifica.get(i)
        c = clausole.get(i)
        if v and v['proposta'] == 'superato':
            superati.append(i)
            continue
        if v and v['proposta'] in ('certo', 'probabile'):
            e['grado'] = v['proposta']
            if v['proposta'] == 'certo':
                e['nota_grado'] = NOTA_CERTO
        if c and c['esito'] == 'salvato_da_clausola':
            e = con_classe(e, 'salvato_da_clausola')
        elif c and c['esito'] == 'condizione_non_controllata':
            e['grado'] = 'probabile'
            e['nota_grado'] = 'clausola di corrispondenza con una condizione non controllata: ' + c['nota']
        nuovi.append(e)
    return nuovi, superati


def scrivi_csv(P):
    cols = ['id', 'blocco', 'categoria', 'classe_storica', 'grado', 'ente', 'citante', 'dove', 'citazione', 'rinvio',
            'nota_ufficiale', 'data_rottura', 'link_citante', 'link_bersaglio', 'link_abrogante', 'verifica', 'teorema_lean']
    with open(f'{R}/errori.csv', 'w', newline='') as f:
        w = csv.writer(f)
        w.writerow(cols)
        for p in P:
            a = p['atto_citante']
            cit = a.get('codice') or f"{a.get('fonte')} {a.get('anno') or ''} {a.get('numero') or a.get('chiave') or ''}".strip()
            w.writerow([p['id'], p['blocco'], p['categoria'], p.get('classe_storica', ''), p['grado'], p['ente'], cit,
                        p.get('dove'), p.get('citazione'), p.get('rinvio'), p.get('nota_ufficiale'), p.get('data_rottura'),
                        p.get('link_citante'), p.get('link_bersaglio'), p.get('link_abrogante'), p['verifica'], p['teorema_lean']])


def da_correggere(P):
    """Rinvii rotti nel diritto in vigore: come in scripts/scrivi_risultati.py, senza i salvati da clausola."""
    salvato = lambda q: q.get('classe_storica') == 'salvato_da_clausola'
    stat = [q for q in P if q['blocco'] == 'statale_vigente' and q['categoria'].startswith('rinvio_a')]
    reg = [q for q in P if q['blocco'] == 'regionale' and q['categoria'] == 'rinvio_a_norma_abrogata']
    G = collections.defaultdict(list)
    for q in P:
        if q['categoria'] == 'rinvio_a_norma_abrogata' and q['blocco'] != 'statale_abrogati' and not salvato(q):
            G[(q.get('nota_ufficiale') or '')[:120]].append(q['id'])
    grp = sorted(([k, len(v), v[:40]] for k, v in G.items()), key=lambda x: -x[1])[:25]
    return {
        'statali_vigenti': sum(1 for q in stat if not salvato(q)),
        'regionali_vigenti': sum(1 for q in reg if not salvato(q)),
        'salvati_da_clausola_esclusi': {'statali_vigenti': sum(1 for q in stat if salvato(q)),
                                        'regionali_vigenti': sum(1 for q in reg if salvato(q))},
        'per_abrogazione': grp,
    }


def aggiorna_riepilogo(P, superati):
    rie = json.load(open(f'{R}/riepilogo.json'))
    rie['pubblicati'] = len(P)
    rie['gradi'] = dict(collections.Counter(p['grado'] for p in P))
    for chiave, f in (('per_blocco', lambda p: p['blocco']),
                      ('per_blocco_categoria', lambda p: f"{p['blocco']}|{p['categoria']}"),
                      ('verifica', lambda p: f"{p['blocco']}|{p['verifica']}")):
        cnt = collections.Counter(f(p) for p in P)
        rie[chiave] = {k: cnt[k] for k in list(rie[chiave]) + [k for k in cnt if k not in rie[chiave]] if cnt[k]}
    if superati:
        rie['esclusi']['statale_vigente_superato_sul_testo_vigente'] = len(superati)
    teo = collections.Counter(p['teorema_lean'].split(':')[0].split('/')[-1].removesuffix('.lean') for p in P)
    rie['lean']['teoremi'] = {k: teo[k] for k in rie['lean']['teoremi']}
    rie['lean']['totale'] = sum(rie['lean']['teoremi'].values())
    reg = collections.Counter(p.get('classe_storica') for p in P if p['blocco'] == 'regionale' and p['categoria'] == 'rinvio_a_norma_abrogata')
    rie['blocco2']['classe'] = {k: reg[k] for k in list(rie['blocco2']['classe']) + [k for k in reg if k and k not in rie['blocco2']['classe']]}
    sv = collections.Counter(p.get('classe_storica') or 'nessuna' for p in P if p['blocco'] == 'statale_vigente' and p['categoria'] == 'rinvio_a_norma_abrogata')
    rie['statale_vigente_clausole'] = {'salvato_da_clausola': sv['salvato_da_clausola'], 'senza_clausola_verificata': sv['nessuna']}
    if superati:  # alla prima esecuzione; rieseguito, lo script lascia il registro com'è
        rie['aggiornamenti'] = [{
            'data': '2026-12-11',
            'cosa': 'verifica sul testo vigente dei 604 probabili (issue #3) e clausole di corrispondenza (issue #9, punto 1)',
            'ingressi': ['contributi/verifica_probabili/verifica.csv', 'contributi/clausole/clausole.tsv'],
            'superati_esclusi': sorted(superati),
        }]
    json.dump(rie, open(f'{R}/riepilogo.json', 'w'), ensure_ascii=False, indent=1)


def togli_teoremi(superati):
    path = 'DvnsLean/Reperti/StatoVigente.lean'
    t = open(path).read()
    for i in superati:
        nome = 'r_' + re.sub(r'[^A-Za-z0-9]', '_', i)
        t, n = re.subn(rf'/-- {i}: [^\n]*-/\ntheorem {nome} [^\n]*\n\n?', '', t)
        assert n == 1, (i, n)
    open(path, 'w').write(t)


def main():
    errori, verifica, clausole = carica()
    P, superati = applica(errori, verifica, clausole)
    json.dump(P, open(f'{R}/errori.json', 'w'), ensure_ascii=False, indent=1)
    scrivi_csv(P)
    sem = json.load(open(f'{R}/semplificazione.json'))
    sem['rinvii_da_correggere'] = da_correggere(P)
    json.dump(sem, open(f'{R}/semplificazione.json', 'w'), ensure_ascii=False, indent=1)
    aggiorna_riepilogo(P, superati)
    if superati:
        togli_teoremi(superati)
    print(len(P), 'pubblicati;', len(superati), 'superati tolti;', dict(collections.Counter(p['grado'] for p in P)))


if __name__ == '__main__':
    main()
