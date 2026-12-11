import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.RepertiV2
open Dvns Dvns.Testo

/-- 006G0171#art_171__para_1: atto citato inesistente, "legge 26 giugno 1990, n. 1651"; l'atto vero è LEGGE 26 giugno 1990, n. 165 -/
theorem v2_006G0171_art_171__para_1_atto : (1651 : Nat) ≠ 165 := by decide +kernel

/-- 012G0196#art_11__para_3: atto citato inesistente, "decreto-legge 29 novembre 2008, n. 285"; l'atto vero è DECRETO-LEGGE 29 novembre 2008, n. 185 -/
theorem v2_012G0196_art_11__para_3_atto : (285 : Nat) ≠ 185 := by decide +kernel

/-- 012G0252#art_1__para_387: atto citato inesistente, "legge 14 settembre 2011, n. 248"; l'atto vero è LEGGE 14 settembre 2011, n. 148 -/
theorem v2_012G0252_art_1__para_387_atto : (248 : Nat) ≠ 148 := by decide +kernel

/-- 088G0612#art_13__para_14: atto citato inesistente, "legge 16 giugno 1977, n. 3772"; l'atto vero è LEGGE 16 giugno 1977, n. 372 -/
theorem v2_088G0612_art_13__para_14_atto : (3772 : Nat) ≠ 372 := by decide +kernel

/-- 096G0697#art_13__para_1: atto citato inesistente, "legge 27 dicembre 1995, n. 816"; l'atto vero è LEGGE 27 dicembre 1985, n. 816 -/
theorem v2_096G0697_art_13__para_1_atto : (19951227 : Giorno) ≠ 19851227 := by decide +kernel

/-- 097G0108#art_15__para_2: atto citato inesistente, "decreto legislativo 8 agosto 1990, n. 490"; l'atto vero è DECRETO LEGISLATIVO 8 agosto 1994, n. 490 -/
theorem v2_097G0108_art_15__para_2_atto : (19900808 : Giorno) ≠ 19940808 := by decide +kernel

/-- 097G0175#art_6__para_6: atto citato inesistente, "legge 15 novembre 1993, n. 734"; l'atto vero è LEGGE 15 novembre 1973, n. 734 -/
theorem v2_097G0175_art_6__para_6_atto : (19931115 : Giorno) ≠ 19731115 := by decide +kernel

/-- 099G0567#art_62__para_1: atto citato inesistente, "legge 5 giugno 1998, n. 1761"; l'atto vero è LEGGE 5 giugno 1998, n. 176 -/
theorem v2_099G0567_art_62__para_1_atto : (1761 : Nat) ≠ 176 := by decide +kernel

/-- 13G00166#art_1__para_1: atto citato inesistente, "legge 22 dicembre 2008, n. 303"; l'atto vero è LEGGE 22 dicembre 2008, n. 203 -/
theorem v2_13G00166_art_1__para_1_atto : (303 : Nat) ≠ 203 := by decide +kernel

/-- 13G00191#art_1__para_297: atto citato inesistente, "legge 27 ottobre 1996, n. 910"; l'atto vero è LEGGE 27 ottobre 1966, n. 910 -/
theorem v2_13G00191_art_1__para_297_atto : (19961027 : Giorno) ≠ 19661027 := by decide +kernel

/-- 20G00052#art_202__para_1: atto citato inesistente, "legge 22 dicembre 2011, n. 2014"; l'atto vero è LEGGE 22 dicembre 2011, n. 214 -/
theorem v2_20G00052_art_202__para_1_atto : (2014 : Nat) ≠ 214 := by decide +kernel

end Dvns.RepertiV2
