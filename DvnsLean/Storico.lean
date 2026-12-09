import DvnsLean.Model
/-!
# DVNS Lean v1: il modello nel tempo

Il modello di `Model.lean` guarda il testo vigente oggi. Qui ogni abrogazione porta la sua data,
così si può chiedere se un rinvio era valido *in un certo giorno*: il giorno in cui l'atto
citante è nato, il giorno prima che fosse abrogato, oggi, o il 1° gennaio 2027.

Le date sono numeri `aaaammgg` (per esempio `20160418`); `0` vuol dire "mai abrogato".
-/
namespace Dvns

/-- Data come numero `aaaammgg`. -/
abbrev Giorno := Nat

/-- Un articolo del bersaglio con la data della sua abrogazione e di quella dei suoi commi. -/
structure ArticoloD where
  num : Desig
  abrogatoIl : Giorno
  commiAbrogati : List (Desig × Giorno)
deriving Repr

/-- Un atto bersaglio nel tempo. Basta l'elenco degli articoli citati. -/
structure AttoD where
  abrogatoIl : Giorno
  articoli : List ArticoloD
deriving Repr

/-- Un rinvio valutato in un giorno preciso. -/
structure RinvioD where
  id : Nat
  art : Desig
  comma : Desig
  giorno : Giorno
deriving Repr

inductive EsitoD where
  | ok
  | attoGiaAbrogato
  | articoloGiaAbrogato
  | commaGiaAbrogato
  | nonVerificabile
deriving Repr, DecidableEq

/-- Abrogato entro il giorno `g` (l'abrogazione ha effetto da quel giorno). -/
def abrogatoEntro (d g : Giorno) : Bool := d != 0 && d ≤ g

def cercaArt : List ArticoloD → Desig → Option ArticoloD
  | [], _ => none
  | a :: t, x => if a.num == x then some a else cercaArt t x

def cercaComma : List (Desig × Giorno) → Desig → Giorno
  | [], _ => 0
  | (c, d) :: t, x => if c == x then d else cercaComma t x

/-- La regola nel tempo: nel giorno indicato il rinvio deve puntare a una disposizione in vigore. -/
def esitoAl (t : AttoD) (r : RinvioD) : EsitoD :=
  if abrogatoEntro t.abrogatoIl r.giorno then .attoGiaAbrogato else
  match cercaArt t.articoli r.art with
  | none => .nonVerificabile
  | some a =>
    if abrogatoEntro a.abrogatoIl r.giorno then .articoloGiaAbrogato
    else if r.comma != 0 && abrogatoEntro (cercaComma a.commiAbrogati r.comma) r.giorno then .commaGiaAbrogato
    else .ok

/-- Un rinvio *nato rotto*: il giorno in cui l'atto citante è nato il bersaglio era già abrogato. -/
def natoRotto (t : AttoD) (r : RinvioD) : Bool := esitoAl t r != .ok && esitoAl t r != .nonVerificabile

/-- Un rinvio *rotto durante la vita* dell'atto citante: valido alla nascita, rotto in un giorno successivo. -/
def rottoInVita (t : AttoD) (r : RinvioD) (fine : Giorno) : Bool :=
  esitoAl t r == .ok && natoRotto t { r with giorno := fine }

end Dvns
