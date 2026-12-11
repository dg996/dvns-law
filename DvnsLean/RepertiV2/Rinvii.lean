import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.RepertiV2
open Dvns Dvns.Testo

/-- 000G0001#art_5__para_1: rinvio_abrogato, "articoli 172 e seguenti del decreto del Presidente della Repubblica 29 dicembre 1973, n. 1" -/
theorem v2_000G0001_art_5__para_1 : (esitoAl ⟨0, [⟨17200, 20100315, []⟩]⟩ ⟨0, 17200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0030#art_10__para_1: rinvio_abrogato, "articolo 12 del regio decreto 10 settembre 1923, n. 1955" -/
theorem v2_000G0030_art_10__para_1 : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0092#art_7__para_2: rinvio_abrogato, "di cui al decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0092_art_7__para_2 : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0102#art_1__para_2: rinvio_abrogato, "se risultano conformi a quanto disposto dal decreto legislativo 12 dicembre 1996, n. 615" -/
theorem v2_000G0102_art_1__para_2 : (esitoAl ⟨20071106, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0108#art_5__para_1: rinvio_abrogato, "ne e' tale da distinguerlo" -/
theorem v2_000G0108_art_5__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0179#art_7__para_1: rinvio_abrogato, "della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0179_art_7__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0183#art_15__para_1: rinvio_abrogato, "nel rispetto delle disposizioni del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_000G0183_art_15__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_1__para_1: rinvio_abrogato, "recate dal decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_000G0199_art_1__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_2__para_1: rinvio_abrogato, "di cui al decreto legislativo 30 dicembre 1992, n. 536" -/
theorem v2_000G0199_art_2__para_1 : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_5__para_1: rinvio_abrogato, "articolo 6, comma 1, del decreto legislativo 30 dicembre 1992, n. 536" -/
theorem v2_000G0199_art_5__para_1 : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0217#art_9__para_1: rinvio_abrogato, "decreto legislativo3 agosto 1998" -/
theorem v2_000G0217_art_9__para_1 : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0229#art_3__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 agosto 1982, n. 736" -/
theorem v2_000G0229_art_3__para_1 : (esitoAl ⟨20070202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0229#art_3__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 23 agosto 1982, n. 857" -/
theorem v2_000G0229_art_3__para_2 : (esitoAl ⟨20070202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0237#art_7__para_1: rinvio_abrogato, "incarichi dingenziali" -/
theorem v2_000G0237_art_7__para_1 : (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0246#art_16__para_2: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0246_art_16__para_2 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0249#art_18__para_4: rinvio_abrogato, "articoli 30 e 31, comma 2, regio decreto legislativo 31 maggio 1946, n. 511" -/
theorem v2_000G0249_art_18__para_4 : (esitoAl ⟨0, [⟨3000, 20060223, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3100, 20060223, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0295#art_10__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 21 settembre 1994, n. 613" -/
theorem v2_000G0295_art_10__para_3 : (esitoAl ⟨20010208, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0295#art_9__para_1: rinvio_abrogato, "articolo 4 del decreto del Presidente della Repubblica 4 febbraio 1955, n. 72" -/
theorem v2_000G0295_art_9__para_1 : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0305#art_8__para_4: rinvio_abrogato, "articolo 11 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0305_art_8__para_4 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0306#art_22__para_1: rinvio_abrogato, "articolo 54, commi 8 e 9" -/
theorem v2_000G0306_art_22__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_16__para_2: rinvio_abrogato, "articolo 9, comma 6, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_16__para_2 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_17__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_000G0365_art_17__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_18__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_18__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_20__para_3: rinvio_abrogato, "articolo 9, comma 1, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_20__para_3 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_5__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_5__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_9__para_1: rinvio_abrogato, "articolo 5, comma 1, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_9__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0366#art_5__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_000G0366_art_5__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_11__para_2: rinvio_abrogato, "artt. 8 e 9 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_11__para_2 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_12__para_1: rinvio_abrogato, "art. 9 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_12__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_12__para_3: rinvio_abrogato, "art. 9 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_12__para_3 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_1__para_4: rinvio_abrogato, "decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_1__para_4 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_8__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_000G0371_art_8__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0383#art_9__para_2: rinvio_abrogato, "articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0383_art_9__para_2 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_1__para_1 : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_2__para_1 : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20141203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_2__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_2__para_2 : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20141203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_3__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_3__para_2 : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_4__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_4__para_1 : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_8__para_3: rinvio_abrogato, "decreto del presidente della Repubblica 3 marzo 1993, n. 587" -/
theorem v2_000G0388_art_8__para_3 : (esitoAl ⟨20141203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0392#art_19__para_1: rinvio_abrogato, "dell'articolo 12 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0392_art_19__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0392#art_1__para_2: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_000G0392_art_1__para_2 : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0408#art_2__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0408_art_2__para_1 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0004#art_3__para_1: rinvio_abrogato, "decreto legislativo 8 agosto 1991, n. 256" -/
theorem v2_001G0004_art_3__para_1 : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_19__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_001G0088_art_19__para_1 : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0091#art_6__para_1: rinvio_abrogato, "articolo 19, comma 1, del decreto del Presidente della Repubblica 20 ottobre 1998, n. 428" -/
theorem v2_001G0091_art_6__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0091#art_7__para_2: rinvio_abrogato, "articolo 19, comma 1, del decreto del Presidente della Repubblica 20 ottobre 1998, n. 428" -/
theorem v2_001G0091_art_7__para_2 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0104#art_5__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1979, n. 718" -/
theorem v2_001G0104_art_5__para_2 : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0116#art_5__para_12: rinvio_abrogato, "decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_001G0116_art_5__para_12 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_10__para_5: rinvio_abrogato, "Osservatorio nazionale sui rifiuti di cui all'articolo 26 del citato decreto legislativo n" -/
theorem v2_001G0148_art_10__para_5 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_18__para_2: rinvio_abrogato, "b) decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_18__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_7__para_3: rinvio_abrogato, "semplificazioni procedurali di attuazione del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_7__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_1__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_2__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_2__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_3__para_3: rinvio_abrogato, "articolo 18 del decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_3__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_8__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_8__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0208#art_4__para_3: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_001G0208_art_4__para_3 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0343#art_13__para_1: rinvio_abrogato, "con le procedure di cui al comma 2" -/
theorem v2_001G0343_art_13__para_1 : (esitoAl ⟨0, [⟨1300, 20060424, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0360#art_1__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0360_art_1__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_1__para_5: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_1__para_5 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_2__para_1: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_2__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_6__para_1: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_6__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_82__para_9: rinvio_abrogato, "decreto del Presidente della Repubblica n. 384 del 1978" -/
theorem v2_001G0429_art_82__para_9 : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0438#art_4__para_5: rinvio_abrogato, "individuate ai sensi del decreto legislativo 17 agosto 1999, n. 334" -/
theorem v2_001G0438_art_4__para_5 : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_1__para_1: rinvio_abrogato, "le procedure individuate sulla base del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_1__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_2__para_3: rinvio_abrogato, "ed in particolare dal decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_2__para_3 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_4__para_1: rinvio_abrogato, "sulla base degli articoli 13 e 14 del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_4__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0468#art_5__para_1: rinvio_abrogato, "enti creditizi e finanziari di cui al decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_001G0468_art_5__para_1 : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0489#art_2__para_2: rinvio_abrogato, "articolo 11 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_001G0489_art_2__para_2 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0506#art_3__para_1: rinvio_abrogato, "articolo 18, comma 1, lettera n) del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0506_art_3__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0506#art_5__para_2: rinvio_abrogato, "articolo 17, comma 6-bis, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0506_art_5__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0080#art_1__para_1: rinvio_abrogato, "articolo 70 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_002G0080_art_1__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0080#art_2__para_1: rinvio_abrogato, "articolo 83, comma 5 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_002G0080_art_2__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0084#art_2__para_8: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_002G0084_art_2__para_8 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0090#art_1__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 103" -/
theorem v2_002G0090_art_1__para_1 : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0144#art_2__para_1: rinvio_abrogato, "ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0144_art_2__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_37__para_4: rinvio_abrogato, "si applicano le disposizioni di cui al decreto legislativo 17 marzo 1995, n. 158" -/
theorem v2_002G0205_art_37__para_4 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_39__para_5: rinvio_abrogato, "articolo 7, comma 2, lettera f), del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_002G0205_art_39__para_5 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_3__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 19 settembre 1997, n. 318" -/
theorem v2_002G0205_art_3__para_3 : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_7__para_9: rinvio_abrogato, "decreto del Presidente della Repubblica 21 aprile 1993, n. 246" -/
theorem v2_002G0205_art_7__para_9 : (esitoAl ⟨20170616, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20170616, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0218#art_21__para_1: rinvio_abrogato, "articolo 35, comma 2, del decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_002G0218_art_21__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0246#art_4__para_1: rinvio_abrogato, "titolo XII, capo III del decreto del Presidente della Repubblica 5 giugno 1976, n. 1076" -/
theorem v2_002G0246_art_4__para_1 : (esitoAl ⟨20060221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0249#art_11__para_3: rinvio_abrogato, "articolo 4, comma 4, del decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_002G0249_art_11__para_3 : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0269#art_2__para_3: rinvio_abrogato, "articolo 89, comma 5, del decreto legislativo 17 marzo 1995, n. 175" -/
theorem v2_002G0269_art_2__para_3 : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0008#art_2__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 17 agosto 1999, n. 334" -/
theorem v2_003G0008_art_2__para_4 : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_3__para_1: rinvio_abrogato, "legge n. 675 del 1996 e del decreto legislativo n. 135 del 1999" -/
theorem v2_003G0027_art_3__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_5__para_1: rinvio_abrogato, "alle norme di cui alla legge n. 675 del 1996" -/
theorem v2_003G0027_art_5__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_6__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica n. 513 del 1997" -/
theorem v2_003G0027_art_6__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_6__para_6: rinvio_abrogato, "articolo 3, commi 4 e 5, del decreto legislativo n. 135 del 1999" -/
theorem v2_003G0027_art_6__para_6 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0069#art_12__para_1: rinvio_abrogato, "articolo 30, commi 3 e 4, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0069_art_12__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0092#art_2__para_1: rinvio_abrogato, "articolo 2, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0092_art_2__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0126#art_4__para_6: rinvio_abrogato, "ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0126_art_4__para_6 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0148#art_10__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 17 maggio 2001, n. 287" -/
theorem v2_003G0148_art_10__para_6 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0171#art_12__para_1: rinvio_abrogato, "regio decreto 11 luglio 1941, n. 1161" -/
theorem v2_003G0171_art_12__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0198#art_3__para_2: rinvio_abrogato, "decreto legislativo 3 agosto 1998, n. 314" -/
theorem v2_003G0198_art_3__para_2 : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0199#art_3__para_3: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_003G0199_art_3__para_3 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0203#art_5__para_1: rinvio_abrogato, "e' disciplinata dal decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_003G0203_art_5__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0216#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_003G0216_art_1__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_10__para_3: rinvio_abrogato, "articolo 9, commi 1 e 2, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_003G0221_art_10__para_3 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_14__para_1: rinvio_abrogato, "decreto legislativo 24 febbraio 1997, n. 89" -/
theorem v2_003G0221_art_14__para_1 : (esitoAl ⟨20030409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0227#art_13__para_8: rinvio_abrogato, "articoli 55 e 55-bis del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0227_art_13__para_8 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0228#art_4__para_2: rinvio_abrogato, "articolo 26 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0228_art_4__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0229#art_9__para_7: rinvio_abrogato, "decreto legislativo 3 marzo 1993, n. 92" -/
theorem v2_003G0229_art_9__para_7 : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0250#art_10__para_7: rinvio_abrogato, "decreto legislativo 19 novembre 1998, n. 432" -/
theorem v2_003G0250_art_10__para_7 : (esitoAl ⟨20081119, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0250#art_13__para_4: rinvio_abrogato, "decreto legislativo 4 agosto 1999, n. 336" -/
theorem v2_003G0250_art_13__para_4 : (esitoAl ⟨20060316, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_2__para_2: rinvio_abrogato, "articolo 32 del regio decreto 20 settembre 1934, n. 2011" -/
theorem v2_003G0254_art_2__para_2 : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_9__para_1: rinvio_abrogato, "decreto legislativo 19 settembre 1994, n. 626 e successive modificazioni" -/
theorem v2_003G0254_art_9__para_1 : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_10__para_2: rinvio_abrogato, "allegato I del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_10__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_12__para_4: rinvio_abrogato, "articoli 27 e 28 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_12__para_4 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_13__para_1: rinvio_abrogato, "autorizzazioni ai sensi del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_13__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_14__para_3: rinvio_abrogato, "autorizzati ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_14__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_17__para_1: rinvio_abrogato, "articoli 10 e 51 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_17__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_1__para_4: rinvio_abrogato, "principi stabiliti dal decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_1__para_4 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_2__para_1: rinvio_abrogato, "rifiuti pericolosi di cui al decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_2__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_4__para_1: rinvio_abrogato, "attuative del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_4__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_4__para_2: rinvio_abrogato, "articolo 58, comma 7-ter, del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_4__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_5__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_003G0282_art_5__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_5__para_2: rinvio_abrogato, "articolo 4 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_5__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_6__para_1: rinvio_abrogato, "decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_003G0282_art_6__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_7__para_1: rinvio_abrogato, "articoli 27 e 28 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_7__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_7__para_2: rinvio_abrogato, "articoli 27 e 28 del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_7__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_7__para_8: rinvio_abrogato, "articolo 12 del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_7__para_8 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_8__para_3: rinvio_abrogato, "articolo 12, comma 1 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_8__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_9__para_7: rinvio_abrogato, "articolo 5, comma 5, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_9__para_7 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0311#art_1__para_1: rinvio_abrogato, "per decreto legislativo, il decreto legislativo 25 gennaio 1992, n. 74" -/
theorem v2_003G0311_art_1__para_1 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0356#art_3__para_2: rinvio_abrogato, "ai sensi degli articoli 2 e 3 del decreto legislativo 30 gennaio 1999, n. 36" -/
theorem v2_003G0356_art_3__para_2 : (esitoAl ⟨20030903, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030903, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0066#art_142__para_1: rinvio_abrogato, "articolo 2, commi 2 e 6, del decreto legislativo 18 maggio 2001, n. 227" -/
theorem v2_004G0066_art_142__para_1 : (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0069#art_1__para_1: rinvio_abrogato, "articolo 4, comma 2, del decreto del Presidente della Repubblica 11 maggio 1999, n. 267" -/
theorem v2_004G0069_art_1__para_1 : (esitoAl ⟨20071219, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0077#art_46__para_2: rinvio_abrogato, "articolo 1 del regio decreto 30 dicembre 1923, n. 3278" -/
theorem v2_004G0077_art_46__para_2 : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0124#art_5__para_1: rinvio_abrogato, "lettera i) del comma 1 dell'articolo 4 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0124_art_5__para_1 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0131#art_13__para_2: rinvio_abrogato, "decreto legislativo 23 febbraio 2002, n. 10" -/
theorem v2_004G0131_art_13__para_2 : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_10-bis: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_004G0131_art_14__para_10_bis : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_9: rinvio_abrogato, "articolo 3, comma 4, del decreto del Presidente della Repubblica 28 marzo 2000, n. 450" -/
theorem v2_004G0131_art_14__para_9 : (esitoAl ⟨20050323, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0137#art_4__para_1: rinvio_abrogato, "articolo 20 del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_004G0137_art_4__para_1 : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0234#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_004G0234_art_5__para_1 : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0267#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera g), della legge 3 maggio 2004, n. 112" -/
theorem v2_004G0267_art_1__para_1 : (esitoAl ⟨0, [⟨200, 20050731, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0271#art_4__para_3: rinvio_abrogato, "articolo 30, commi 4 e 5, del decreto legislativo 28 febbraio 2001, n. 83" -/
theorem v2_004G0271_art_4__para_3 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0271#art_4__para_4: rinvio_abrogato, "articolo 35, commi 2 e 3, del decreto legislativo 12 maggio 1995, n. 198" -/
theorem v2_004G0271_art_4__para_4 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0275#art_2__para_6: rinvio_abrogato, "del decreto del Presidente della Repubblica 28 luglio 1999, n. 318" -/
theorem v2_004G0275_art_2__para_6 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0017#art_12__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 27 aprile 1955, n. 547" -/
theorem v2_005G0017_art_12__para_6 : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0017#art_6__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica del 20 ottobre 1998, n. 403" -/
theorem v2_005G0017_art_6__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0097#art_9__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo n. 39 del 1993" -/
theorem v2_005G0097_art_9__para_1 : (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0155#art_28__para_6: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_005G0155_art_28__para_6 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0207#art_4__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0207_art_4__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0212#art_13__para_1: rinvio_abrogato, "si applicano le disposizioni contenute nel decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_005G0212_art_13__para_1 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0274#art_9__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo n. 358 del 1992" -/
theorem v2_005G0274_art_9__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_58__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0279_art_58__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0288#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0288_art_1__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0289#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0289_art_1__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0290#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0290_art_1__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0291#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0291_art_1__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0295#art_26__para_4: rinvio_abrogato, "articolo 18-bis, comma 5-bis, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_005G0295_art_26__para_4 : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0295#art_31__para_1: rinvio_abrogato, "o del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_005G0295_art_31__para_1 : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_1: rinvio_abrogato, "articolo 11 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_1 : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_2: rinvio_abrogato, "articolo 13 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_2 : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_3: rinvio_abrogato, "articolo 30 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_3 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3000, 20180810, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_4: rinvio_abrogato, "articoli da 31 a 36 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_4 : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3600, 20180810, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_7__para_1: rinvio_abrogato, "articolo 23 del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_006G0153_art_7__para_1 : (esitoAl ⟨0, [⟨2300, 20050307, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0154#art_5__para_1: rinvio_abrogato, "articolo 23 del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_006G0154_art_5__para_1 : (esitoAl ⟨0, [⟨2300, 20050307, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0178#art_34-bis__para_1: rinvio_abrogato, "articolo 16, comma 1-bis, del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_006G0178_art_34_bis__para_1 : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0182#art_4__para_2: rinvio_abrogato, "articolo 51, comma 4, della legge 7 dicembre 1997, n. 449" -/
theorem v2_006G0182_art_4__para_2 : (esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0182#art_5__para_1: rinvio_abrogato, "articolo 51, comma 4, della legge n. 449 del 1997" -/
theorem v2_006G0182_art_5__para_1 : (esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0202#art_1__para_1: rinvio_abrogato, "articolo 33 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_006G0202_art_1__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0205#art_2__para_6: rinvio_abrogato, "articolo 4, lettera d) e lettera e) del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_006G0205_art_2__para_6 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_3__para_1: rinvio_abrogato, "articoli 3 e 11 del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_3__para_1 : (esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_7__para_1: rinvio_abrogato, "articolo 4, comma 1, lettera a) del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_7__para_1 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0218#art_1__para_1: rinvio_abrogato, "articolo 11, comma 1, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_006G0218_art_1__para_1 : (esitoAl ⟨0, [⟨1100, 20160826, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0218#art_2__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 24 luglio 1992, n. 358" -/
theorem v2_006G0218_art_2__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_135__para_1: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 191" -/
theorem v2_006G0237_art_135__para_1 : (esitoAl ⟨20071220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_135__para_2: rinvio_abrogato, "decreto legislativo n. 191 del 2005" -/
theorem v2_006G0237_art_135__para_2 : (esitoAl ⟨20071220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0238#art_1__para_2: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_006G0238_art_1__para_2 : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0238#art_3__para_1: rinvio_abrogato, "articolo 35, commi 1 e 2, del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_006G0238_art_3__para_1 : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0288#art_2__para_3: rinvio_abrogato, "registro dei revisori contabili istituito ai sensi del decreto legislativo 27 gennaio 1992" -/
theorem v2_006G0288_art_2__para_3 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0001#art_1__para_1: rinvio_abrogato, "il decreto legislativo 2 maggio 1994, n. 319" -/
theorem v2_007G0001_art_1__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0062#art_15__para_1: rinvio_abrogato, "si applicano le disposizioni contenute nel decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_007G0062_art_15__para_1 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0062#art_2__para_1: rinvio_abrogato, "entita' giuridica partecipante; che e' destinata" -/
theorem v2_007G0062_art_2__para_1 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0113#art_1__para_1: rinvio_abrogato, "in attuazione degli articoli 20 e 21 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_007G0113_art_1__para_1 : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0120#art_1__para_1: rinvio_abrogato, "in attuazione degli articoli 20 e 21 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_007G0120_art_1__para_1 : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0122#art_7__para_5: rinvio_abrogato, "nel rispetto delle modalita' previste dagli articoli 20 e 21 del decreto legislativo 30 gi" -/
theorem v2_007G0122_art_7__para_5 : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0139#art_29__para_4: rinvio_abrogato, "articolo 17 del codice dei contratti pubblici relativi a lavori, servizi e forniture, di c" -/
theorem v2_007G0139_art_29__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0139#art_9__para_9: rinvio_abrogato, "articolo 17, comma 3, del codice dei contratti pubblici relativi a lavori, servizi e forni" -/
theorem v2_007G0139_art_9__para_9 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0170#art_10__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica del 10 novembre 1997, n. 513" -/
theorem v2_007G0170_art_10__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0201#art_5__para_1: rinvio_abrogato, "del decreto legislativo n. 151, del 2005" -/
theorem v2_007G0201_art_5__para_1 : (esitoAl ⟨0, [⟨1900, 20140314, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0201#art_6__para_1: rinvio_abrogato, "i dati previsti ai commi 6 e 7 dell'articolo 13 del decreto legislativo 25 luglio 2005, n." -/
theorem v2_007G0201_art_6__para_1 : (esitoAl ⟨0, [⟨1300, 0, [(600, 20140314)]⟩]⟩ ⟨0, 1300, 600, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 0, [(700, 20140314)]⟩]⟩ ⟨0, 1300, 700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 008G0012#art_8__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 luglio 1986, n. 545" -/
theorem v2_008G0012_art_8__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_3__para_1: rinvio_abrogato, "del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_3__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_3__para_3: rinvio_abrogato, "articolo 6, comma 9, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_3__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_4__para_3: rinvio_abrogato, "articolo 6, comma 11, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_4__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_5__para_2: rinvio_abrogato, "articolo 6, comma 7, lettera m), del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_5__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_5__para_4: rinvio_abrogato, "articolo 10, comma 5, del decreto del Presidente della Repubblica 25 gennaio 2000, n. 34" -/
theorem v2_008G0040_art_5__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0067#art_1__para_1: rinvio_abrogato, "articoli 20 e 21 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_008G0067_art_1__para_1 : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0067#art_2__para_4: rinvio_abrogato, "articoli 11 e 22, comma 5, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_008G0067_art_2__para_4 : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0106#art_3__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_008G0106_art_3__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0106#art_3__para_2: rinvio_abrogato, "articolo 5, comma 2, del decreto legislativo n. 123 del 1998" -/
theorem v2_008G0106_art_3__para_2 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0122#art_1__para_1: rinvio_abrogato, "decreto legislativo 9 aprile 2003, n. 96" -/
theorem v2_008G0122_art_1__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0122#art_1__para_2: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_008G0122_art_1__para_2 : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_11__para_3: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0135_art_11__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_11__para_4: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0135_art_11__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_11__para_5: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0135_art_11__para_5 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_10__para_2: rinvio_abrogato, "allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_10__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_15__para_3: rinvio_abrogato, "articolo 31 dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_15__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_1__para_1: rinvio_abrogato, "articolo 28, comma 4, dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_1__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_3__para_3: rinvio_abrogato, "articolo 37 dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_3__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_4__para_2: rinvio_abrogato, "articolo 30, comma 5, dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_4__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_6__para_3: rinvio_abrogato, "articoli 33 e 34 dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_6__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_8__para_3: rinvio_abrogato, "Parti II e III del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_8__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0161#art_1__para_1: rinvio_abrogato, "articolo 92, comma 5 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0161_art_1__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_10: rinvio_abrogato, "articolo 142, comma 4, del citato decreto legislativo n. 163 del 2006" -/
theorem v2_008G0189_art_1__para_10 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_6: rinvio_abrogato, "articolo 133, comma 1-bis, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0189_art_1__para_6 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_8: rinvio_abrogato, "articolo 133, comma 7, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0189_art_1__para_8 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0201#art_8__para_3: rinvio_abrogato, "di quelle di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0201_art_8__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0043#art_1__para_3: rinvio_abrogato, "articolo 4, comma 9, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0043_art_1__para_3 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0043#art_9__para_4: rinvio_abrogato, "articolo 4, comma 6, lettera e), del decreto legislativo n. 162 del 2007" -/
theorem v2_009G0043_art_9__para_4 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0044#art_1__para_1: rinvio_abrogato, "«decreto legislativo»: decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0044_art_1__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0069#art_13__para_3: rinvio_abrogato, "di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0069_art_13__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0069#art_1__para_2: rinvio_abrogato, "ai sensi del codice dei contratti pubblici relativi a lavori, servizi e forniture, di cui " -/
theorem v2_009G0069_art_1__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0069#art_32__para_7: rinvio_abrogato, "prevista dal codice di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0069_art_32__para_7 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0074#art_1__para_1: rinvio_abrogato, "articolo 95, comma 1, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0074_art_1__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0074#art_8__para_3: rinvio_abrogato, "articolo 38 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0074_art_8__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_3: rinvio_abrogato, "legge 8 luglio 1961, n. 642" -/
theorem v2_009G0117_art_3__para_3 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_6: rinvio_abrogato, "decreti legislativi 30 dicembre 1997, n. 490, e 5 ottobre 2000, n. 298" -/
theorem v2_009G0117_art_3__para_6 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_7: rinvio_abrogato, "articolo 25 del decreto legislativo 8 maggio 2001, n. 215" -/
theorem v2_009G0117_art_3__para_7 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0145#art_2__para_2: rinvio_abrogato, "articolo 26 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0145_art_2__para_2 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0046#art_1__para_2: rinvio_abrogato, "articolo 15, comma 6, del decreto del Presidente della Repubblica 26 novembre 2007, n. 233" -/
theorem v2_010G0046_art_1__para_2 : (esitoAl ⟨20140829, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0048#art_2__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0048_art_2__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0048#art_34-bis__para_4: rinvio_abrogato, "si applicano le disposizioni del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0048_art_34_bis__para_4 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0062#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_010G0062_art_5__para_1 : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1060__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_1060__para_2 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1062__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_1062__para_2 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_162__para_4: rinvio_abrogato, "articolo 90 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_162__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_22__para_1: rinvio_abrogato, "emanato con decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_22__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0101#art_49__para_3: rinvio_abrogato, "del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0101_art_49__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0101#art_51__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_010G0101_art_51__para_1 : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0102#art_1__para_1: rinvio_abrogato, "decreto legislativo 8 maggio 2001, n. 215" -/
theorem v2_010G0102_art_1__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0145#art_41__para_1: rinvio_abrogato, "comma ibis dell' articolo 214-bis" -/
theorem v2_010G0145_art_41__para_1 : (esitoAl ⟨20240926, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0156#art_27__para_1: rinvio_abrogato, "registro dei revisori contabili di cui al decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_010G0156_art_27__para_1 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0168#art_29__para_4: rinvio_abrogato, "articoli 31 e seguenti del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_010G0168_art_29__para_4 : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0184#art_3__para_6: rinvio_abrogato, "articolo 5 del decreto legislativo 12 aprile 2006, n.163" -/
theorem v2_010G0184_art_3__para_6 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0189#art_6__para_1: rinvio_abrogato, "le disposizioni di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0189_art_6__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0208#art_14__para_1: rinvio_abrogato, "articolo 52 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_010G0208_art_14__para_1 : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0211#art_6__para_3: rinvio_abrogato, "articolo 118, comma 11, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0211_art_6__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0216#art_4__para_1: rinvio_abrogato, "decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_010G0216_art_4__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0222#art_1__para_2: rinvio_abrogato, "articolo 57 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0222_art_1__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0239#art_10__para_7: rinvio_abrogato, "regio decreto 6 febbraio 1933, n. 391" -/
theorem v2_010G0239_art_10__para_7 : (esitoAl ⟨20221005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_12__para_3: rinvio_abrogato, "art. 13 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_12__para_3 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_3__para_1: rinvio_abrogato, "di cui al capo II del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_3__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0082#art_2__para_2: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_011G0082_art_2__para_2 : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 011G0083#art_2__para_11: rinvio_abrogato, "articolo 56 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_011G0083_art_2__para_11 : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0107#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera q), del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_011G0107_art_1__para_1 : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_11__para_7: rinvio_abrogato, "articolo 7, comma 8, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_11__para_7 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_12__para_2: rinvio_abrogato, "dagli articoli 127 e 128 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_12__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_14__para_28: rinvio_abrogato, "ai sensi del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_14__para_28 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_14__para_9: rinvio_abrogato, "ai sensi del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_011G0146_art_14__para_9 : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0199#art_7__para_1: rinvio_abrogato, "a norma degli articoli 65 e 67 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_011G0199_art_7__para_1 : (esitoAl ⟨0, [⟨6500, 20180810, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨6700, 20180810, []⟩]⟩ ⟨0, 6700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0201#art_83__para_2: rinvio_abrogato, "articolo 176 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_83__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_84__para_4: rinvio_abrogato, "lettera b) dell'articolo 38 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_84__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_88__para_4-quinquies: rinvio_abrogato, "articolo 79, comma 5-bis, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_88__para_4_quinquies : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_91__para_7-bis: rinvio_abrogato, "articolo 7, comma 10, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_91__para_7_bis : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_92__para_2-ter: rinvio_abrogato, "articolo 76, comma 6, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_011G0201_art_92__para_2_ter : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_97__para_1: rinvio_abrogato, "articolo 6-bis del codice di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_97__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0206#art_3__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 2 febbraio 2001, n. 28" -/
theorem v2_011G0206_art_3__para_1 : (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_17__para_5: rinvio_abrogato, "decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_17__para_5 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_19__para_2: rinvio_abrogato, "articolo 13 del decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_19__para_2 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_23__para_3: rinvio_abrogato, "decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_23__para_3 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_23__para_5: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_23__para_5 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_24__para_1: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_24__para_1 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_25__para_1: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_25__para_1 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_25__para_4: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_25__para_4 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_3__para_2: rinvio_abrogato, "articolo 3 del decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_3__para_2 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_1__para_2: rinvio_abrogato, "comma 5 dell'articolo 92, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_1__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_1__para_3: rinvio_abrogato, "articolo 92, comma 5, del citato decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_1__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_1__para_6: rinvio_abrogato, "articolo 90 comma 6 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_1__para_6 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_2__para_4: rinvio_abrogato, "comma 8 dell'articolo 141 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_2__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_2__para_6: rinvio_abrogato, "articolo 141 comma 7 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_2__para_6 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_4__para_1: rinvio_abrogato, "comma 5 dell'articolo 92 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_4__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_4__para_2: rinvio_abrogato, "articolo 92, comma 5 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_4__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0218#art_12__para_1: rinvio_abrogato, "articolo 13, comma 6, lettera a), del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_011G0218_art_12__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0218#art_17__para_1: rinvio_abrogato, "decreto legislativo 19 novembre 2008, n. 194" -/
theorem v2_011G0218_art_17__para_1 : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0218#art_26__para_1: rinvio_abrogato, "articolo 13, comma 6, lettera a), del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_011G0218_art_26__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0218#art_30__para_1: rinvio_abrogato, "decreto legislativo 19 novembre 2008, n. 194" -/
theorem v2_011G0218_art_30__para_1 : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0222#art_4__para_2: rinvio_abrogato, "comma 3 dell'articolo 58-bis del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_011G0222_art_4__para_2 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0234#art_18__para_1: rinvio_abrogato, "articolo 3, comma 15-ter, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0234_art_18__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0234#art_24__para_1: rinvio_abrogato, "articolo 12, comma 1, del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_011G0234_art_24__para_1 : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0238#art_15__para_1: rinvio_abrogato, "articolo 118, comma 3, secondo periodo, del codice di cui al decreto legislativo 12 aprile" -/
theorem v2_011G0238_art_15__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0247#art_10__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 settembre 1972, n. 633" -/
theorem v2_011G0247_art_10__para_1 : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0247#art_10__para_9: rinvio_abrogato, "risultanti dell'applicazione degli studi medesimi" -/
theorem v2_011G0247_art_10__para_9 : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0005#art_20__para_1: rinvio_abrogato, "articolo 4, comma 8, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_012G0005_art_20__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0005#art_21__para_1: rinvio_abrogato, "articolo 26 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_012G0005_art_21__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0019#art_61__para_1: rinvio_abrogato, "articolo 199-bis del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0019_art_61__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0046#art_6__para_1: rinvio_abrogato, "trova applicazione il decreto legislativo 25 febbraio 2000, n. 61" -/
theorem v2_012G0046_art_6__para_1 : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_87__para_2: rinvio_abrogato, "articolo 3, comma 5, del decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_012G0084_art_87__para_2 : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_10__para_7: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_10__para_7 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_14__para_1: rinvio_abrogato, "articolo 153 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_14__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_1__para_1: rinvio_abrogato, "articolo 157 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_1__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_1__para_2: rinvio_abrogato, "articolo 157 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_1__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_24__para_5: rinvio_abrogato, "secondo le modalita' e le procedure di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_24__para_5 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_3__para_1: rinvio_abrogato, "articolo 153 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_3__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_60__para_5: rinvio_abrogato, "articolo 7, commi 1 e 4, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_60__para_5 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_62__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_62__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_62__para_2: rinvio_abrogato, "di cui al decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_62__para_2 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_62__para_5: rinvio_abrogato, "articolo 3, comma 2, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_62__para_5 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0115#art_2__para_32: rinvio_abrogato, "ai sensi dell'articolo 2, comma 1, lettera m), del testo unico dell'apprendistato, di cui " -/
theorem v2_012G0115_art_2__para_32 : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_52: rinvio_abrogato, "a norma del testo unico di cui al decreto legislativo 14 settembre 2011, n. 167" -/
theorem v2_012G0115_art_4__para_52 : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0126#art_9__para_1: rinvio_abrogato, "codice dei contratti pubblici di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0126_art_9__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0126#art_9__para_2: rinvio_abrogato, "articolo 28 del codice dei contratti pubblici di cui al decreto legislativo 12 aprile 2006" -/
theorem v2_012G0126_art_9__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0180#art_15__para_2: rinvio_abrogato, "articoli 56 e 57 del decreto del Presidente della Repubblica 8 febbraio 1954, n. 320" -/
theorem v2_012G0180_art_15__para_2 : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0201#art_11__para_4: rinvio_abrogato, "articolo 3, comma 15-ter, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0201_art_11__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0201#art_19__para_5: rinvio_abrogato, "articolo 3, comma 34, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0201_art_19__para_5 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0213#art_1__para_16: rinvio_abrogato, "codice dei contratti pubblici relativi a lavori, servizi e forniture, di cui al decreto le" -/
theorem v2_012G0213_art_1__para_16 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_45__para_4: rinvio_abrogato, "ai sensi del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_086U0917_art_45__para_4 : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_96__para_11: rinvio_abrogato, "della Parte V del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_086U0917_art_96__para_11 : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0006#art_36__para_2: rinvio_abrogato, "art. 49 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_093G0006_art_36__para_2 : (esitoAl ⟨0, [⟨4900, 20010326, []⟩]⟩ ⟨0, 4900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 094G0164#art_9__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_094G0164_art_9__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0291#art_390__para_3: rinvio_abrogato, "Ai sensi del decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_094G0291_art_390__para_3 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_44__para_3: rinvio_abrogato, "decreto legislativo 12 maggio 1995, n. 196" -/
theorem v2_095G0426_art_44__para_3 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_58__para_5: rinvio_abrogato, "art. 12 del decreto del Presidente della Repubblica 4 novembre 1979, n. 691" -/
theorem v2_095G0426_art_58__para_5 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_10-bis__para_6: rinvio_abrogato, "acquisiti di tabacchi lavorati" -/
theorem v2_095G0523_art_10_bis__para_6 : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_39-terdecies__para_1: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_095G0523_art_39_terdecies__para_1 : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_39-terdecies__para_4: rinvio_abrogato, "decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_095G0523_art_39_terdecies__para_4 : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0644#art_28__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica del 18 aprile 1994, n. 526" -/
theorem v2_096G0644_art_28__para_6 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_1__para_117: rinvio_abrogato, "articolo 3, comma 1, del decreto-legge 25 luglio 1992, n. 349" -/
theorem v2_096G0686_art_1__para_117 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_1: rinvio_abrogato, "cose d'interesse artistico e storico di cui alla legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0489_art_10__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_4: rinvio_abrogato, "cose d'interesse artistico e storico di cui alla legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0489_art_10__para_4 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_6: rinvio_abrogato, "compenso massimo previsto dal decreto del Presidente della Repubblica 10 ottobre 1994, n. " -/
theorem v2_097G0489_art_10__para_6 : (esitoAl ⟨20100902, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_112__para_3: rinvio_abrogato, "di cui al decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0159_art_112__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_119__para_1: rinvio_abrogato, "dell'allegato I al decreto legislativo 13 aprile 1999, n. 123" -/
theorem v2_098G0159_art_119__para_1 : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_140__para_1: rinvio_abrogato, "dal decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_098G0159_art_140__para_1 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_69__para_1: rinvio_abrogato, "dell'articolo 12 del decreto del Presidente della Repubblica 17 maggio 1988, n. 175" -/
theorem v2_098G0159_art_69__para_1 : (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0159#art_85__para_1: rinvio_abrogato, "indicati dal decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0159_art_85__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0350#art_11__para_6: rinvio_abrogato, "articolo 12 del decreto del Presidente della Repubblica 9 maggio 2001, n. 324" -/
theorem v2_099G0350_art_11__para_6 : (esitoAl ⟨20110707, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0351#art_3__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica del 24 luglio 1996, n. 459" -/
theorem v2_099G0351_art_3__para_1 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0366#art_10__para_6-quinquies: rinvio_abrogato, "comma 1 dell'articolo 5 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_099G0366_art_10__para_6_quinquies : (esitoAl ⟨0, [⟨500, 20091201, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0372#art_13__para_2: rinvio_abrogato, "articolo 6, comma 5, del decreto legislativo 3 febbraio 1993, n. 29" -/
theorem v2_099G0372_art_13__para_2 : (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20030423, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00043#art_8__para_3: rinvio_abrogato, "di cui all'articolo 6, comma 3, del testo unico dell'apprendistato, di cui al decreto legi" -/
theorem v2_13G00043_art_8__para_3 : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00001#art_17__para_1: rinvio_abrogato, "articolo 176 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_15G00001_art_17__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00159#art_19__para_11: rinvio_abrogato, "articolo 50-bis, comma 3, lettera a), del codice dell'amministrazione digitale" -/
theorem v2_15G00159_art_19__para_11 : (esitoAl ⟨0, [⟨5002, 20160826, []⟩]⟩ ⟨0, 5002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00103#art_17-bis__para_2: rinvio_abrogato, "posizioni organizzative di cui agli articoli 199 e 223 del decreto legislativo 13 ottobre " -/
theorem v2_17G00103_art_17_bis__para_2 : (esitoAl ⟨0, [⟨22300, 20230422, []⟩]⟩ ⟨0, 22300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨22300, 20230422, []⟩]⟩ ⟨0, 22300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00103#art_7__para_2: rinvio_abrogato, "fatte salve le procedure previste dal decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00103_art_7__para_2 : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00217#art_10__para_2: rinvio_abrogato, "degli articoli 34 e 35 del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_17G00217_art_10__para_2 : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00060#art_10__para_3: rinvio_abrogato, "articolo 80 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_18G00060_art_10__para_3 : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00121#art_160__para_4: rinvio_abrogato, "Le stazioni appaltanti di cui al decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00121_art_160__para_4 : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00012#art_3__para_1: rinvio_abrogato, "articolo 50, comma 2, del decreto legislativo 5 aprile 2006, n. 160" -/
theorem v2_21G00012_art_3__para_1 : (esitoAl ⟨0, [⟨5000, 0, [(200, 20240328)]⟩]⟩ ⟨0, 5000, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

end Dvns.RepertiV2
