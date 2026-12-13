import DvnsLean
/-!
# Proposte per DVNS Law v2 (analisi parallela indipendente)

Tutte le prove chiudono con decide +kernel. I fatti negli esempi reali sono stati letti su Normattiva
(pagine con vig=2026-12-08); il dettaglio è in REPORT.md.
-/
namespace Dvns.ProposteV2
open Dvns Dvns.Testo

/-! ## Punto 5.1: un ATree non ordinato fa dire "articolo inesistente" a un articolo che esiste -/

def chiavi : ATree → List Desig
  | .leaf => []
  | .node l a r => chiavi l ++ [a.num] ++ chiavi r

def ordinataStretta : List Desig → Bool
  | a :: b :: t => a < b && ordinataStretta (b :: t)
  | _ => true

/-- Invariante di albero di ricerca: la visita in ordine è strettamente crescente. -/
def ordinato (t : ATree) : Bool := ordinataStretta (chiavi t)

def art (n : Desig) : Articolo := ⟨n, false, false, .leaf, .leaf⟩
/-- Albero costruito male: l'art. 1 sta a destra dell'art. 5. -/
def alberoStorto : ATree := .node .leaf (art 500) (.node .leaf (art 100) .leaf)

theorem storto_contiene_art1 : (chiavi alberoStorto).contains 100 = true := by decide +kernel
theorem storto_esito_falso :
    esito ⟨false, alberoStorto, .leaf, .leaf, true, false⟩ ⟨0, 100, 0⟩ = .articoloInesistente := by decide +kernel
theorem storto_non_ordinato : ordinato alberoStorto = false := by decide +kernel

/-- Esito protetto: senza invariante il controllo non conclude. -/
def esitoSicuro (t : Atto) (r : Rinvio) : Esito :=
  if ordinato t.articoli then esito t r else .nonVerificabile
theorem storto_esito_sicuro :
    esitoSicuro ⟨false, alberoStorto, .leaf, .leaf, true, false⟩ ⟨0, 100, 0⟩ = .nonVerificabile := by decide +kernel

/-! ## Punto 5.2 e punto 4: esitoAlV3 con efficacia, clausola, disposizione esaurita -/

structure BersaglioV3 where
  /-- data dell'atto che abroga, come scritta nella nota (quella usata dalla v2) -/
  dataNota : Giorno
  /-- primo giorno della versione Normattiva con la nota di abrogazione (0 = mai) -/
  efficaceDal : Giorno
  /-- l'atto che abroga contiene una clausola di corrispondenza che nomina l'atto citato -/
  clausola : Bool
  /-- la clausola ha una condizione non ancora controllata (ambito, "in quanto compatibili", termine) -/
  clausolaCondizionata : Bool
deriving Repr, DecidableEq

structure RinvioV3 where
  giorno : Giorno
  /-- primo giorno della versione vigente dell'articolo che cita -/
  testoCitanteDal : Giorno
  /-- ultimo termine esplicito della disposizione che cita (0 = nessuno) -/
  termineEsplicito : Giorno
  /-- comma che modifica, converte, delega o richiama la norma come storica -/
  storicoOModifica : Bool
deriving Repr, DecidableEq

inductive EsitoV3 where
  | ok | salvatoDaClausola | clausolaDaControllare | esaurita | storico
  | rottoDopoRiscrittura | rottoInVita
deriving Repr, DecidableEq

def efficaceEntro (d g : Giorno) : Bool := d != 0 && d ≤ g

def esitoAlV3 (b : BersaglioV3) (r : RinvioV3) : EsitoV3 :=
  if !efficaceEntro b.efficaceDal r.giorno then .ok
  else if r.storicoOModifica then .storico
  else if b.clausola && !b.clausolaCondizionata then .salvatoDaClausola
  else if b.clausola then .clausolaDaControllare
  else if r.termineEsplicito != 0 && r.termineEsplicito < r.giorno then .esaurita
  else if b.efficaceDal ≤ r.testoCitanteDal then .rottoDopoRiscrittura
  else .rottoInVita

/-- Solo questi due esiti contano come errore certo. -/
def erroreCerto (e : EsitoV3) : Bool := e == .rottoDopoRiscrittura || e == .rottoInVita

/-- d.P.R. 1092/1973, art. 172: la nota cita il d.lgs. 15 marzo 2010, n. 66 (20100315);
Normattiva mostra l'articolo abrogato dal 9-10-2010. Al 1 maggio 2010 la v2 dice gia abrogato, la V3 no. -/
theorem dpr1092_art172_v2_anticipa :
    esitoAl ⟨0, [⟨17200, 20100315, []⟩]⟩ ⟨0, 17200, 0, 20100501⟩ = .articoloGiaAbrogato := by decide +kernel
theorem dpr1092_art172_v3_in_vigore :
    esitoAlV3 ⟨20100315, 20101009, false, false⟩ ⟨20100501, 20000101, 0, false⟩ = .ok := by decide +kernel

