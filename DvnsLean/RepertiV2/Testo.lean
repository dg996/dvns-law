import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.RepertiV2
open Dvns Dvns.Testo

/-- 001G0438#art_8__para_4: refuso_lingua, "o nei modi di di cui al decreto legislativo 9 luglio 1997, n. 237" -/
theorem v2_001G0438_art_8__para_4 : 3 ∈ ripetute ["o", "nei", "modi", "di", "di", "cui", "al", "decreto"] := by decide +kernel

/-- 005G0104#art_1__para_1: refuso_lingua, "basata su un su un sistema di chiavi crittografiche" -/
theorem v2_005G0104_art_1__para_1 : 1 ∈ coppieRipetute ["basata", "su", "un", "su", "un", "sistema", "di", "chiavi"] := by decide +kernel

/-- 007X0246#art_64__para_2: refuso_lingua, "con i poteri di cui di cui" -/
theorem v2_007X0246_art_64__para_2 : 3 ∈ coppieRipetute ["con", "i", "poteri", "di", "cui", "di", "cui"] := by decide +kernel

/-- 008G0211#art_11__para_3: refuso_lingua, "Il 30 per cento per cento" -/
theorem v2_008G0211_art_11__para_3 : 2 ∈ coppieRipetute ["il", "30", "per", "cento", "per", "cento"] := by decide +kernel

/-- 009G0168#art_6__para_1: refuso_lingua, "autorizzazione di spesa di spesa" -/
theorem v2_009G0168_art_6__para_1 : 1 ∈ coppieRipetute ["autorizzazione", "di", "spesa", "di", "spesa"] := by decide +kernel

/-- 010G0001#art_5__para_27: refuso_lingua, "di cui di cui all'articolo 2, comma 25" -/
theorem v2_010G0001_art_5__para_27 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui", "all'articolo", "2", "comma"] := by decide +kernel

/-- 010G0101#art_11__para_9: refuso_lingua, "come erogabili a a carico del SSN" -/
theorem v2_010G0101_art_11__para_9 : 2 ∈ ripetute ["come", "erogabili", "a", "a", "carico", "del", "ssn"] := by decide +kernel

/-- 010G0160#art_88__para_1: refuso_lingua, "e' punito e' punito" -/
theorem v2_010G0160_art_88__para_1 : 0 ∈ coppieRipetute ["e'", "punito", "e'", "punito"] := by decide +kernel

/-- 011G0247#art_4__para_1: refuso_lingua, "di cui di cui" -/
theorem v2_011G0247_art_4__para_1 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- 091G0460#art_5__para_1: refuso_lingua, "previsto previsto" -/
theorem v2_091G0460_art_5__para_1 : 0 ∈ ripetute ["previsto", "previsto"] := by decide +kernel

/-- 092G0550#art_5__para_2: refuso_lingua, "di cui di cui agli articoli" -/
theorem v2_092G0550_art_5__para_2 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui", "agli", "articoli"] := by decide +kernel

/-- 095G0458#art_5__para_1: refuso_lingua, "dopo le le parole" -/
theorem v2_095G0458_art_5__para_1 : 1 ∈ ripetute ["dopo", "le", "le", "parole"] := by decide +kernel

/-- 14G00058#art_10__para_1: refuso_lingua, "non si applica la sanzione di cui di cui all'articolo 29-quattuordecies" -/
theorem v2_14G00058_art_10__para_1 : 3 ∈ coppieRipetute ["applica", "la", "sanzione", "di", "cui", "di", "cui", "all'articolo", "29-quattuordecies"] := by decide +kernel

end Dvns.RepertiV2
