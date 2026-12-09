import DvnsLean.Gen.Bersagli.B0007
import DvnsLean.Gen.Numerazione

/-!
# Esempi verificati dal kernel di Lean

`b_003G0218` è il d.lgs. 30 giugno 2003, n. 196 (Codice privacy) come risulta dal testo vigente
su Normattiva al 8/12/2026, generato da `scripts/gen_lean.py`.
-/

namespace Dvns.Esempi
open Dvns Dvns.Gen

/-- Il Codice dell'amministrazione digitale (d.lgs. 82/2005, art. 32, comma 5, testo vigente) cita ancora
"l'informativa prevista dall'articolo 13 del decreto legislativo 30 giugno 2003, n. 196".
L'art. 13 è stato abrogato dal d.lgs. 10 agosto 2018, n. 101. -/
theorem privacy_art13_abrogato : esito b_003G0218 ⟨1, 1300, 0⟩ = .articoloAbrogato := by decide +kernel

/-- Lo stesso codice: l'art. 2-quaterdecies esiste ed è in vigore (controllo positivo). -/
theorem privacy_art2quaterdecies_ok : esito b_003G0218 ⟨2, 214, 0⟩ = .ok := by decide +kernel

/-- Più rinvii insieme: `guasti` restituisce solo quelli rotti. -/
theorem privacy_guasti :
    guasti b_003G0218 [⟨1, 1300, 0⟩, ⟨2, 214, 0⟩, ⟨3, 700, 200⟩] = [(1, .articoloAbrogato), (3, .articoloAbrogato)] := by
  decide +kernel

end Dvns.Esempi
