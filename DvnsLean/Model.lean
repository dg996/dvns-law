/-!
# DVNS Lean v1: il modello

Ogni disposizione di legge diventa un valore Lean.

* Una *designazione* (numero di articolo o di comma) è un `Nat`:
  `numero * 100 + suffisso`, dove il suffisso latino vale 0 per nessuno,
  2 per *bis*, 3 per *ter*, 4 per *quater* e così via.
  Così `art. 14-quater` è `1404` e il confronto è aritmetico.
* Gli articoli di un atto sono tenuti in un albero di ricerca binario
  generato già ordinato, così il kernel di Lean trova (o esclude) un articolo
  in pochi passi, anche per un codice con migliaia di articoli.
-/
namespace Dvns

/-- Designazione codificata: `numero * 100 + suffisso latino`. -/
abbrev Desig := Nat

/-- Insieme ordinato di designazioni, come albero di ricerca binario. -/
inductive DTree where
  | leaf
  | node (l : DTree) (k : Desig) (r : DTree)
deriving Repr

/-- Appartenenza nell'albero: discesa strutturale, quindi calcolabile dal kernel. -/
def DTree.mem : DTree → Desig → Bool
  | .leaf, _ => false
  | .node l k r, x => if x < k then l.mem x else if k < x then r.mem x else true

/-- Un articolo del testo vigente. -/
structure Articolo where
  num : Desig
  /-- `true` se il testo vigente lo riporta come abrogato o soppresso. -/
  abrogato : Bool
  /-- `true` se i commi sono numerati nel testo ufficiale (solo allora li controlliamo). -/
  commiNumerati : Bool
  commi : DTree
  commiAbrogati : DTree
deriving Repr

/-- Albero degli articoli, ordinato per designazione. -/
inductive ATree where
  | leaf
  | node (l : ATree) (a : Articolo) (r : ATree)
deriving Repr

def ATree.find : ATree → Desig → Option Articolo
  | .leaf, _ => none
  | .node l a r, x => if x < a.num then l.find x else if a.num < x then r.find x else some a

/-- Un atto bersaglio di rinvii, come risulta dal testo vigente Normattiva. -/
structure Atto where
  /-- `true` se l'atto è abrogato per intero. -/
  abrogato : Bool
  articoli : ATree
  /-- Designazioni presenti solo nel testo originale (articoli poi rinumerati o rimossi). -/
  soloOriginale : DTree
  /-- Articoli degli allegati (per esempio il codice civile è allegato al R.D. 262/1942). -/
  allegati : DTree
  /-- `false` se il file ufficiale non è leggibile o non ha articolato riconoscibile. -/
  verificabile : Bool
  /-- `true` se l'atto ha allegati di cui non sappiamo leggere gli articoli. -/
  allegatiOpachi : Bool

/-- Un rinvio: identificativo, articolo citato (0 = l'atto intero) e comma citato (0 = nessuno). -/
structure Rinvio where
  id : Nat
  art : Desig
  comma : Desig
deriving Repr

/-- Esito del controllo di un rinvio. -/
inductive Esito where
  | ok
  | attoAbrogato
  | articoloInesistente
  | articoloAbrogato
  | commaInesistente
  | commaAbrogato
  /-- Il bersaglio non si può controllare con i dati disponibili (non è un errore). -/
  | nonVerificabile
deriving Repr, DecidableEq

/-- La regola: un rinvio deve puntare a una disposizione che esiste ed è in vigore. -/
def esito (t : Atto) (r : Rinvio) : Esito :=
  if t.abrogato then .attoAbrogato else
  if r.art == 0 then .ok else
  if !t.verificabile then .nonVerificabile else
  match t.articoli.find r.art with
  | none =>
    if t.soloOriginale.mem r.art || t.allegati.mem r.art then .ok
    else if t.allegatiOpachi then .nonVerificabile
    else .articoloInesistente
  | some a =>
    if a.abrogato then .articoloAbrogato
    else if r.comma == 0 || !a.commiNumerati then .ok
    else if a.commiAbrogati.mem r.comma then .commaAbrogato
    else if a.commi.mem r.comma then .ok
    else .commaInesistente

/-- I rinvii che falliscono, con il loro esito. Lista vuota = tutti validi. -/
def guasti (t : Atto) (rs : List Rinvio) : List (Nat × Esito) :=
  rs.filterMap fun r => match esito t r with
    | .ok => none
    | e => some (r.id, e)

/-! ## Numerazione: duplicati e salti -/

/-- Designazioni che compaiono più di una volta (nell'ordine del testo). -/
def duplicati : List Desig → List Desig
  | [] => []
  | a :: t => if t.contains a then a :: duplicati t else duplicati t

/-- Salto di numerazione: dopo `n` (numero base) arriva un numero base maggiore di `n+1`.
I suffissi (bis, ter...) non contano come salto. -/
def salti : List Desig → List (Desig × Desig)
  | a :: b :: t =>
    let na := a / 100; let nb := b / 100
    if nb > na + 1 then (a, b) :: salti (b :: t) else salti (b :: t)
  | _ => []

end Dvns
