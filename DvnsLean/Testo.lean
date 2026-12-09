/-!
# DVNS Lean v1: controlli sul testo

Quattro regole semplici, scritte in modo che il kernel di Lean possa verificarle su ogni caso pubblicato:

* una data citata deve esistere nel calendario (niente "31 giugno" o "29 febbraio 1993");
* due parole uguali di seguito ("di di") sono un refuso;
* una coppia di parole ripetuta subito dopo ("di cui di cui") è un refuso;
* un termine ("entro il 15 maggio 1996") già passato il giorno della pubblicazione non si può rispettare.
-/
namespace Dvns.Testo

def bisestile (a : Nat) : Bool := (a % 4 == 0 && a % 100 != 0) || a % 400 == 0

def giorniDelMese (m a : Nat) : Nat :=
  match m with
  | 2 => if bisestile a then 29 else 28
  | 4 | 6 | 9 | 11 => 30
  | _ => 31

/-- `true` se il giorno `g` del mese `m` dell'anno `a` esiste. -/
def dataValida (g m a : Nat) : Bool := 1 ≤ m && m ≤ 12 && 1 ≤ g && g ≤ giorniDelMese m a

/-- Posizioni `i` in cui la parola `i` è uguale alla parola `i+1`. -/
def ripetute (ws : List String) : List Nat :=
  let rec go : List String → Nat → List Nat
    | a :: b :: t, i => if a == b then i :: go (b :: t) (i + 1) else go (b :: t) (i + 1)
    | _, _ => []
  go ws 0

/-- Posizioni `i` in cui la coppia di parole `i, i+1` è ripetuta subito dopo ("di cui di cui"). -/
def coppieRipetute (ws : List String) : List Nat :=
  let rec go : List String → Nat → List Nat
    | a :: b :: c :: d :: t, i =>
      if a == c && b == d then i :: go (b :: c :: d :: t) (i + 1) else go (b :: c :: d :: t) (i + 1)
    | _, _ => []
  go ws 0

/-- Termine (`aaaammgg`) già passato il giorno della pubblicazione (`aaaammgg`). -/
def scadutoAllaPubblicazione (termine pubblicazione : Nat) : Bool := termine < pubblicazione

example : dataValida 29 2 2024 = true := by decide
example : dataValida 29 2 1993 = false := by decide
example : dataValida 31 6 1912 = false := by decide
example : ripetute ["consiglio", "di", "di", "presidenza"] = [1] := by decide
example : coppieRipetute ["termine", "di", "cui", "di", "cui", "all'articolo"] = [1] := by decide

end Dvns.Testo