/-- d.lgs. 50/2016: nota con data 31-3-2023 (d.lgs. 36/2023); l'art. 226, c. 1, lo abroga "dal 1 luglio 2023";
l'art. 226, c. 5, rinvia "ogni richiamo ... alle corrispondenti disposizioni del codice". -/
theorem dlgs50_v2_errore :
    esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato := by decide +kernel
theorem dlgs50_v3_salvato :
    esitoAlV3 ⟨20230331, 20230701, true, false⟩ ⟨20261208, 20100101, 0, false⟩ = .salvatoDaClausola := by decide +kernel
theorem dlgs50_v3_non_certo :
    erroreCerto (esitoAlV3 ⟨20230331, 20230701, true, false⟩ ⟨20261208, 20100101, 0, false⟩) = false := by decide +kernel

/-- Disposizione esaurita (issue #9): termine esplicito 31-12-1972 gia passato. -/
theorem esaurita_esempio :
    esitoAlV3 ⟨19770724, 19770724, false, false⟩ ⟨20261208, 19720115, 19721231, false⟩ = .esaurita := by decide +kernel

/-- d.P.R. 207/2010, art. 85 (testo dal 19-4-2016) rinvia all'art. 170, abrogato dal 19-4-2016:
il rinvio e rotto nel testo vigente stesso. -/
theorem dpr207_art85_rotto :
    esitoAlV3 ⟨20160418, 20160419, false, false⟩ ⟨20261208, 20160419, 0, false⟩ = .rottoDopoRiscrittura := by decide +kernel

/-! ## Punto 2a: rinvii interni ad articoli abrogati o inesistenti dello stesso atto -/

structure ArtInterno where
  num : Desig
  abrogatoDal : Giorno
deriving Repr, DecidableEq

inductive EsitoInterno where | ok | abrogato | inesistente
deriving Repr, DecidableEq

def cercaInterno : List ArtInterno → Desig → Option ArtInterno
  | [], _ => none
  | a :: t, x => if a.num == x then some a else cercaInterno t x

def esitoInterno (arts : List ArtInterno) (citato : Desig) (g : Giorno) : EsitoInterno :=
  match cercaInterno arts citato with
  | none => .inesistente
  | some a => if a.abrogatoDal != 0 && a.abrogatoDal ≤ g then .abrogato else .ok

/-- d.P.R. 207/2010: art. 85 in vigore, art. 170 abrogato dal 19-4-2016 (d.lgs. 50/2016). -/
def dpr207 : List ArtInterno := [⟨8500, 0⟩, ⟨17000, 20160419⟩]
theorem dpr207_art85_rinvia_170_abrogato : esitoInterno dpr207 17000 20261208 = .abrogato := by decide +kernel

/-! ## Punto 2b: rinvii circolari (grafo finito, visita limitata) -/

abbrev Grafo := List (Desig × List Desig)

def succ (g : Grafo) (x : Desig) : List Desig :=
  match g.find? (fun p => p.1 == x) with
  | some p => p.2
  | none => []

/-- Nodi raggiungibili da x in al piu n passi (esclusa la partenza). -/
def raggiungibili (g : Grafo) : Nat → List Desig → List Desig
  | 0, _ => []
  | n + 1, fr => fr.flatMap (succ g) ++ raggiungibili g n (fr.flatMap (succ g))

def inCiclo (g : Grafo) (x : Desig) : Bool := (raggiungibili g g.length [x]).contains x

/-- Esempio sintetico (non un reperto): art. 3 rinvia all'art. 5, l'art. 5 all'art. 3, l'art. 4 a nessuno. -/
def grafoEsempio : Grafo := [(300, [500]), (400, []), (500, [300])]
theorem ciclo_3_5 : inCiclo grafoEsempio 300 = true := by decide +kernel
theorem no_ciclo_4 : inCiclo grafoEsempio 400 = false := by decide +kernel

/-! ## Punto 2c: termine gia scaduto alla prima pubblicazione -/

/-- E00774 (contributi/termini_scaduti): D.M. 7 febbraio 2006, n. 112, art. 3: termine 28-2-2006, Gazzetta 22-3-2006. -/
theorem dm112_2006_termine_scaduto : scadutoAllaPubblicazione 20060228 20060322 = true := by decide +kernel

/-! ## Punto 2d e 5.3: numero e data che non corrispondono, contro un indice degli atti -/

structure AttoIdx where
  tipo : Nat   -- codice del tipo di atto (1 = legge, 2 = d.lgs., 3 = d.P.R., 4 = d.l.)
  data : Giorno
  numero : Nat
deriving Repr, DecidableEq

def esiste (idx : List AttoIdx) (a : AttoIdx) : Bool := idx.contains a

/-- Data sbagliata: la citazione completa non esiste, ma esiste un atto dello stesso tipo, stesso anno
e stesso numero con un'altra data. Al posto di una disuguaglianza fra costanti. -/
def dataErrata (idx : List AttoIdx) (c : AttoIdx) : Bool :=
  !esiste idx c && idx.any (fun a => a.tipo == c.tipo && a.numero == c.numero && a.data / 10000 == c.data / 10000 && a.data != c.data)

/-- Indice minimo con la legge 26 luglio 1975, n. 354 (ordinamento penitenziario). -/
def idx354 : List AttoIdx := [⟨1, 19750726, 354⟩, ⟨1, 19750522, 152⟩]
/-- d.P.R. 164/2002, art. 12: "legge 26 giugno 1975, n. 354". -/
theorem dpr164_data_errata : dataErrata idx354 ⟨1, 19750626, 354⟩ = true := by decide +kernel
/-- La forma v2 e vera per qualunque coppia di numeri diversi, anche senza alcun indice. -/
theorem forma_v2_banale : (19750626 : Giorno) ≠ 19750726 := by decide +kernel
theorem forma_v3_rifiuta_corretta : dataErrata idx354 ⟨1, 19750726, 354⟩ = false := by decide +kernel

/-! ## Punto 5.4: parole ripetute, la lista di parole viene da fuori Lean -/

/-- Il teorema v2 riceve la lista gia tokenizzata: Lean non vede il testo del comma. -/
theorem cad_ripetuta_lista :
    3 ∈ coppieRipetute ["firma", "qualificata", "basata", "su", "un", "su", "un", "sistema", "di", "chiavi"] := by decide +kernel
/-- Una intestazione di tabella appiattita supera lo stesso controllo: serve un filtro di forma. -/
theorem intestazione_falso_positivo : 1 ∈ ripetute ["Tabella", "A", "A"] := by decide +kernel


/-! ## Esempi reali dalla scansione completa dei 116.748 commi (verificati su Normattiva, vig=2026-12-08) -/

/-- Ciclo reale fra atti: d.lgs. 267/2000, art. 154 rinvia all'art. 3-bis del d.lgs. 118/2011,
che rinvia all'art. 154 del d.lgs. 267/2000. Nodi: 1 = TUEL art. 154, 2 = d.lgs. 118/2011 art. 3-bis.
Un ciclo e un fatto strutturale, non necessariamente un errore. -/
def grafoTuel : Grafo := [(1, [2]), (2, [1])]
theorem ciclo_reale_tuel_154_dlgs118_3bis : inCiclo grafoTuel 1 = true := by decide +kernel

/-- d.P.R. 290/2001, art. 24 (testo in vigore dal 26-11-2015) rinvia all'art. 26 del presente regolamento,
abrogato dal d.lgs. 150/2012 con versione in vigore dal 14-9-2012. -/
def dpr290 : List ArtInterno := [⟨2400, 0⟩, ⟨2600, 20120914⟩]
theorem dpr290_art24_rinvia_26_abrogato : esitoInterno dpr290 2600 20261208 = .abrogato := by decide +kernel
theorem dpr290_art24_rotto_dopo_riscrittura :
    esitoAlV3 ⟨20120814, 20120914, false, false⟩ ⟨20261208, 20151126, 0, false⟩ = .rottoDopoRiscrittura := by decide +kernel

/-- Legge 36/2001, art. 4, c. 2: "decreto legislativo 29 agosto 1997, n. 281"; il d.lgs. n. 281 e del 28 agosto 1997
(titolo della pagina Normattiva). Tipo 2 = d.lgs. -/
def idx281 : List AttoIdx := [⟨2, 19970828, 281⟩]
theorem l36_2001_data_errata : dataErrata idx281 ⟨2, 19970829, 281⟩ = true := by decide +kernel

end Dvns.ProposteV2

#print axioms Dvns.ProposteV2.storto_contiene_art1
#print axioms Dvns.ProposteV2.storto_esito_falso
#print axioms Dvns.ProposteV2.storto_non_ordinato
#print axioms Dvns.ProposteV2.storto_esito_sicuro
#print axioms Dvns.ProposteV2.dpr1092_art172_v2_anticipa
#print axioms Dvns.ProposteV2.dpr1092_art172_v3_in_vigore
#print axioms Dvns.ProposteV2.dlgs50_v2_errore
#print axioms Dvns.ProposteV2.dlgs50_v3_salvato
#print axioms Dvns.ProposteV2.dlgs50_v3_non_certo
#print axioms Dvns.ProposteV2.esaurita_esempio
#print axioms Dvns.ProposteV2.dpr207_art85_rotto
#print axioms Dvns.ProposteV2.dpr207_art85_rinvia_170_abrogato
#print axioms Dvns.ProposteV2.ciclo_3_5
#print axioms Dvns.ProposteV2.no_ciclo_4
#print axioms Dvns.ProposteV2.dm112_2006_termine_scaduto
#print axioms Dvns.ProposteV2.dpr164_data_errata
#print axioms Dvns.ProposteV2.forma_v2_banale
#print axioms Dvns.ProposteV2.forma_v3_rifiuta_corretta
#print axioms Dvns.ProposteV2.cad_ripetuta_lista
#print axioms Dvns.ProposteV2.intestazione_falso_positivo
#print axioms Dvns.ProposteV2.ciclo_reale_tuel_154_dlgs118_3bis
#print axioms Dvns.ProposteV2.dpr290_art24_rinvia_26_abrogato
#print axioms Dvns.ProposteV2.dpr290_art24_rotto_dopo_riscrittura
#print axioms Dvns.ProposteV2.l36_2001_data_errata
