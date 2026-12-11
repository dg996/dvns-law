import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.RepertiV2
open Dvns Dvns.Testo

/-- 000G0001#art_4__para_6: rinvio_abrogato, "a norma dell'articolo 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0001_art_4__para_6_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0001#art_5__para_1: rinvio_abrogato, "articoli 172 e seguenti del decreto del Presidente della Repubblica 29 dicembre 1973, n. 1" -/
theorem v2_000G0001_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨17200, 20100315, []⟩]⟩ ⟨0, 17200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0002#art_4__para_3: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575, e successive modificazioni" -/
theorem v2_000G0002_art_4__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0002#art_4__para_4: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575, e successive modificazioni" -/
theorem v2_000G0002_art_4__para_4_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0002#art_6__para_1: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575, e successive modificazioni" -/
theorem v2_000G0002_art_6__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0010#art_15__para_1: rinvio_abrogato, "legge 30 dicembre 1971, n. 1204" -/
theorem v2_000G0010_art_15__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0021#art_1__para_1: rinvio_abrogato, "articolo 7 della legge 4 novembre 1965, n. 1213" -/
theorem v2_000G0021_art_1__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0021#art_2__para_1: rinvio_abrogato, "articolo 48 della legge 4 novembre 1965, n. 1213" -/
theorem v2_000G0021_art_2__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0024#art_9__para_1: rinvio_abrogato, "articolo 7, primo comma, della legge 22 maggio 1973, n. 269" -/
theorem v2_000G0024_art_9__para_1_rinvio : (esitoAl ⟨20031110, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0030#art_10__para_1: rinvio_abrogato, "articolo 12 del regio decreto 10 settembre 1923, n. 1955" -/
theorem v2_000G0030_art_10__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0048#art_16__para_1: rinvio_abrogato, "articoli 22 e 24 della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0048_art_16__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0049#art_3__para_7: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_000G0049_art_3__para_7_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0055#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 dicembre 1992, n. 555" -/
theorem v2_000G0055_art_1__para_1_rinvio : (esitoAl ⟨20080804, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0074#art_1__para_1: rinvio_abrogato, "articolo 9, comma 1, del decreto legislativo 21 novembre 1997, n. 461" -/
theorem v2_000G0074_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨900, 20101229, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0077#art_10__para_5: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0077_art_10__para_5_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0077#art_18__para_4: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0077_art_18__para_4_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0077#art_22__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0077_art_22__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0079#art_8__para_1: rinvio_abrogato, "Ai sensi dell'articolo 8 della legge 11 ottobre 1986, n. 713" -/
theorem v2_000G0079_art_8__para_1_rinvio : (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0079#art_8__para_2: rinvio_abrogato, "di cui al comma 15 del citato articolo 8 della legge n. 713 del 1986" -/
theorem v2_000G0079_art_8__para_2_rinvio : (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0085#art_10__para_1: rinvio_abrogato, "articolo 10, comma 1-bis, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0085_art_10__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0085#art_10__para_3: rinvio_abrogato, "articolo 9-ter del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0085_art_10__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0085#art_11__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0085_art_11__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0085#art_13__para_2-bis: rinvio_abrogato, "articolo 14-bis, commi 2" -/
theorem v2_000G0085_art_13__para_2_bis_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0085#art_15__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0085_art_15__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0085#art_1__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0085_art_1__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0085#art_5__para_2: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0085_art_5__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0092#art_7__para_1: rinvio_abrogato, "articolo 7, comma 1, della legge 30 dicembre 1971, n. 1204" -/
theorem v2_000G0092_art_7__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0092#art_7__para_2: rinvio_abrogato, "di cui al decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0092_art_7__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0099#art_1__para_16: rinvio_abrogato, "ai sensi dell'articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0099_art_1__para_16_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0102#art_1__para_2: rinvio_abrogato, "se risultano conformi a quanto disposto dal decreto legislativo 12 dicembre 1996, n. 615" -/
theorem v2_000G0102_art_1__para_2_rinvio : (esitoAl ⟨20071106, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0102#art_2__para_4: rinvio_abrogato, "all'articolo 12 del decreto legislativo 12 novembre 1996, n. 614" -/
theorem v2_000G0102_art_2__para_4_rinvio : (esitoAl ⟨20010509, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0108#art_5__para_1: rinvio_abrogato, "ne e' tale da distinguerlo" -/
theorem v2_000G0108_art_5__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0109#art_8__para_2: rinvio_abrogato, "articolo 3, comma 6, lettera r)" -/
theorem v2_000G0109_art_8__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0114#art_1__para_4: rinvio_abrogato, "articolo 4, comma 1, del decreto legislativo n. 261 del 1999" -/
theorem v2_000G0114_art_1__para_4_rinvio : (esitoAl ⟨0, [⟨400, 20170804, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0114#art_3__para_1: rinvio_abrogato, "articolo 10, comma 2, del decreto legislativo n. 261 del 1999" -/
theorem v2_000G0114_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 20251230, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0114#art_4__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo n. 261 del 1999" -/
theorem v2_000G0114_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 20251230, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0116#art_6__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo n. 261 del 1999" -/
theorem v2_000G0116_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20170804, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0124#art_6__para_1: rinvio_abrogato, "riconosciute ai fini della legge 30 luglio 1998, n. 281" -/
theorem v2_000G0124_art_6__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0134#art_3__para_1: rinvio_abrogato, "ai sensi dell'articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0134_art_3__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0142#art_9__para_1: rinvio_abrogato, "dal soggetto gestore del fondo di cui all'articolo 2 della legge 14 agosto 1971, n. 819" -/
theorem v2_000G0142_art_9__para_1_rinvio : (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0151#art_2__para_1: rinvio_abrogato, "ai sensi della legge 24 dicembre 1986, n. 958" -/
theorem v2_000G0151_art_2__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0159#art_4__para_1: rinvio_abrogato, "articolo 20 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_000G0159_art_4__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0159#art_7__para_2: rinvio_abrogato, "articolo 8 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0159_art_7__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0166#art_3__para_1: rinvio_abrogato, "articolo 19, commi 4 e seguenti, della legge 11 luglio 1978, n. 382" -/
theorem v2_000G0166_art_3__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0166#art_4__para_1: rinvio_abrogato, "articolo 19, commi 4 e seguenti, della legge 11 luglio 1978, n. 382" -/
theorem v2_000G0166_art_4__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0171#art_2__para_1: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_000G0171_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0171#art_3__para_1: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_000G0171_art_3__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0171#art_4__para_1: rinvio_abrogato, "articoli 27" -/
theorem v2_000G0171_art_4__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0171#art_5__para_1: rinvio_abrogato, "articoli 27" -/
theorem v2_000G0171_art_5__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0171#art_7__para_1: rinvio_abrogato, "decreto legislativo 24 febbraio 1997, n. 39" -/
theorem v2_000G0171_art_7__para_1_rinvio : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_12__para_7: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15, e successive modifiche e integ" -/
theorem v2_000G0175_art_12__para_7_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_14__para_1: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0175_art_14__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_6__para_3: rinvio_abrogato, "resa ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0175_art_6__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_6__para_4: rinvio_abrogato, "della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0175_art_6__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_7__para_3: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15, e successive modifiche e integ" -/
theorem v2_000G0175_art_7__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_8__para_9: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15, e successive modifiche e integ" -/
theorem v2_000G0175_art_8__para_9_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0177#art_1__para_1: rinvio_abrogato, "decreto Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_000G0177_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0177#art_3__para_2: rinvio_abrogato, "articolo 10 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_000G0177_art_3__para_2_rinvio : (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0179#art_4__para_2: rinvio_abrogato, "a norma della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0179_art_4__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0179#art_7__para_1: rinvio_abrogato, "della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0179_art_7__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0183#art_15__para_1: rinvio_abrogato, "nel rispetto delle disposizioni del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_000G0183_art_15__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_1__para_1: rinvio_abrogato, "recate dal decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_000G0199_art_1__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_2__para_1: rinvio_abrogato, "di cui al decreto legislativo 30 dicembre 1992, n. 536" -/
theorem v2_000G0199_art_2__para_1_rinvio : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_5__para_1: rinvio_abrogato, "articolo 6, comma 1, del decreto legislativo 30 dicembre 1992, n. 536" -/
theorem v2_000G0199_art_5__para_1_rinvio : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0200#art_1__para_1: rinvio_abrogato, "della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0200_art_1__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0210#art_14__para_7-bis: rinvio_abrogato, "articolo 80, comma 5, lettera c-bis), del codice dei contratti pubblici" -/
theorem v2_000G0210_art_14__para_7_bis_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0217#art_9__para_1: rinvio_abrogato, "decreto legislativo3 agosto 1998" -/
theorem v2_000G0217_art_9__para_1_rinvio : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0222#art_1__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 13 aprile 1999 n. 123" -/
theorem v2_000G0222_art_1__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0222#art_3__para_1: rinvio_abrogato, "articolo 4, commi 1" -/
theorem v2_000G0222_art_3__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0227#art_1__para_4: rinvio_abrogato, "art. 1 della legge 11 luglio 1986, n. 390" -/
theorem v2_000G0227_art_1__para_4_rinvio : (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0229#art_3__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 agosto 1982, n. 736" -/
theorem v2_000G0229_art_3__para_1_rinvio : (esitoAl ⟨20070202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0229#art_3__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 23 agosto 1982, n. 857" -/
theorem v2_000G0229_art_3__para_2_rinvio : (esitoAl ⟨20070202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0235#art_2__para_1: rinvio_abrogato, "non possono svolgersi in deroga alla legge 23 ottobre 1960, n. 1369" -/
theorem v2_000G0235_art_2__para_1_rinvio : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0235#art_3__para_1: rinvio_abrogato, "anche in deroga all'articolo 1 della legge 23 ottobre 1960, n. 1369" -/
theorem v2_000G0235_art_3__para_1_rinvio : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0237#art_7__para_1: rinvio_abrogato, "incarichi dingenziali" -/
theorem v2_000G0237_art_7__para_1_rinvio : (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0246#art_16__para_2: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0246_art_16__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0246#art_16__para_3: rinvio_abrogato, "articolo 8 della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0246_art_16__para_3_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0246#art_18__para_1: rinvio_abrogato, "articolo 22 della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0246_art_18__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0249#art_16__para_1: rinvio_abrogato, "articolo 6 del regio decreto legislativo 31 maggio 1946, n. 511" -/
theorem v2_000G0249_art_16__para_1_rinvio : (esitoAl ⟨0, [⟨600, 20060127, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0249#art_18__para_4: rinvio_abrogato, "articoli 30 e 31, comma 2, regio decreto legislativo 31 maggio 1946, n. 511" -/
theorem v2_000G0249_art_18__para_4_rinvio : (esitoAl ⟨0, [⟨3000, 20060223, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3100, 20060223, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0250#art_3__para_1: rinvio_abrogato, "articolo 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0250_art_3__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_22__para_1: rinvio_abrogato, "comma 2 dell'articolo 99 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_22__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_23__para_1: rinvio_abrogato, "articolo 106, comma 1, del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_23__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_26__para_1: rinvio_abrogato, "articolo 115 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_26__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_27__para_1: rinvio_abrogato, "articolo 115 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_27__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_31__para_1: rinvio_abrogato, "articolo 149 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_31__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_32__para_1: rinvio_abrogato, "articolo 150 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_32__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_34__para_1: rinvio_abrogato, "articolo 154 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_34__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_35__para_1: rinvio_abrogato, "articolo 136, comma 2, del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_35__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0271#art_35__para_2: rinvio_abrogato, "articolo 139, comma 1, lettera b), del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_000G0271_art_35__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0295#art_10__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 21 settembre 1994, n. 613" -/
theorem v2_000G0295_art_10__para_3_rinvio : (esitoAl ⟨20010208, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0295#art_9__para_1: rinvio_abrogato, "articolo 4 del decreto del Presidente della Repubblica 4 febbraio 1955, n. 72" -/
theorem v2_000G0295_art_9__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0304#art_118__para_2: rinvio_abrogato, "decreto-legge 31 maggio 1994, n. 232" -/
theorem v2_000G0304_art_118__para_2_rinvio : (esitoAl ⟨20080729, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0304#art_143__para_8: rinvio_abrogato, "articolo 1 della legge 31 maggio 1965, n. 575" -/
theorem v2_000G0304_art_143__para_8_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0304#art_145__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_000G0304_art_145__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0304#art_238__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0304_art_238__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0304#art_255__para_7: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0304_art_255__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0305#art_8__para_4: rinvio_abrogato, "articolo 11 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0305_art_8__para_4_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0306#art_22__para_1: rinvio_abrogato, "articolo 54, commi 8 e 9" -/
theorem v2_000G0306_art_22__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0314#art_4__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 20 gennaio 1976, n. 432" -/
theorem v2_000G0314_art_4__para_1_rinvio : (esitoAl ⟨19990804, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0318#art_5__para_2: rinvio_abrogato, "legge 17 febbraio 1982, n. 41" -/
theorem v2_000G0318_art_5__para_2_rinvio : (esitoAl ⟨20040526, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0324#art_4__para_2: rinvio_abrogato, "articolo 3 del decreto del Presidente della Repubblica 4 agosto 1957, n. 918" -/
theorem v2_000G0324_art_4__para_2_rinvio : (esitoAl ⟨20110523, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110411, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0327#art_2__para_7: rinvio_abrogato, "articolo 1, secondo comma, lettera b), della legge 18 aprile 1962, n. 230" -/
theorem v2_000G0327_art_2__para_7_rinvio : (esitoAl ⟨20010906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0330#art_1__para_2: rinvio_abrogato, "articolo 4 della legge 18 maggio 1989, n. 183" -/
theorem v2_000G0330_art_1__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0335#art_6__para_6: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_000G0335_art_6__para_6_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0337#art_10__para_6: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0337_art_10__para_6_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0337#art_11__para_1: rinvio_abrogato, "articolo 30, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_000G0337_art_11__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0337#art_9__para_1: rinvio_abrogato, "commi 7" -/
theorem v2_000G0337_art_9__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0339#art_3__para_5: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0339_art_3__para_5_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0341#art_6__para_1: rinvio_abrogato, "legge 5 agosto 1978, n. 468" -/
theorem v2_000G0341_art_6__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0352#art_2__para_3: rinvio_abrogato, "articoli 7" -/
theorem v2_000G0352_art_2__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0354#art_65-ter__para_7: rinvio_abrogato, "articolo 116 della legge 10 aprile 1954, n. 113" -/
theorem v2_000G0354_art_65_ter__para_7_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0357#art_7__para_2: rinvio_abrogato, "articolo 26, comma 5, del decreto legislativo n. 22/1997" -/
theorem v2_000G0357_art_7__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0358#art_15__para_1: rinvio_abrogato, "articolo 76, comma 1, del decreto legislativo 30 luglio 1999, n. 300" -/
theorem v2_000G0358_art_15__para_1_rinvio : (esitoAl ⟨0, [⟨7600, 20200109, []⟩]⟩ ⟨0, 7600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0362#art_1__para_1: rinvio_abrogato, "articolo 20 del decreto legislativo 26 febbraio 1999, n. 60" -/
theorem v2_000G0362_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20161114, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0365#art_13__para_2: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0365_art_13__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_15__para_4: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0365_art_15__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_16__para_2: rinvio_abrogato, "articolo 9, comma 6, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_16__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_17__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_000G0365_art_17__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_18__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_18__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_20__para_3: rinvio_abrogato, "articolo 9, comma 1, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_20__para_3_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_5__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_5__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_9__para_1: rinvio_abrogato, "articolo 5, comma 1, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0365_art_9__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0366#art_3__para_1: rinvio_abrogato, "articoli 1" -/
theorem v2_000G0366_art_3__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0366#art_5__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_000G0366_art_5__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0369#art_20__para_8: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0369_art_20__para_8_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0370#art_5__para_4-bis: rinvio_abrogato, "articolo 2 del decreto del Presidente della Repubblica 31 gennaio 1996, n. 194" -/
theorem v2_000G0370_art_5__para_4_bis_rinvio : (esitoAl ⟨0, [⟨200, 20110623, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0371#art_11__para_2: rinvio_abrogato, "artt. 8 e 9 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_11__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_12__para_1: rinvio_abrogato, "art. 9 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_12__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_12__para_3: rinvio_abrogato, "art. 9 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_12__para_3_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_1__para_4: rinvio_abrogato, "decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0371_art_1__para_4_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0371#art_8__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_000G0371_art_8__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0383#art_9__para_2: rinvio_abrogato, "articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0383_art_9__para_2_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0384#art_102__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0384_art_102__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0384#art_22__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_000G0384_art_22__para_1_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0384#art_26__para_1: rinvio_abrogato, "articolo 9, comma 1, del decreto legislativo 21 novembre 1997, n. 461" -/
theorem v2_000G0384_art_26__para_1_rinvio : (esitoAl ⟨0, [⟨900, 20101229, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0384#art_26__para_2: rinvio_abrogato, "articolo 11, comma 2, della legge 14 agosto 1993, n. 344" -/
theorem v2_000G0384_art_26__para_2_rinvio : (esitoAl ⟨19980224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 20101229, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0384#art_26__para_3: rinvio_abrogato, "articolo 9, comma 1, del decreto legislativo 21 novembre 1997, n. 461" -/
theorem v2_000G0384_art_26__para_3_rinvio : (esitoAl ⟨0, [⟨900, 20101229, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0384#art_26__para_4: rinvio_abrogato, "articolo 9, comma 1, del decreto legislativo 21 novembre 1997, n. 461" -/
theorem v2_000G0384_art_26__para_4_rinvio : (esitoAl ⟨0, [⟨900, 20101229, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0384#art_44__para_1: rinvio_abrogato, "articolo 3 della legge 24 marzo 1942, n. 315" -/
theorem v2_000G0384_art_44__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0384#art_56__para_1: rinvio_abrogato, "articolo 9, comma 2, della legge 23 dicembre 1999, n.488" -/
theorem v2_000G0384_art_56__para_1_rinvio : (esitoAl ⟨0, [⟨900, 0, [(200, 20020530)]⟩]⟩ ⟨0, 900, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 000G0384#art_5__para_1: rinvio_abrogato, "articolo 4-quinquies del decreto-legge 19 maggio 1997, n. 130" -/
theorem v2_000G0384_art_5__para_1_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_1__para_1_rinvio : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_2__para_1_rinvio : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20141203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_2__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_2__para_2_rinvio : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20141203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_3__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_3__para_2_rinvio : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_4__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1998, n. 497" -/
theorem v2_000G0388_art_4__para_1_rinvio : (esitoAl ⟨20060404, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0388#art_8__para_3: rinvio_abrogato, "decreto del presidente della Repubblica 3 marzo 1993, n. 587" -/
theorem v2_000G0388_art_8__para_3_rinvio : (esitoAl ⟨20141203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0392#art_14__para_2: rinvio_abrogato, "articolo 3, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_000G0392_art_14__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0392#art_19__para_1: rinvio_abrogato, "dell'articolo 12 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0392_art_19__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0392#art_1__para_2: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_000G0392_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0392#art_21__para_3: rinvio_abrogato, "articoli da 37-bis a 38 della legge 11 febbraio 1994, n. 109" -/
theorem v2_000G0392_art_21__para_3_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0401#art_2__para_1: rinvio_abrogato, "articolo 10 del decreto-legge 23 dicembre 1976, n. 857" -/
theorem v2_000G0401_art_2__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0401#art_7__para_1: rinvio_abrogato, "articolo 11 del decreto-legge 23 dicembre 1976, n. 857" -/
theorem v2_000G0401_art_7__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0408#art_2__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0408_art_2__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0427#art_01__para_2: rinvio_abrogato, "articolo 85, comma 1, lettera b), del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_000G0427_art_01__para_2_rinvio : (esitoAl ⟨0, [⟨8500, 20180810, []⟩]⟩ ⟨0, 8500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0433#art_4__para_1: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15, e del decreto del Presidente della Repubblica " -/
theorem v2_000G0433_art_4__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0433#art_7__para_3: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0433_art_7__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0434#art_2__para_2: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0434_art_2__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0441#art_109__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0441_art_109__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0441#art_129__para_2: rinvio_abrogato, "articolo 1 del decreto-legge 4 febbraio 2000, n. 8" -/
theorem v2_000G0441_art_129__para_2_rinvio : (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0441#art_12__para_1: rinvio_abrogato, "comma 2-bis dell'articolo 41 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_000G0441_art_12__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0441#art_131__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 16 marzo 1999, n. 146" -/
theorem v2_000G0441_art_131__para_1_rinvio : (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0441#art_132__para_2: rinvio_abrogato, "articolo 3 della legge 24 luglio 1961, n. 729" -/
theorem v2_000G0441_art_132__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0441#art_44__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_000G0441_art_44__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0442#art_10__para_2: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0442_art_10__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0442#art_30__para_3: rinvio_abrogato, "articolo 2 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0442_art_30__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0442#art_5__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0442_art_5__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0446#art_5__para_1: rinvio_abrogato, "articolo 10, comma 1, della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0446_art_5__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0446#art_5__para_3: rinvio_abrogato, "articolo 13 della legge n. 675 del 1996" -/
theorem v2_000G0446_art_5__para_3_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0446#art_5__para_4: rinvio_abrogato, "articolo 8 della legge n. 675 del 1996" -/
theorem v2_000G0446_art_5__para_4_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0448#art_14__para_2: rinvio_abrogato, "d.p.r. 20 ottobre 1998, n. 403" -/
theorem v2_000G0448_art_14__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0002#art_1__para_1: rinvio_abrogato, "articolo 1 della legge 4 novembre 1965, n. 1213" -/
theorem v2_001G0002_art_1__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0004#art_3__para_1: rinvio_abrogato, "decreto legislativo 8 agosto 1991, n. 256" -/
theorem v2_001G0004_art_3__para_1_rinvio : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0015#art_18__para_1: rinvio_abrogato, "decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_001G0015_art_18__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0015#art_2__para_1: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0015_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0017#art_1__para_2: rinvio_abrogato, "articolo 4, comma 11, della legge 4 novembre 1965, n. 1213" -/
theorem v2_001G0017_art_1__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0017#art_2__para_2: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15, e del decreto del Presidente della Repubblica " -/
theorem v2_001G0017_art_2__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0017#art_3__para_2: rinvio_abrogato, "resa ai sensi e per gli effetti della legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0017_art_3__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0049#art_16__para_1: rinvio_abrogato, "articoli 22" -/
theorem v2_001G0049_art_16__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0049#art_43__para_2: rinvio_abrogato, "decreto legislativo 11 maggio 1999, n. 135" -/
theorem v2_001G0049_art_43__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0049#art_48__para_2: rinvio_abrogato, "articolo 10 della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0049_art_48__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0054#art_1__para_1: rinvio_abrogato, "decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_001G0054_art_1__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0084#art_8__para_5: rinvio_abrogato, "articolo 3 della legge 24 dicembre 1976, n. 898" -/
theorem v2_001G0084_art_8__para_5_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_12__para_1: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575" -/
theorem v2_001G0088_art_12__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_19__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_001G0088_art_19__para_1_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_24__para_1: rinvio_abrogato, "previste dalla legge 31 maggio 1965, n. 575" -/
theorem v2_001G0088_art_24__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_3__para_1: rinvio_abrogato, "dell'articolo 36 del regio decreto 17 agosto 1907, n. 642" -/
theorem v2_001G0088_art_3__para_1_rinvio : (esitoAl ⟨20100702, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100702, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0091#art_6__para_1: rinvio_abrogato, "articolo 19, comma 1, del decreto del Presidente della Repubblica 20 ottobre 1998, n. 428" -/
theorem v2_001G0091_art_6__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0091#art_7__para_2: rinvio_abrogato, "articolo 19, comma 1, del decreto del Presidente della Repubblica 20 ottobre 1998, n. 428" -/
theorem v2_001G0091_art_7__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0093#art_16__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0093_art_16__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0104#art_5__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1979, n. 718" -/
theorem v2_001G0104_art_5__para_2_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0111#art_4__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0111_art_4__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0113#art_21__para_7: rinvio_abrogato, "legge 14 ottobre 1964, n. 1068" -/
theorem v2_001G0113_art_21__para_7_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0115#art_17__para_1: rinvio_abrogato, "legge 30 luglio 1990, n. 217" -/
theorem v2_001G0115_art_17__para_1_rinvio : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250324, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0115#art_18__para_1: rinvio_abrogato, "articolo 1, comma 5, della legge 30 luglio 1990, n. 217" -/
theorem v2_001G0115_art_18__para_1_rinvio : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0116#art_5__para_12: rinvio_abrogato, "decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_001G0116_art_5__para_12_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0123#art_15__para_5: rinvio_abrogato, "articolo 58-ter del decreto legislativo 12 maggio 1995, n. 199" -/
theorem v2_001G0123_art_15__para_5_rinvio : (esitoAl ⟨0, [⟨5803, 20030530, []⟩]⟩ ⟨0, 5803, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0124#art_4__para_4: rinvio_abrogato, "legge 8 luglio 1961, n. 642" -/
theorem v2_001G0124_art_4__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0124#art_8__para_1: rinvio_abrogato, "articolo 6, comma 1, del decreto legislativo 5 ottobre 2000, n. 297" -/
theorem v2_001G0124_art_8__para_1_rinvio : (esitoAl ⟨0, [⟨600, 20100315, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0125#art_37__para_1: rinvio_abrogato, "articoli 21" -/
theorem v2_001G0125_art_37__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0125#art_50__para_3: rinvio_abrogato, "articolo 2 della legge 4 agosto 1984, n. 429" -/
theorem v2_001G0125_art_50__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0125#art_58__para_1: rinvio_abrogato, "7, commi 1" -/
theorem v2_001G0125_art_58__para_1_rinvio : (esitoAl ⟨0, [⟨700, 20100315, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨700, 20100315, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0138#art_3__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0138_art_3__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0144#art_29__para_1: rinvio_abrogato, "comma 57 dell'articolo 3 della legge 24 dicembre 1993, n. 537" -/
theorem v2_001G0144_art_29__para_1_rinvio : (esitoAl ⟨0, [⟨300, 0, [(5700, 20131227)]⟩]⟩ ⟨0, 300, 5700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 001G0148#art_10__para_5: rinvio_abrogato, "Osservatorio nazionale sui rifiuti di cui all'articolo 26 del citato decreto legislativo n" -/
theorem v2_001G0148_art_10__para_5_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_18__para_1: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15, e successive modificazioni" -/
theorem v2_001G0148_art_18__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_18__para_2: rinvio_abrogato, "b) decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_18__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_7__para_2: rinvio_abrogato, "dall'articolo 26 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_7__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_7__para_3: rinvio_abrogato, "semplificazioni procedurali di attuazione del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_7__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0164#art_2__para_4: rinvio_abrogato, "a norma della legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0164_art_2__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0170#art_7__para_6: rinvio_abrogato, "articolo 10 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_001G0170_art_7__para_6_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_2__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_2__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_3__para_3: rinvio_abrogato, "articolo 18 del decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_3__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0176#art_8__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_001G0176_art_8__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0198#art_9__para_2: rinvio_abrogato, "articolo 8 del decreto del Presidente della Repubblica 16 marzo 1999, n. 255" -/
theorem v2_001G0198_art_9__para_2_rinvio : (esitoAl ⟨0, [⟨800, 20020613, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0202#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 24 maggio 1988, n. 233" -/
theorem v2_001G0202_art_1__para_1_rinvio : (esitoAl ⟨20030729, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110707, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0208#art_4__para_3: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_001G0208_art_4__para_3_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0210#art_4__para_1: rinvio_abrogato, "articolo 1 del decreto del Presidente della Repubblica 24 aprile 1982, n. 341" -/
theorem v2_001G0210_art_4__para_1_rinvio : (esitoAl ⟨20001005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0252#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_001G0252_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0260#art_15__para_2: rinvio_abrogato, "108 del decreto legislativo 31 marzo 1998, n. 112" -/
theorem v2_001G0260_art_15__para_2_rinvio : (esitoAl ⟨0, [⟨10800, 20180102, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0260#art_22__para_2: rinvio_abrogato, "articolo 17 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0260_art_22__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0260#art_4__para_2: rinvio_abrogato, "decreto legislativo 3 marzo 1993, n. 92" -/
theorem v2_001G0260_art_4__para_2_rinvio : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0266#art_1__para_1: rinvio_abrogato, "articolo 21 della legge 30 dicembre 1991, n. 413" -/
theorem v2_001G0266_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0272#art_20__para_1: rinvio_abrogato, "articolo 4 della legge 30 luglio 1998, n. 281" -/
theorem v2_001G0272_art_20__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0272#art_21__para_1: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0272_art_21__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0272#art_3__para_1: rinvio_abrogato, "legge 5 dicembre 1985, n. 730" -/
theorem v2_001G0272_art_3__para_1_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0274#art_2__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0274_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨200, 20001207, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0274#art_3__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0274_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0275#art_20__para_2: rinvio_abrogato, "articolo 22 della legge 24 dicembre 1986, n. 958" -/
theorem v2_001G0275_art_20__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0278#art_2__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_001G0278_art_2__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0278#art_3__para_3: rinvio_abrogato, "decreto legislativo n. 74 del 1992" -/
theorem v2_001G0278_art_3__para_3_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0280#art_1__para_1: rinvio_abrogato, "articolo 3, comma 1, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_001G0280_art_1__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0283#art_2__para_1: rinvio_abrogato, "articolo 14 della legge n. 109 del 1994" -/
theorem v2_001G0283_art_2__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0283#art_2__para_2: rinvio_abrogato, "commi da 1" -/
theorem v2_001G0283_art_2__para_2_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0284#art_5__para_1: rinvio_abrogato, "articolo 31 del decreto legislativo 30 luglio 1999, n. 300" -/
theorem v2_001G0284_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨3100, 20040122, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0313#art_1__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0313_art_1__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0313#art_1__para_2: rinvio_abrogato, "articolo 24 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0313_art_1__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0313#art_1__para_3: rinvio_abrogato, "articolo 4, comma 3, lettera m), del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0313_art_1__para_3_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0313#art_3__para_1: rinvio_abrogato, "articolo 143 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0313_art_3__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0313#art_6__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0313_art_6__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0313#art_6__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0313_art_6__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0313#art_6__para_3: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0313_art_6__para_3_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0315#art_1__para_6: rinvio_abrogato, "legge 28 settembre 1939, n. 1822" -/
theorem v2_001G0315_art_1__para_6_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_12__para_1: rinvio_abrogato, "articolo 4, comma 6, della legge 11 febbraio 1994, n. 109" -/
theorem v2_001G0325_art_12__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_24__para_1: rinvio_abrogato, "legge 5 agosto 1978, n. 468" -/
theorem v2_001G0325_art_24__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_3__para_2: rinvio_abrogato, "articolo 5, comma 7, della legge 11 febbraio 1994, n. 109" -/
theorem v2_001G0325_art_3__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_8__para_4: rinvio_abrogato, "articolo 6 della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0325_art_8__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0332#art_1__para_1: rinvio_abrogato, "articolo 5 della legge 30 luglio 1998, n. 281" -/
theorem v2_001G0332_art_1__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0332#art_2__para_1: rinvio_abrogato, "articolo 1 della legge n. 281/1998" -/
theorem v2_001G0332_art_2__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0332#art_6__para_4: rinvio_abrogato, "articolo 5 della legge n. 281/1998" -/
theorem v2_001G0332_art_6__para_4_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0333#art_2__para_1: rinvio_abrogato, "articolo 7 della legge 30 luglio 1998, n. 281" -/
theorem v2_001G0333_art_2__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0334#art_3__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 28 luglio 1999, n. 318" -/
theorem v2_001G0334_art_3__para_5_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0334#art_3__para_7: rinvio_abrogato, "articolo 21, comma 4, lettera a), della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0334_art_3__para_7_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0334#art_5__para_5: rinvio_abrogato, "articoli 10" -/
theorem v2_001G0334_art_5__para_5_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0334#art_5__para_7: rinvio_abrogato, "decreto del Presidente della Repubblica 28 luglio 1999, n. 318" -/
theorem v2_001G0334_art_5__para_7_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0334#art_9__para_7: rinvio_abrogato, "articolo 23 della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0334_art_9__para_7_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0335#art_23__para_1: rinvio_abrogato, "articolo 22 della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0335_art_23__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0335#art_9__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0335_art_9__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0337#art_3__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0337_art_3__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0337#art_3__para_6: rinvio_abrogato, "articolo 15, commi 1 e 2, della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0337_art_3__para_6_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0337#art_4__para_1: rinvio_abrogato, "articoli 2 e 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0337_art_4__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0339#art_1__para_6: rinvio_abrogato, "articolo 10 del decreto legislativo 16 marzo 1992, n. 268" -/
theorem v2_001G0339_art_1__para_6_rinvio : (esitoAl ⟨0, [⟨1000, 19720831, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0343#art_13__para_1: rinvio_abrogato, "con le procedure di cui al comma 2" -/
theorem v2_001G0343_art_13__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 20060424, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0349#art_3__para_1: rinvio_abrogato, "legge n. 675/1996" -/
theorem v2_001G0349_art_3__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0353#art_3__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0353_art_3__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_1__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0360_art_1__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_1__para_5: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_1__para_5_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_2__para_1: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_2__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_6__para_1: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_6__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0372#art_11__para_3: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_001G0372_art_11__para_3_rinvio : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 001G0372#art_11__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 21 dicembre 1999, n. 554" -/
theorem v2_001G0372_art_11__para_4_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0372#art_16__para_6: rinvio_abrogato, "articolo 4, comma 2, del decreto legislativo 20 agosto 2002, n. 190" -/
theorem v2_001G0372_art_16__para_6_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0372#art_52-bis__para_3: rinvio_abrogato, "decreto legislativo 20 agosto 2002, n. 190" -/
theorem v2_001G0372_art_52_bis__para_3_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0373#art_16__para_3: rinvio_abrogato, "legge 20 giugno 1909, n. 364" -/
theorem v2_001G0373_art_16__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0373#art_55__para_1: rinvio_abrogato, "legge 10 febbraio 2000, n. 30" -/
theorem v2_001G0373_art_55__para_1_rinvio : (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0378#art_7__para_2: rinvio_abrogato, "articolo 4 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_001G0378_art_7__para_2_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0378#art_7__para_3: rinvio_abrogato, "articolo 7, comma 1, lettera a), della legge 30 dicembre 1971, n. 1204" -/
theorem v2_001G0378_art_7__para_3_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0378#art_7__para_4: rinvio_abrogato, "articolo 7, comma 4, della legge 30 dicembre 1971, n. 1204" -/
theorem v2_001G0378_art_7__para_4_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0378#art_7__para_6: rinvio_abrogato, "articolo 10 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_001G0378_art_7__para_6_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0388#art_1__para_1: rinvio_abrogato, "articolo 66 della legge 23 dicembre 1998, n. 448" -/
theorem v2_001G0388_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0392#art_4__para_3: rinvio_abrogato, "Comitato dei Ministri di cui all'articolo 4 della legge 18 maggio 1989, n. 183" -/
theorem v2_001G0392_art_4__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0411#art_11__para_5: rinvio_abrogato, "in conformita' agli articoli 15 e 27 della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0411_art_11__para_5_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0411#art_1__para_1: rinvio_abrogato, "a norma dell'articolo 6 del decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_001G0411_art_1__para_1_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 20050907, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0427#art_63__para_1: rinvio_abrogato, "art. 2 della legge 11 febbraio 1994, n. 109" -/
theorem v2_001G0427_art_63__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_108__para_1: rinvio_abrogato, "regio decreto 20 settembre 1934, n. 2011" -/
theorem v2_001G0429_art_108__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_108__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 25 gennaio 2000, n. 34" -/
theorem v2_001G0429_art_108__para_3_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_16__para_2: rinvio_abrogato, "articolo 2, comma 5, della legge 11 febbraio 1994, n. 109" -/
theorem v2_001G0429_art_16__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_16__para_2-bis: rinvio_abrogato, "articolo 28, comma 1, lettera c), del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_001G0429_art_16__para_2_bis_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_28-bis__para_3: rinvio_abrogato, "articolo 32, comma 1, lettera g), del decreto legislativo 12 aprile 2006, n.163" -/
theorem v2_001G0429_art_28_bis__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_7__para_1: rinvio_abrogato, "articolo 47 del decreto del Presidente della Repubblica 21 dicembre 1999, n. 554" -/
theorem v2_001G0429_art_7__para_1_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_82__para_9: rinvio_abrogato, "decreto del Presidente della Repubblica n. 384 del 1978" -/
theorem v2_001G0429_art_82__para_9_rinvio : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0438#art_4__para_5: rinvio_abrogato, "individuate ai sensi del decreto legislativo 17 agosto 1999, n. 334" -/
theorem v2_001G0438_art_4__para_5_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0438#art_6__para_1: rinvio_abrogato, "indicati nell'articolo 1 del decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_001G0438_art_6__para_1_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0447#art_10__para_4: rinvio_abrogato, "iscritti al registro dei revisori contabili di cui all'articolo 1 del decreto legislativo " -/
theorem v2_001G0447_art_10__para_4_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_1__para_1: rinvio_abrogato, "le procedure individuate sulla base del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_2__para_3: rinvio_abrogato, "ed in particolare dal decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_2__para_3_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_4__para_1: rinvio_abrogato, "sulla base degli articoli 13 e 14 del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_4__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0468#art_5__para_1: rinvio_abrogato, "enti creditizi e finanziari di cui al decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_001G0468_art_5__para_1_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0474#art_3__para_1: rinvio_abrogato, "ai fini di cui all'articolo 224 del decreto del Presidente della Repubblica 21 dicembre 19" -/
theorem v2_001G0474_art_3__para_1_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0489#art_2__para_2: rinvio_abrogato, "articolo 11 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_001G0489_art_2__para_2_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0506#art_3__para_1: rinvio_abrogato, "articolo 18, comma 1, lettera n) del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0506_art_3__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0506#art_5__para_2: rinvio_abrogato, "articolo 17, comma 6-bis, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0506_art_5__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0509#art_46__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0509_art_46__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0509#art_52__para_10: rinvio_abrogato, "articolo 1, commi 15" -/
theorem v2_001G0509_art_52__para_10_rinvio : (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0509#art_52__para_19: rinvio_abrogato, "articolo 4-quinquies, comma 1, del decreto-legge 19 maggio 1997, n. 130" -/
theorem v2_001G0509_art_52__para_19_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250324, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20040526, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0509#art_54__para_6: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0509_art_54__para_6_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0509#art_55__para_4: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0509_art_55__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0518#art_1__para_1: rinvio_abrogato, "Ferme restando le definizioni previste nell'articolo 1 del decreto legislativo 28 luglio 2" -/
theorem v2_001G0518_art_1__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0518#art_3__para_1: rinvio_abrogato, "di cui all'articolo 4 della legge 30 luglio 1998, n. 281" -/
theorem v2_001G0518_art_3__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0021#art_7__para_1: rinvio_abrogato, "dell'articolo 116 della legge 10 aprile 1954, n. 113, e dell'articolo 1 della legge 27 feb" -/
theorem v2_002G0021_art_7__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0028#art_4__para_2: rinvio_abrogato, "articolo 7, comma 2, punto 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0028_art_4__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_11__para_1: rinvio_abrogato, "articolo 3 della legge 30 luglio 1998, n. 281" -/
theorem v2_002G0038_art_11__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_14__para_1: rinvio_abrogato, "articolo 53 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0038_art_14__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_15__para_1: rinvio_abrogato, "articolo 11, comma 3, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0038_art_15__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_17__para_1: rinvio_abrogato, "decreto legislativo 2 maggio 1994, n. 319" -/
theorem v2_002G0038_art_17__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_23__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 119" -/
theorem v2_002G0038_art_23__para_1_rinvio : (esitoAl ⟨20060406, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060406, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_2__para_1: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0038_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_39__para_1: rinvio_abrogato, "articolo 108 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_002G0038_art_39__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_39__para_2: rinvio_abrogato, "articolo 4, comma 4, del decreto legislativo 26 maggio 2000, n. 187" -/
theorem v2_002G0038_art_39__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0038#art_39__para_3: rinvio_abrogato, "decreto legislativo 26 maggio 2000, n. 187" -/
theorem v2_002G0038_art_39__para_3_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0055#art_5__para_5: rinvio_abrogato, "articolo 3, comma 1, del decreto legislativo 18 aprile 1994, n. 280" -/
theorem v2_002G0055_art_5__para_5_rinvio : (esitoAl ⟨20050321, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0080#art_1__para_1: rinvio_abrogato, "articolo 70 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_002G0080_art_1__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0080#art_2__para_1: rinvio_abrogato, "articolo 83, comma 5 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_002G0080_art_2__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0084#art_2__para_7: rinvio_abrogato, "articolo 1, comma 4, della legge del 20 gennaio 1999, n. 9" -/
theorem v2_002G0084_art_2__para_7_rinvio : (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0084#art_2__para_8: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_002G0084_art_2__para_8_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0090#art_1__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 103" -/
theorem v2_002G0090_art_1__para_1_rinvio : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0099#art_1__para_2: rinvio_abrogato, "articolo 12 del decreto legislativo 30 aprile 1998, n. 173" -/
theorem v2_002G0099_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨1200, 20150505, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0099#art_1__para_8: rinvio_abrogato, "ai sensi della legge 16 marzo 1988, n. 88" -/
theorem v2_002G0099_art_1__para_8_rinvio : (esitoAl ⟨20050527, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0099#art_2__para_1: rinvio_abrogato, "si applica il disposto dell'articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n" -/
theorem v2_002G0099_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0111#art_1__para_1: rinvio_abrogato, "articolo 9 del decreto legislativo 9 maggio 2001, n. 269" -/
theorem v2_002G0111_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0111#art_2__para_2: rinvio_abrogato, "articolo 9, comma 4, del decreto legislativo n. 269 del 2001" -/
theorem v2_002G0111_art_2__para_2_rinvio : (esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0111#art_3__para_7: rinvio_abrogato, "articolo 9, comma 3 del decreto legislativo 9 maggio 2001, n. 269" -/
theorem v2_002G0111_art_3__para_7_rinvio : (esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0111#art_6__para_4: rinvio_abrogato, "articolo 9, comma 3 del decreto legislativo 9 maggio 2001, n. 269" -/
theorem v2_002G0111_art_6__para_4_rinvio : (esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0130#art_1__para_6: rinvio_abrogato, "di cui all'articolo 67 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_002G0130_art_1__para_6_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0134#art_1__para_1: rinvio_abrogato, "autorizzate ai sensi della legge 30 ottobre 1940, n. 1636" -/
theorem v2_002G0134_art_1__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0137#art_265__para_4: rinvio_abrogato, "legge 24 dicembre 1976, n. 900" -/
theorem v2_002G0137_art_265__para_4_rinvio : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0139#art_14__para_3-ter: rinvio_abrogato, "articolo 29, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_002G0139_art_14__para_3_ter_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0144#art_2__para_1: rinvio_abrogato, "ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0144_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0156#art_3__para_2: rinvio_abrogato, "articolo 5 del decreto legislativo 30 luglio 1999, n. 286" -/
theorem v2_002G0156_art_3__para_2_rinvio : (esitoAl ⟨0, [⟨500, 20091027, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0170#art_10__para_5: rinvio_abrogato, "si provvede ai sensi dell'articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. " -/
theorem v2_002G0170_art_10__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0170#art_2__para_3: rinvio_abrogato, "di cui all'articolo 46, comma 1, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0170_art_2__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0180#art_7__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 1 dicembre 1999, n. 477" -/
theorem v2_002G0180_art_7__para_1_rinvio : (esitoAl ⟨20071129, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0190#art_1__para_1: rinvio_abrogato, "articoli 31" -/
theorem v2_002G0190_art_1__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0190#art_1__para_3: rinvio_abrogato, "articolo 31, comma 6, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0190_art_1__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0190#art_1__para_4: rinvio_abrogato, "articolo 33 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0190_art_1__para_4_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0190#art_1__para_5: rinvio_abrogato, "decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_002G0190_art_1__para_5_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0190#art_2__para_1: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0190_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0190#art_3__para_4: rinvio_abrogato, "articoli 31" -/
theorem v2_002G0190_art_3__para_4_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0197#art_1__para_1: rinvio_abrogato, "articolo 1, comma 1, del decreto del Presidente della Repubblica 22 settembre 2000, n. 451" -/
theorem v2_002G0197_art_1__para_1_rinvio : (esitoAl ⟨20030703, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0197#art_1__para_2: rinvio_abrogato, "articolo 2 del decreto del Presidente della Repubblica 22 settembre 2000, n. 451" -/
theorem v2_002G0197_art_1__para_2_rinvio : (esitoAl ⟨20030703, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0197#art_1__para_3: rinvio_abrogato, "articolo 7, comma 1, del decreto del Presidente della Repubblica 22 settembre 2000, n. 451" -/
theorem v2_002G0197_art_1__para_3_rinvio : (esitoAl ⟨20030703, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0197#art_1__para_5: rinvio_abrogato, "articolo 9 del decreto del Presidente della Repubblica 22 settembre 2000, n. 451" -/
theorem v2_002G0197_art_1__para_5_rinvio : (esitoAl ⟨20030703, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0197#art_1__para_6: rinvio_abrogato, "articolo 11 del decreto del Presidente della Repubblica 22 settembre 2000, n. 451" -/
theorem v2_002G0197_art_1__para_6_rinvio : (esitoAl ⟨20030703, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_13__para_5: rinvio_abrogato, "comma 2 dell'articolo 1 della legge 21 dicembre 2001, n. 443" -/
theorem v2_002G0205_art_13__para_5_rinvio : (esitoAl ⟨0, [⟨100, 0, [(200, 20160418)]⟩]⟩ ⟨0, 100, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 002G0205#art_19__para_2: rinvio_abrogato, "programmazione triennale di cui all'articolo 14 della legge 11 febbraio 1994, n. 109" -/
theorem v2_002G0205_art_19__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_1__para_2: rinvio_abrogato, "articolo 5 della legge 30 luglio 1998, n. 281" -/
theorem v2_002G0205_art_1__para_2_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_2__para_10: rinvio_abrogato, "legge 16 ottobre 1975, n. 492, e agli articoli 2" -/
theorem v2_002G0205_art_2__para_10_rinvio : (esitoAl ⟨0, [⟨200, 19930901, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0205#art_34__para_8: rinvio_abrogato, "decreto del Presidente della Repubblica 9 maggio 2001, n. 324" -/
theorem v2_002G0205_art_34__para_8_rinvio : (esitoAl ⟨20110707, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_37__para_4: rinvio_abrogato, "si applicano le disposizioni di cui al decreto legislativo 17 marzo 1995, n. 158" -/
theorem v2_002G0205_art_37__para_4_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_39__para_5: rinvio_abrogato, "articolo 7, comma 2, lettera f), del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_002G0205_art_39__para_5_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_3__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 19 settembre 1997, n. 318" -/
theorem v2_002G0205_art_3__para_3_rinvio : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_7__para_4: rinvio_abrogato, "regolamento di cui al decreto del Presidente della Repubblica 21 dicembre 1999, n. 554" -/
theorem v2_002G0205_art_7__para_4_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_7__para_5: rinvio_abrogato, "articolo 6, comma 1, della legge 11 febbraio 1994, n. 109" -/
theorem v2_002G0205_art_7__para_5_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_7__para_9: rinvio_abrogato, "decreto del Presidente della Repubblica 21 aprile 1993, n. 246" -/
theorem v2_002G0205_art_7__para_9_rinvio : (esitoAl ⟨20170616, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20170616, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0218#art_21__para_1: rinvio_abrogato, "articolo 35, comma 2, del decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_002G0218_art_21__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0228#art_1__para_1: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_002G0228_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 002G0228#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 19 settembre 1997, n. 318" -/
theorem v2_002G0228_art_2__para_1_rinvio : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0228#art_3__para_1: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_002G0228_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 002G0246#art_4__para_1: rinvio_abrogato, "titolo XII, capo III del decreto del Presidente della Repubblica 5 giugno 1976, n. 1076" -/
theorem v2_002G0246_art_4__para_1_rinvio : (esitoAl ⟨20060221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0249#art_11__para_3: rinvio_abrogato, "articolo 4, comma 4, del decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_002G0249_art_11__para_3_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0265#art_2__para_1: rinvio_abrogato, "articolo 3, comma 25, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_002G0265_art_2__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0269#art_2__para_3: rinvio_abrogato, "articolo 89, comma 5, del decreto legislativo 17 marzo 1995, n. 175" -/
theorem v2_002G0269_art_2__para_3_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0278#art_9__para_4: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_002G0278_art_9__para_4_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0281#art_1__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_002G0281_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0281#art_5__para_2: rinvio_abrogato, "articolo 6, comma 12, della legge 24 dicembre 1993, n. 537" -/
theorem v2_002G0281_art_5__para_2_rinvio : (esitoAl ⟨0, [⟨600, 20060412, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0281#art_5__para_3: rinvio_abrogato, "10, comma 3, del decreto del Presidente della Repubblica 20 febbraio 1998, n. 38" -/
theorem v2_002G0281_art_5__para_3_rinvio : (esitoAl ⟨0, [⟨1000, 20080130, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0281#art_6__para_3: rinvio_abrogato, "articolo 6, comma 12, della legge 24 dicembre 1993, n. 537" -/
theorem v2_002G0281_art_6__para_3_rinvio : (esitoAl ⟨0, [⟨600, 20060412, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0288#art_6__para_1: rinvio_abrogato, "legge 5 agosto 1978, n. 468" -/
theorem v2_002G0288_art_6__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0302#art_10__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera c), della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0302_art_10__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0302#art_43__para_1: rinvio_abrogato, "articolo 3, comma 2, della legge 11 gennaio 2001, n. 7" -/
theorem v2_002G0302_art_43__para_1_rinvio : (esitoAl ⟨20050418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0302#art_4__para_1: rinvio_abrogato, "legge 1° marzo 1986, n. 64" -/
theorem v2_002G0302_art_4__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0302#art_4__para_3: rinvio_abrogato, "legge 1° marzo 1986, n. 64" -/
theorem v2_002G0302_art_4__para_3_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0303#art_11__para_1: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_002G0303_art_11__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0303#art_12__para_1: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_002G0303_art_12__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0303#art_13__para_1: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_002G0303_art_13__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0303#art_18__para_1: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_002G0303_art_18__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0303#art_1__para_1: rinvio_abrogato, "articolo 3 del decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_002G0303_art_1__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0320#art_27__para_6: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0320_art_27__para_6_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0326#art_26__para_2: rinvio_abrogato, "di cui all'articolo 7 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_002G0326_art_26__para_2_rinvio : (esitoAl ⟨0, [⟨700, 20091201, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0326#art_32__para_2: rinvio_abrogato, "di cui all'articolo 25 della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0326_art_32__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0326#art_36__para_2: rinvio_abrogato, "decreti legislativi 12 febbraio 1993, n. 39, 21 aprile 1993, n. 124" -/
theorem v2_002G0326_art_36__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0001#art_1__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_003G0001_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0001#art_2__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_003G0001_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0001#art_3__para_1: rinvio_abrogato, "articolo 2 del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_003G0001_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0001#art_4__para_1: rinvio_abrogato, "articolo 3 del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_003G0001_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨300, 20150914, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0001#art_5__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_003G0001_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0001#art_6__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_003G0001_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0001#art_7__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_003G0001_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨500, 20150914, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0006#art_1__para_1: rinvio_abrogato, "articolo 2, comma 5, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0006_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0008#art_2__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 17 agosto 1999, n. 334" -/
theorem v2_003G0008_art_2__para_4_rinvio : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0015#art_10__para_1: rinvio_abrogato, "articolo 15, comma 2, del decreto legislativo 17 aprile 2001, n. 239" -/
theorem v2_003G0015_art_10__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0015#art_16__para_3: rinvio_abrogato, "articolo 8 del decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_003G0015_art_16__para_3_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0015#art_21__para_1: rinvio_abrogato, "articolo 10 della legge 19 gennaio 1955, n. 25" -/
theorem v2_003G0015_art_21__para_1_rinvio : (esitoAl ⟨20110914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0015#art_21__para_2: rinvio_abrogato, "quarto comma dell'articolo 10 della legge 19 gennaio 1955, n. 25" -/
theorem v2_003G0015_art_21__para_2_rinvio : (esitoAl ⟨20110914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0015#art_27__para_1: rinvio_abrogato, "articolo 13, comma 1, del decreto legislativo 2 maggio 1994, n. 319" -/
theorem v2_003G0015_art_27__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0015#art_2__para_1: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_003G0015_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0015#art_5__para_1: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_003G0015_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0015#art_9__para_1: rinvio_abrogato, "articolo 36, comma 5, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0015_art_9__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0017#art_40__para_2: rinvio_abrogato, "art. 82, d.lgs. n. 231/2001" -/
theorem v2_003G0017_art_40__para_2_rinvio : (esitoAl ⟨0, [⟨8200, 20021114, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0018#art_18__para_1: rinvio_abrogato, "art. 2, terzo comma, r.d. n. 778/1931" -/
theorem v2_003G0018_art_18__para_1_rinvio : (esitoAl ⟨20021114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_1__para_1: rinvio_abrogato, "ai sensi dell'articolo 22 della legge 31 dicembre 1996, n. 675" -/
theorem v2_003G0027_art_1__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_3__para_1: rinvio_abrogato, "legge n. 675 del 1996 e del decreto legislativo n. 135 del 1999" -/
theorem v2_003G0027_art_3__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_5__para_1: rinvio_abrogato, "alle norme di cui alla legge n. 675 del 1996" -/
theorem v2_003G0027_art_5__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_5__para_2: rinvio_abrogato, "articolo 5 della legge n. 675 del 1996" -/
theorem v2_003G0027_art_5__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_5__para_4: rinvio_abrogato, "articolo 23, comma 4, della legge n. 675 del 1996" -/
theorem v2_003G0027_art_5__para_4_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_6__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_003G0027_art_6__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_6__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica n. 513 del 1997" -/
theorem v2_003G0027_art_6__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_6__para_6: rinvio_abrogato, "articolo 3, commi 4 e 5, del decreto legislativo n. 135 del 1999" -/
theorem v2_003G0027_art_6__para_6_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0030#art_1__para_2: rinvio_abrogato, "della legge 31 dicembre 1996, n. 675, e successive modificazioni" -/
theorem v2_003G0030_art_1__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0032#art_1__para_5: rinvio_abrogato, "articolo 2, commi 3, 4 e 5, del decreto legislativo 20 agosto 2002, n. 190" -/
theorem v2_003G0032_art_1__para_5_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0053#art_16__para_1: rinvio_abrogato, "articolo 51, comma 3, del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0053_art_16__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0053#art_16__para_2: rinvio_abrogato, "articolo 51, comma 5, del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0053_art_16__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0065#art_7__para_10: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0065_art_7__para_10_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0065#art_7__para_7: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0065_art_7__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0069#art_11__para_1: rinvio_abrogato, "articolo 30, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0069_art_11__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0069#art_12__para_1: rinvio_abrogato, "articolo 30, commi 3 e 4, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0069_art_12__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0069#art_3__para_1: rinvio_abrogato, "articolo 2, comma 2, lettera a), della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0069_art_3__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0071#art_10__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0071_art_10__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0086#art_11__para_9: rinvio_abrogato, "art. 2, comma 3, della legge 5 agosto 1978, n.468" -/
theorem v2_003G0086_art_11__para_9_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0086#art_57__para_1: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0086_art_57__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0086#art_5__para_10: rinvio_abrogato, "articolo 1 bis della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0086_art_5__para_10_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0086#art_62__para_1: rinvio_abrogato, "decreto del Presidente della repubblica 20 agosto 2001, n. 384" -/
theorem v2_003G0086_art_62__para_1_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0086#art_74__para_2: rinvio_abrogato, "articolo 13 del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_003G0086_art_74__para_2_rinvio : (esitoAl ⟨0, [⟨1300, 20050307, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0090#art_12__para_1: rinvio_abrogato, "articolo 3 del decreto legislativo 22 maggio 1999, n. 185" -/
theorem v2_003G0090_art_12__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0090#art_1__para_2: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_003G0090_art_1__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0090#art_20__para_2: rinvio_abrogato, "articolo 5 della legge 30 luglio 1998, n. 281" -/
theorem v2_003G0090_art_20__para_2_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0090#art_2__para_1: rinvio_abrogato, "articolo 2 del decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_003G0090_art_2__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0090#art_6__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 19 settembre 1997, n. 318" -/
theorem v2_003G0090_art_6__para_2_rinvio : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0090#art_9__para_1: rinvio_abrogato, "decreto legislativo 22 maggio 1999, n. 185" -/
theorem v2_003G0090_art_9__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0092#art_1__para_2: rinvio_abrogato, "dall'articolo 1 del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_003G0092_art_1__para_2_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0092#art_2__para_1: rinvio_abrogato, "articolo 2, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0092_art_2__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0095#art_12__para_1: rinvio_abrogato, "decreto legislativo 22 maggio 1999, n. 185" -/
theorem v2_003G0095_art_12__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0095#art_13__para_4: rinvio_abrogato, "articolo 25 del decreto legislativo 3 febbraio 1997, n. 52" -/
theorem v2_003G0095_art_13__para_4_rinvio : (esitoAl ⟨0, [⟨2500, 20080728, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0095#art_14__para_6: rinvio_abrogato, "articolo 17 del decreto legislativo 3 febbraio 1997, n. 52" -/
theorem v2_003G0095_art_14__para_6_rinvio : (esitoAl ⟨0, [⟨1700, 20080728, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0095#art_3__para_3: rinvio_abrogato, "articolo 7 del decreto legislativo 3 febbraio 1997, n. 52" -/
theorem v2_003G0095_art_3__para_3_rinvio : (esitoAl ⟨0, [⟨700, 20080728, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨800, 20080728, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 20080728, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0095#art_5__para_2: rinvio_abrogato, "decreti legislativi 27 gennaio 1992, n. 116" -/
theorem v2_003G0095_art_5__para_2_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0095#art_6__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 120" -/
theorem v2_003G0095_art_6__para_2_rinvio : (esitoAl ⟨20070302, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0111#art_1__para_1: rinvio_abrogato, "ai sensi dell'articolo 7, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0111_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050419, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050419, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050419, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0121#art_32__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0121_art_32__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0126#art_4__para_6: rinvio_abrogato, "ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0126_art_4__para_6_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0129#art_1__para_1: rinvio_abrogato, "dell'articolo 18 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0129_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0129#art_3__para_1: rinvio_abrogato, "comma 4 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0129_art_3__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0131#art_1__para_1: rinvio_abrogato, "articolo 18 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0131_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0131#art_1__para_2: rinvio_abrogato, "articolo 18, comma 1, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0131_art_1__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0131#art_6__para_5: rinvio_abrogato, "comma 4 della legge n. 109/1994" -/
theorem v2_003G0131_art_6__para_5_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0148#art_10__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 17 maggio 2001, n. 287" -/
theorem v2_003G0148_art_10__para_6_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0148#art_2__para_5: rinvio_abrogato, "articolo 3, comma 4, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0148_art_2__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0148#art_7__para_2: rinvio_abrogato, "articolo 3, comma 4, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0148_art_7__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0152#art_4__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_003G0152_art_4__para_1_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0152#art_4__para_2: rinvio_abrogato, "decreto legislativo 12 novembre 1996, n. 615" -/
theorem v2_003G0152_art_4__para_2_rinvio : (esitoAl ⟨20071106, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0153#art_4__para_5: rinvio_abrogato, "agli articoli 25 e 30 della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0153_art_4__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0154#art_9__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_003G0154_art_9__para_2_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0155#art_9__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_003G0155_art_9__para_2_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0156#art_9__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_003G0156_art_9__para_2_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0158#art_10__para_1: rinvio_abrogato, "articolo 3 del decreto legislativo 23 gennaio 2002, n. 10" -/
theorem v2_003G0158_art_10__para_1_rinvio : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0158#art_11__para_1: rinvio_abrogato, "articolo 10, comma 1, del decreto legislativo 23 gennaio 2002, n. 10" -/
theorem v2_003G0158_art_11__para_1_rinvio : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0158#art_13__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 23 gennaio 2002, n. 10" -/
theorem v2_003G0158_art_13__para_1_rinvio : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0158#art_14__para_1: rinvio_abrogato, "articolo 3, comma 2, del decreto legislativo 23 gennaio 2002, n. 10" -/
theorem v2_003G0158_art_14__para_1_rinvio : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0158#art_15__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_003G0158_art_15__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0158#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera d), del decreto legislativo 23 gennaio 2002, n. 10" -/
theorem v2_003G0158_art_1__para_1_rinvio : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0159#art_9__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_003G0159_art_9__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0171#art_12__para_1: rinvio_abrogato, "regio decreto 11 luglio 1941, n. 1161" -/
theorem v2_003G0171_art_12__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0198#art_3__para_2: rinvio_abrogato, "decreto legislativo 3 agosto 1998, n. 314" -/
theorem v2_003G0198_art_3__para_2_rinvio : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0199#art_3__para_1: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_003G0199_art_3__para_1_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0199#art_3__para_3: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_003G0199_art_3__para_3_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0203#art_4__para_1: rinvio_abrogato, "zuccheri disciplinati dalla legge 31 marzo 1980, n. 139" -/
theorem v2_003G0203_art_4__para_1_rinvio : (esitoAl ⟨20040220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0203#art_5__para_1: rinvio_abrogato, "e' disciplinata dal decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_003G0203_art_5__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0212#art_6__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0212_art_6__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0216#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_003G0216_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_10__para_3: rinvio_abrogato, "articolo 9, commi 1 e 2, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_003G0221_art_10__para_3_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_14__para_1: rinvio_abrogato, "decreto legislativo 24 febbraio 1997, n. 89" -/
theorem v2_003G0221_art_14__para_1_rinvio : (esitoAl ⟨20030409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_3__para_1: rinvio_abrogato, "regio decreto 11 luglio 1941, n. 1161, e alla legge 24 ottobre 1977, n. 801" -/
theorem v2_003G0221_art_3__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0227#art_13__para_8: rinvio_abrogato, "articoli 55 e 55-bis del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0227_art_13__para_8_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0228#art_4__para_2: rinvio_abrogato, "articolo 26 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0228_art_4__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0229#art_9__para_7: rinvio_abrogato, "decreto legislativo 3 marzo 1993, n. 92" -/
theorem v2_003G0229_art_9__para_7_rinvio : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0232#art_12__para_2: rinvio_abrogato, "regio decreto del 17 gennaio 1926, n. 177" -/
theorem v2_003G0232_art_12__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0245#art_1__para_6: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n.468" -/
theorem v2_003G0245_art_1__para_6_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0250#art_10__para_7: rinvio_abrogato, "decreto legislativo 19 novembre 1998, n. 432" -/
theorem v2_003G0250_art_10__para_7_rinvio : (esitoAl ⟨20081119, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0250#art_13__para_4: rinvio_abrogato, "decreto legislativo 4 agosto 1999, n. 336" -/
theorem v2_003G0250_art_13__para_4_rinvio : (esitoAl ⟨20060316, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_2__para_2: rinvio_abrogato, "articolo 32 del regio decreto 20 settembre 1934, n. 2011" -/
theorem v2_003G0254_art_2__para_2_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_7__para_1: rinvio_abrogato, "legge 23 ottobre 1960, n. 1369" -/
theorem v2_003G0254_art_7__para_1_rinvio : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_9__para_1: rinvio_abrogato, "decreto legislativo 19 settembre 1994, n. 626 e successive modificazioni" -/
theorem v2_003G0254_art_9__para_1_rinvio : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_10__para_1: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22, con le modalita'" -/
theorem v2_003G0282_art_10__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_10__para_2: rinvio_abrogato, "allegato I del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_10__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_12__para_4: rinvio_abrogato, "articoli 27 e 28 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_12__para_4_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_13__para_1: rinvio_abrogato, "autorizzazioni ai sensi del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_13__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_14__para_3: rinvio_abrogato, "autorizzati ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_14__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_17__para_1: rinvio_abrogato, "articoli 10 e 51 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_17__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_1__para_4: rinvio_abrogato, "principi stabiliti dal decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_1__para_4_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_2__para_1: rinvio_abrogato, "rifiuti pericolosi di cui al decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_4__para_1: rinvio_abrogato, "attuative del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_4__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_4__para_2: rinvio_abrogato, "articolo 58, comma 7-ter, del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_4__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_5__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_003G0282_art_5__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_5__para_2: rinvio_abrogato, "articolo 4 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_5__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_6__para_1: rinvio_abrogato, "decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_003G0282_art_6__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_7__para_1: rinvio_abrogato, "articoli 27 e 28 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_7__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_7__para_2: rinvio_abrogato, "articoli 27 e 28 del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_7__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_7__para_8: rinvio_abrogato, "articolo 12 del decreto legislativo n. 22 del 1997" -/
theorem v2_003G0282_art_7__para_8_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_8__para_3: rinvio_abrogato, "articolo 12, comma 1 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_8__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_9__para_7: rinvio_abrogato, "articolo 5, comma 5, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0282_art_9__para_7_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0286#art_1__para_2: rinvio_abrogato, "articolo 2 del decreto del Presidente della Repubblica 24 aprile 2001, n. 320" -/
theorem v2_003G0286_art_1__para_2_rinvio : (esitoAl ⟨20081203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0286#art_1__para_3: rinvio_abrogato, "comma 1 dell'articolo 7 del decreto del Presidente della Repubblica 24 aprile 2001, n. 320" -/
theorem v2_003G0286_art_1__para_3_rinvio : (esitoAl ⟨20081203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0286#art_1__para_4: rinvio_abrogato, "articolo 8 del decreto del Presidente della Repubblica 24 aprile 2001, n. 320" -/
theorem v2_003G0286_art_1__para_4_rinvio : (esitoAl ⟨20081203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0286#art_1__para_5: rinvio_abrogato, "articolo 9 del decreto del Presidente della Repubblica 24 aprile 2001, n. 320" -/
theorem v2_003G0286_art_1__para_5_rinvio : (esitoAl ⟨20081203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0286#art_1__para_6: rinvio_abrogato, "articolo 10 del decreto del Presidente della Repubblica 24 aprile 2001, n. 320" -/
theorem v2_003G0286_art_1__para_6_rinvio : (esitoAl ⟨20081203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0287#art_2__para_2: rinvio_abrogato, "le disposizioni della legge n. 575 del 1965" -/
theorem v2_003G0287_art_2__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0287#art_6__para_3: rinvio_abrogato, "articolo 2-undecies, comma 2, lettera a) della legge n. 575 del 1965" -/
theorem v2_003G0287_art_6__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0288#art_9__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_003G0288_art_9__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0294#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_003G0294_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0294#art_2__para_1: rinvio_abrogato, "decreto legislativo 2 maggio 1994, n. 319" -/
theorem v2_003G0294_art_2__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0297#art_16__para_2: rinvio_abrogato, "articolo 31, comma 2, della legge 31 dicembre 1996, n. 675" -/
theorem v2_003G0297_art_16__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0297#art_31__para_1: rinvio_abrogato, "decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_003G0297_art_31__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0297#art_86__para_14: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0297_art_86__para_14_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0297#art_9__para_3: rinvio_abrogato, "articolo 13 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_003G0297_art_9__para_3_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0310#art_5__para_4: rinvio_abrogato, "articolo 6 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_003G0310_art_5__para_4_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0311#art_1__para_1: rinvio_abrogato, "per decreto legislativo, il decreto legislativo 25 gennaio 1992, n. 74" -/
theorem v2_003G0311_art_1__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0312#art_1__para_3: rinvio_abrogato, "dell'articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0312_art_1__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0314#art_11__para_3: rinvio_abrogato, "articolo 16, comma 1, del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_003G0314_art_11__para_3_rinvio : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0324#art_6__para_1: rinvio_abrogato, "legge 5 agosto 1978, n. 468" -/
theorem v2_003G0324_art_6__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0333#art_18__para_1: rinvio_abrogato, "lettera b) del comma 1 dell'articolo 1 del decreto legislativo 2 febbraio 2001, n. 28" -/
theorem v2_003G0333_art_18__para_1_rinvio : (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0333#art_18__para_2: rinvio_abrogato, "comma 2 dell'articolo 5 del decreto legislativo 2 febbraio 2001, n. 28" -/
theorem v2_003G0333_art_18__para_2_rinvio : (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0333#art_18__para_3: rinvio_abrogato, "comma 2 dell'articolo 12 del decreto legislativo 2 febbraio 2001, n. 28" -/
theorem v2_003G0333_art_18__para_3_rinvio : (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0333#art_21__para_1: rinvio_abrogato, "articolo 10, comma 3, del decreto legislativo 1° dicembre 1997, n. 468" -/
theorem v2_003G0333_art_21__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0333#art_25__para_3: rinvio_abrogato, "articolo 5, comma 1, del decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_003G0333_art_25__para_3_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0335#art_1__para_1: rinvio_abrogato, "articolo 20, comma 8, lettera b), della legge 15 marzo 1997, n. 59" -/
theorem v2_003G0335_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨7600, 20200109, []⟩]⟩ ⟨0, 7600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20091201, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 003G0335#art_6__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 6 marzo 2001, n. 190" -/
theorem v2_003G0335_art_6__para_4_rinvio : (esitoAl ⟨20130328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0335#art_8__para_3: rinvio_abrogato, "articolo 4 del decreto legislativo 30 giugno 1999, n. 233" -/
theorem v2_003G0335_art_8__para_3_rinvio : (esitoAl ⟨0, [⟨400, 20251202, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20130328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0356#art_3__para_2: rinvio_abrogato, "ai sensi degli articoli 2 e 3 del decreto legislativo 30 gennaio 1999, n. 36" -/
theorem v2_003G0356_art_3__para_2_rinvio : (esitoAl ⟨20030903, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030903, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0363#art_2__para_1: rinvio_abrogato, "all'articolo 5 della legge 3 giugno 1981, n. 308" -/
theorem v2_003G0363_art_2__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0363#art_4__para_3: rinvio_abrogato, "dell'articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0363_art_4__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0366#art_6__para_1: rinvio_abrogato, "articolo 6 del decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_003G0366_art_6__para_1_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0371#art_1__para_2: rinvio_abrogato, "programmazione triennale di cui all'articolo 14 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0371_art_1__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0375#art_1__para_3: rinvio_abrogato, "articolo 7 del decreto del Presidente della Repubblica 6 novembre 2000, n. 347" -/
theorem v2_003G0375_art_1__para_3_rinvio : (esitoAl ⟨20030811, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0383#art_3__para_16: rinvio_abrogato, "articolo 12 del decreto legislativo 28 marzo 2000, n. 76" -/
theorem v2_003G0383_art_3__para_16_rinvio : (esitoAl ⟨20110623, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0383#art_3__para_162: rinvio_abrogato, "decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_003G0383_art_3__para_162_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0383#art_3__para_29: rinvio_abrogato, "articolo 18 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0383_art_3__para_29_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0393#art_7__para_5: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0393_art_7__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0393#art_7__para_6: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0393_art_7__para_6_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0014#art_3__para_4: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0014_art_3__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0039#art_4__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0039_art_4__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0041#art_11__para_8: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_004G0041_art_11__para_8_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0066#art_142__para_1: rinvio_abrogato, "articolo 2, commi 2 e 6, del decreto legislativo 18 maggio 2001, n. 227" -/
theorem v2_004G0066_art_142__para_1_rinvio : (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0066#art_183__para_5: rinvio_abrogato, "articolo 13 della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0066_art_183__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0066#art_52__para_1-ter: rinvio_abrogato, "articolo 70, comma 5, del decreto legislativo 26 marzo 2010, n. 59" -/
theorem v2_004G0066_art_52__para_1_ter_rinvio : (esitoAl ⟨0, [⟨7000, 20181230, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0069#art_1__para_1: rinvio_abrogato, "articolo 4, comma 2, del decreto del Presidente della Repubblica 11 maggio 1999, n. 267" -/
theorem v2_004G0069_art_1__para_1_rinvio : (esitoAl ⟨20071219, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0070#art_11__para_4: rinvio_abrogato, "ai sensi dell'articolo 4, comma 1, lettera f), del codice in materia di protezione dei dat" -/
theorem v2_004G0070_art_11__para_4_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0070#art_34__para_1: rinvio_abrogato, "ai sensi dell'articolo 59 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 2" -/
theorem v2_004G0070_art_34__para_1_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0077#art_46__para_2: rinvio_abrogato, "articolo 1 del regio decreto 30 dicembre 1923, n. 3278" -/
theorem v2_004G0077_art_46__para_2_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0082#art_2__para_1: rinvio_abrogato, "si applica il decreto legislativo 27 gennaio 1992, n. 109, e successive modificazioni" -/
theorem v2_004G0082_art_2__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0097#art_2__para_5: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0097_art_2__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0103#art_1__para_5: rinvio_abrogato, "fatto salvo quanto previsto agli articoli 14, 15, 16 e 17 del decreto legislativo 9 aprile" -/
theorem v2_004G0103_art_1__para_5_rinvio : (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1500, 20240325, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1700, 20240325, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0113#art_3__para_1: rinvio_abrogato, "articolo 3 del decreto del Presidente della Repubblica 14 maggio 2001, n. 258" -/
theorem v2_004G0113_art_3__para_1_rinvio : (esitoAl ⟨20081128, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0113#art_4__para_1: rinvio_abrogato, "articolo 5 del decreto del Presidente della Repubblica 14 maggio 2001, n. 258" -/
theorem v2_004G0113_art_4__para_1_rinvio : (esitoAl ⟨20081128, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0124#art_1__para_1: rinvio_abrogato, "di cui all'articolo 10 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_004G0124_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0124#art_2__para_3: rinvio_abrogato, "articolo 28 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0124_art_2__para_3_rinvio : (esitoAl ⟨0, [⟨2800, 20180810, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0124#art_5__para_1: rinvio_abrogato, "lettera i) del comma 1 dell'articolo 4 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0124_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0124#art_5__para_3: rinvio_abrogato, "articolo 11 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0124_art_5__para_3_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0124#art_6__para_1: rinvio_abrogato, "articolo 11 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0124_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0124#art_7__para_1: rinvio_abrogato, "articolo 11, comma 1, lettera e) del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0124_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨600, 20050307, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0127#art_7__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0127_art_7__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_13__para_2: rinvio_abrogato, "decreto legislativo 23 febbraio 2002, n. 10" -/
theorem v2_004G0131_art_13__para_2_rinvio : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_10-bis: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_004G0131_art_14__para_10_bis_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_13-quinquies: rinvio_abrogato, "decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_004G0131_art_14__para_13_quinquies_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_9: rinvio_abrogato, "articolo 3, comma 4, del decreto del Presidente della Repubblica 28 marzo 2000, n. 450" -/
theorem v2_004G0131_art_14__para_9_rinvio : (esitoAl ⟨20050323, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_6__para_6: rinvio_abrogato, "articolo 26, del decreto legislativo 18 maggio 2001, n. 228" -/
theorem v2_004G0131_art_6__para_6_rinvio : (esitoAl ⟨0, [⟨1200, 20150505, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0135#art_17__para_5-bis: rinvio_abrogato, "articolo 7, secondo comma, numero 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0135_art_17__para_5_bis_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0137#art_4__para_1: rinvio_abrogato, "articolo 20 del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_004G0137_art_4__para_1_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0142#art_11__para_1: rinvio_abrogato, "8 luglio 1998, n. 277, e 16 marzo 1999, n. 146" -/
theorem v2_004G0142_art_11__para_1_rinvio : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0146#art_7__para_2: rinvio_abrogato, "articolo 10, comma 1, del decreto legislativo 23 febbraio 2002, n. 10" -/
theorem v2_004G0146_art_7__para_2_rinvio : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0153#art_14__para_2: rinvio_abrogato, "articoli 15" -/
theorem v2_004G0153_art_14__para_2_rinvio : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0224#art_10__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0224_art_10__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0234#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_004G0234_art_5__para_1_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0240#art_16__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0240_art_16__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0251#art_3__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_004G0251_art_3__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0256#art_1__para_1: rinvio_abrogato, "articolo 112 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0256_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨11200, 20180810, []⟩]⟩ ⟨0, 11200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0259#art_1__para_16: rinvio_abrogato, "articoli 33" -/
theorem v2_004G0259_art_1__para_16_rinvio : (esitoAl ⟨0, [⟨3300, 20100702, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3400, 20100702, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3500, 20100702, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0259#art_1__para_90: rinvio_abrogato, "comma 4 dell'articolo 2 del decreto legislativo 31 gennaio 2001, n. 22" -/
theorem v2_004G0259_art_1__para_90_rinvio : (esitoAl ⟨20121231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0259#art_1__para_91: rinvio_abrogato, "comma 1 dell'articolo 3 del decreto legislativo 31 gennaio 2001, n. 22" -/
theorem v2_004G0259_art_1__para_91_rinvio : (esitoAl ⟨20121231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0267#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera g), della legge 3 maggio 2004, n. 112" -/
theorem v2_004G0267_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨200, 20050731, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0269#art_5__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0269_art_5__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0271#art_4__para_3: rinvio_abrogato, "articolo 30, commi 4 e 5, del decreto legislativo 28 febbraio 2001, n. 83" -/
theorem v2_004G0271_art_4__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0271#art_4__para_4: rinvio_abrogato, "articolo 35, commi 2 e 3, del decreto legislativo 12 maggio 1995, n. 198" -/
theorem v2_004G0271_art_4__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0271#art_6__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0271_art_6__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0272#art_1__para_2: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_004G0272_art_1__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0272#art_1__para_33: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0272_art_1__para_33_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0272#art_1__para_35: rinvio_abrogato, "comma 1 dell'articolo 3 del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_004G0272_art_1__para_35_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0272#art_1__para_43: rinvio_abrogato, "articolo 11, comma 3, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0272_art_1__para_43_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0275#art_2__para_5: rinvio_abrogato, "articolo 11 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0275_art_2__para_5_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0275#art_2__para_6: rinvio_abrogato, "del decreto del Presidente della Repubblica 28 luglio 1999, n. 318" -/
theorem v2_004G0275_art_2__para_6_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0281#art_15__para_1: rinvio_abrogato, "ai sensi dell'articolo 10 del decreto del Presidente della Repubblica 28 dicembre 2000, n." -/
theorem v2_004G0281_art_15__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 20050307, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0292#art_2__para_8: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0292_art_2__para_8_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0300#art_2__para_1: rinvio_abrogato, "ai sensi dell'articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 2" -/
theorem v2_004G0300_art_2__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0317#art_12__para_2: rinvio_abrogato, "articolo 36, terzo comma, della legge 10 aprile 1954, n. 113" -/
theorem v2_004G0317_art_12__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0317#art_13__para_2: rinvio_abrogato, "articolo 36, terzo comma, della legge 10 aprile 1954, n. 113" -/
theorem v2_004G0317_art_13__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0317#art_14__para_3: rinvio_abrogato, "articolo 28 della legge 31 luglio 1954, n. 599" -/
theorem v2_004G0317_art_14__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0317#art_15__para_3: rinvio_abrogato, "articolo 28 della legge 31 luglio 1954, n. 599" -/
theorem v2_004G0317_art_15__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0321#art_1__para_6: rinvio_abrogato, "ai sensi dell'articolo 2 del decreto del Presidente della Repubblica 31 gennaio 1996, n. 1" -/
theorem v2_004G0321_art_1__para_6_rinvio : (esitoAl ⟨0, [⟨200, 20110623, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0323#art_1__para_8: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_004G0323_art_1__para_8_rinvio : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 004G0323#art_1__para_9: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_004G0323_art_1__para_9_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨100, 0, [(200, 20160418)]⟩]⟩ ⟨0, 100, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 004G0340#art_6__para_1: rinvio_abrogato, "articolo 5 della legge 30 luglio 1998, n. 281" -/
theorem v2_004G0340_art_6__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0342#art_1__para_143: rinvio_abrogato, "articolo 49, comma 1, della legge 23 dicembre 1999, n. 488" -/
theorem v2_004G0342_art_1__para_143_rinvio : (esitoAl ⟨0, [⟨4900, 0, [(100, 20010326)]⟩]⟩ ⟨0, 4900, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 004G0342#art_1__para_167: rinvio_abrogato, "articolo 1 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_004G0342_art_1__para_167_rinvio : (esitoAl ⟨0, [⟨100, 20160826, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨100, 20160826, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0342#art_1__para_238: rinvio_abrogato, "articolo 2, commi 3" -/
theorem v2_004G0342_art_1__para_238_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0342#art_1__para_279: rinvio_abrogato, "legge 14 febbraio 1994, n. 124" -/
theorem v2_004G0342_art_1__para_279_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0342#art_1__para_359: rinvio_abrogato, "articolo 13 della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0342_art_1__para_359_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0342#art_1__para_42: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_004G0342_art_1__para_42_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0348#art_13__para_3: rinvio_abrogato, "legge 17 febbraio 1982, n. 41" -/
theorem v2_004G0348_art_13__para_3_rinvio : (esitoAl ⟨20040526, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0348#art_2__para_7: rinvio_abrogato, "articoli 7, 8, 9 e 9-bis" -/
theorem v2_004G0348_art_2__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0010#art_2__para_1: rinvio_abrogato, "articolo 24, comma 1, lettera b), della legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0010_art_2__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0010#art_2__para_2: rinvio_abrogato, "articolo 7, comma 2, lettera d), del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0010_art_2__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0010#art_4__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0010_art_4__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0017#art_12__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 27 aprile 1955, n. 547" -/
theorem v2_005G0017_art_12__para_6_rinvio : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0017#art_6__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica del 20 ottobre 1998, n. 403" -/
theorem v2_005G0017_art_6__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0021#art_6__para_1: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0021_art_6__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0022#art_2__para_5: rinvio_abrogato, "articolo 7 del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0022_art_2__para_5_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0026#art_1__para_1: rinvio_abrogato, "decreto legislativo 20 febbraio 2004, n. 55" -/
theorem v2_005G0026_art_1__para_1_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0027#art_1__para_1: rinvio_abrogato, "decreto legislativo 20 agosto 2002, n. 190" -/
theorem v2_005G0027_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0028#art_12__para_1: rinvio_abrogato, "articoli 37-bis e seguenti della legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0028_art_12__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0050#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0050_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0054#art_5__para_2: rinvio_abrogato, "articolo 9 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_005G0054_art_5__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0056#art_2__para_1: rinvio_abrogato, "articolo 3 del decreto legislativo 8 luglio 2003, n. 188" -/
theorem v2_005G0056_art_2__para_1_rinvio : (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0057#art_5__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_005G0057_art_5__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0057#art_5__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 6 marzo 1998, n. 99" -/
theorem v2_005G0057_art_5__para_3_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0075#art_1__para_1: rinvio_abrogato, "articolo 1, comma 1, lettera b), del decreto legislativo 3 agosto 1998, n. 314" -/
theorem v2_005G0075_art_1__para_1_rinvio : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0082#art_11__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0082_art_11__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0082#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0082_art_1__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0082#art_29-bis__para_3: rinvio_abrogato, "articolo 16, comma 2, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_005G0082_art_29_bis__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0082#art_29-bis__para_4: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_005G0082_art_29_bis__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0082#art_7__para_1: rinvio_abrogato, "articolo 6, comma 2, del decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0082_art_7__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0082#art_9__para_2: rinvio_abrogato, "articolo 25, comma 1, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_005G0082_art_9__para_2_rinvio : (esitoAl ⟨0, [⟨2500, 20180810, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2500, 20180810, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0086#art_10__para_4: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_005G0086_art_10__para_4_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0091#art_14__para_5: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_005G0091_art_14__para_5_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0091#art_17__para_1: rinvio_abrogato, "articolo 8, comma 2, del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_005G0091_art_17__para_1_rinvio : (esitoAl ⟨0, [⟨800, 20050307, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0091#art_1__para_2: rinvio_abrogato, "articolo 4, comma 1, del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_005G0091_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨400, 20091201, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨17600, 20180810, []⟩]⟩ ⟨0, 17600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0091#art_6__para_7: rinvio_abrogato, "articolo 14, comma 2, del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_005G0091_art_6__para_7_rinvio : (esitoAl ⟨0, [⟨1400, 20050307, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0095#art_2__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 116" -/
theorem v2_005G0095_art_2__para_2_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0097#art_9__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo n. 39 del 1993" -/
theorem v2_005G0097_art_9__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0100#art_1__para_3: rinvio_abrogato, "articolo 48 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_005G0100_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0100#art_2__para_5: rinvio_abrogato, "articolo 48 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_005G0100_art_2__para_5_rinvio : (esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0100#art_5__para_2: rinvio_abrogato, "con il contratto di apprendistato di cui all'articolo 48 del decreto legislativo 10 settem" -/
theorem v2_005G0100_art_5__para_2_rinvio : (esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0101#art_1__para_1: rinvio_abrogato, "articolo 48 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_005G0101_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0104#art_13-bis__para_1: rinvio_abrogato, "articolo 12, comma 6, del decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_005G0104_art_13_bis__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0104#art_32__para_5: rinvio_abrogato, "articolo 13 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_005G0104_art_32__para_5_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0104#art_44__para_1-bis: rinvio_abrogato, "articolo 29 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_005G0104_art_44__para_1_bis_rinvio : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0104#art_46__para_1: rinvio_abrogato, "di cui all'articolo 4, comma 1, lettere d) ed e), del decreto legislativo 30 giugno 2003, " -/
theorem v2_005G0104_art_46__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0104#art_64__para_2-quinquies: rinvio_abrogato, "ai sensi dell'articolo 17 del decreto legislativo 9 aprile 2003, n. 70" -/
theorem v2_005G0104_art_64__para_2_quinquies_rinvio : (esitoAl ⟨0, [⟨1700, 20240325, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0114#art_1__para_1: rinvio_abrogato, "decreto legislativo 3 agosto 1998, n. 314" -/
theorem v2_005G0114_art_1__para_1_rinvio : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0114#art_2__para_1: rinvio_abrogato, "decreto legislativo 30 agosto 1998, n. 314" -/
theorem v2_005G0114_art_2__para_1_rinvio : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0114#art_4__para_1: rinvio_abrogato, "decreto legislativo 24 giugno 2003, n. 182" -/
theorem v2_005G0114_art_4__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0114#art_9__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_005G0114_art_9__para_3_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0115#art_1__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0115_art_1__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0125#art_5__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0125_art_5__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0133#art_3__para_1: rinvio_abrogato, "articolo 12 del decreto del Presidente della Repubblica 9 maggio 2001, n. 324" -/
theorem v2_005G0133_art_3__para_1_rinvio : (esitoAl ⟨20110707, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0143#art_7__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0143_art_7__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0155#art_28__para_6: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_005G0155_art_28__para_6_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0155#art_38__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_005G0155_art_38__para_1_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0155#art_38__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_005G0155_art_38__para_2_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0176#art_14__para_6: rinvio_abrogato, "ai sensi dell'articolo 2 della legge 31 maggio 1965, n. 575" -/
theorem v2_005G0176_art_14__para_6_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0180#art_5__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0180_art_5__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0186#art_2__para_5: rinvio_abrogato, "legge 11 ottobre 1986, n. 713" -/
theorem v2_005G0186_art_2__para_5_rinvio : (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0186#art_3__para_1: rinvio_abrogato, "legge 19 gennaio 1955, n. 25" -/
theorem v2_005G0186_art_3__para_1_rinvio : (esitoAl ⟨20110914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0187#art_7__para_6: rinvio_abrogato, "legge 30 luglio 1998, n. 281" -/
theorem v2_005G0187_art_7__para_6_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0207#art_4__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0207_art_4__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0212#art_13__para_1: rinvio_abrogato, "si applicano le disposizioni contenute nel decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_005G0212_art_13__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0212#art_2__para_1: rinvio_abrogato, "ai sensi dell'articolo 3, commi da 2 a 7, del decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_005G0212_art_2__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0216#art_2__para_1: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_005G0216_art_2__para_1_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0219#art_16__para_4: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_005G0219_art_16__para_4_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0225#art_1__para_23: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0225_art_1__para_23_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0232#art_141-octies__para_1: rinvio_abrogato, "articolo 2 del decreto legislativo 8 ottobre 2007, n. 179" -/
theorem v2_005G0232_art_141_octies__para_1_rinvio : (esitoAl ⟨20170803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0232#art_16__para_1: rinvio_abrogato, "articolo 9 del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_005G0232_art_16__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0232#art_23__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_005G0232_art_23__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0232#art_26__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_005G0232_art_26__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0232#art_51__para_5: rinvio_abrogato, "articolo 10 del decreto del Presidente della Repubblica 7 settembre 2010, n. 178" -/
theorem v2_005G0232_art_51__para_5_rinvio : (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0238#art_26__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0238_art_26__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0240#art_2__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0240_art_2__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0244#art_77__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_005G0244_art_77__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0246#art_15__para_7: rinvio_abrogato, "articolo 48 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_005G0246_art_15__para_7_rinvio : (esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0246#art_16__para_2: rinvio_abrogato, "articolo 48 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_005G0246_art_16__para_2_rinvio : (esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0248#art_5__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0248_art_5__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0252#art_1__para_3: rinvio_abrogato, "articolo 5, comma 1, della legge 11 marzo 1926, n. 416" -/
theorem v2_005G0252_art_1__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0271#art_11__para_1: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_005G0271_art_11__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0271#art_14__para_14: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_005G0271_art_14__para_14_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0271#art_14__para_15: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_005G0271_art_14__para_15_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0271#art_17__para_1: rinvio_abrogato, "articolo 20, comma 5, della legge 15 marzo 1997, n. 59" -/
theorem v2_005G0271_art_17__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0271#art_18__para_1: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_005G0271_art_18__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0271#art_3__para_1: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_005G0271_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0274#art_9__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo n. 358 del 1992" -/
theorem v2_005G0274_art_9__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_57__para_1: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0279_art_57__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_57__para_2: rinvio_abrogato, "articolo 19, comma 3, della legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0279_art_57__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_58__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0279_art_58__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_59__para_1: rinvio_abrogato, "articolo 7 della legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0279_art_59__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0288#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0288_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0289#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0289_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0290#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0290_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0291#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_005G0291_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0292#art_1__para_1: rinvio_abrogato, "articoli 31" -/
theorem v2_005G0292_art_1__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0292#art_1__para_3: rinvio_abrogato, "decreto legislativo del 24 giugno 2003, n. 182" -/
theorem v2_005G0292_art_1__para_3_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0292#art_2__para_2: rinvio_abrogato, "decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_005G0292_art_2__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0292#art_3__para_2: rinvio_abrogato, "articolo 33, comma 1, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_005G0292_art_3__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0292#art_4__para_1: rinvio_abrogato, "articolo 33 del decreto legislativo n. 22 del 1997" -/
theorem v2_005G0292_art_4__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0292#art_8__para_1: rinvio_abrogato, "articolo 12, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_005G0292_art_8__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0292#art_9__para_1: rinvio_abrogato, "articolo 6, comma 1, del decreto legislativo 24 giugno 2003, n. 182" -/
theorem v2_005G0292_art_9__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0294#art_3__para_4: rinvio_abrogato, "legge 17 febbraio 1992, n. 166" -/
theorem v2_005G0294_art_3__para_4_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0295#art_18__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_005G0295_art_18__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0295#art_26__para_4: rinvio_abrogato, "articolo 18-bis, comma 5-bis, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_005G0295_art_26__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0295#art_27__para_1: rinvio_abrogato, "articolo 3 della legge 30 luglio 1998, n. 281" -/
theorem v2_005G0295_art_27__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0295#art_31__para_1: rinvio_abrogato, "o del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_005G0295_art_31__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0295#art_40__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_005G0295_art_40__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0301#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0301_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0309#art_10__para_1: rinvio_abrogato, "articolo 2, comma 5, del decreto del Presidente della Repubblica 3 dicembre 2008, n. 211" -/
theorem v2_005G0309_art_10__para_1_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0309#art_9__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 7 novembre 1994, n. 681" -/
theorem v2_005G0309_art_9__para_2_rinvio : (esitoAl ⟨20100709, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0310#art_2__para_1: rinvio_abrogato, "articolo 23, comma 2, del decreto legislativo 17 marzo 1995, n. 158" -/
theorem v2_005G0310_art_2__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0007#art_18__para_2: rinvio_abrogato, "articolo 4 del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_006G0007_art_18__para_2_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0007#art_18__para_3: rinvio_abrogato, "articolo 12 del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_006G0007_art_18__para_3_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0007#art_6__para_1: rinvio_abrogato, "articolo 1 della legge 15 ottobre 1990, n. 295" -/
theorem v2_006G0007_art_6__para_1_rinvio : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0016#art_3__para_13: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0016_art_3__para_13_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0029#art_5__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera i-quater)" -/
theorem v2_006G0029_art_5__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0036#art_17__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0036_art_17__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0043#art_11__para_1: rinvio_abrogato, "articolo 12 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_006G0043_art_11__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0043#art_11__para_2: rinvio_abrogato, "decreto legislativo n. 22 del 1997" -/
theorem v2_006G0043_art_11__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0043#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0043_art_1__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0043#art_1__para_7: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_006G0043_art_1__para_7_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0092#art_1__para_10: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0092_art_1__para_10_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0097#art_4__para_5: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0097_art_4__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0113#art_2__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0113_art_2__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0117#art_10__para_1: rinvio_abrogato, "legge 9 febbraio 1963, n. 59" -/
theorem v2_006G0117_art_10__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0117#art_16__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0117_art_16__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0117#art_6__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_006G0117_art_6__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0122#art_1__para_5: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0122_art_1__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0138#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0138_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0152#art_4__para_2: rinvio_abrogato, "articolo 23 del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_006G0152_art_4__para_2_rinvio : (esitoAl ⟨0, [⟨2300, 20050307, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_1: rinvio_abrogato, "articolo 11 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_2: rinvio_abrogato, "articolo 13 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_2_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_3: rinvio_abrogato, "articolo 30 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_3_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3000, 20180810, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_12__para_4: rinvio_abrogato, "articoli da 31 a 36 del codice in materia di protezione dei dati personali" -/
theorem v2_006G0153_art_12__para_4_rinvio : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3600, 20180810, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0153#art_7__para_1: rinvio_abrogato, "articolo 23 del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_006G0153_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨2300, 20050307, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0154#art_5__para_1: rinvio_abrogato, "articolo 23 del decreto del Presidente della Repubblica 28 dicembre 2000, n. 445" -/
theorem v2_006G0154_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨2300, 20050307, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0158#art_29__para_2: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_006G0158_art_29__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0158#art_2__para_1: rinvio_abrogato, "articolo 6 del decreto del Presidente della Repubblica 7 settembre 2001, n. 398" -/
theorem v2_006G0158_art_2__para_1_rinvio : (esitoAl ⟨20190611, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0168#art_13__para_1: rinvio_abrogato, "articolo 2-bis, commi 1" -/
theorem v2_006G0168_art_13__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0168#art_14__para_3: rinvio_abrogato, "articolo 7, primo comma, della legge 31 maggio 1965, n. 575" -/
theorem v2_006G0168_art_14__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0169#art_14__para_12: rinvio_abrogato, "articolo 94 del decreto legislativo 6 settembre 2005, n. 206" -/
theorem v2_006G0169_art_14__para_12_rinvio : (esitoAl ⟨0, [⟨9400, 20110523, []⟩]⟩ ⟨0, 9400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0171#art_108__para_5: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_006G0171_art_108__para_5_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_112__para_1: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_006G0171_art_112__para_1_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_124__para_8: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_006G0171_art_124__para_8_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_161__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 17 giugno 2003, n. 261, articolo 3, comma 1, lette" -/
theorem v2_006G0171_art_161__para_5_rinvio : (esitoAl ⟨20090803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_182__para_4: rinvio_abrogato, "decreto legislativo 11 maggio 2005, n. 133" -/
theorem v2_006G0171_art_182__para_4_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_184-quater__para_5: rinvio_abrogato, "7-bis del decreto legislativo 21 novembre 2005, n. 286" -/
theorem v2_006G0171_art_184_quater__para_5_rinvio : (esitoAl ⟨0, [⟨702, 20141223, []⟩]⟩ ⟨0, 702, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0171#art_195__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera i-ter), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0171_art_195__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_206-sexies__para_1: rinvio_abrogato, "articolo 83, comma 1, lettera e), del codice dei contratti pubblici" -/
theorem v2_006G0171_art_206_sexies__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_206-sexies__para_2: rinvio_abrogato, "articolo 83, comma 1, lettera e), del codice dei contratti pubblici" -/
theorem v2_006G0171_art_206_sexies__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_214__para_3: rinvio_abrogato, "decreto legislativo 11 maggio 2005, n. 133" -/
theorem v2_006G0171_art_214__para_3_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_23__para_1: rinvio_abrogato, "articolo 22 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_006G0171_art_23__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_24-bis__para_2: rinvio_abrogato, "articolo 22 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_006G0171_art_24_bis__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_25__para_2-sexies: rinvio_abrogato, "articolo 25 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_006G0171_art_25__para_2_sexies_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_26-bis__para_1: rinvio_abrogato, "articolo 23 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_006G0171_art_26_bis__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_287__para_2: rinvio_abrogato, "articolo 11, comma 3, del decreto del Presidente della Repubblica 26 agosto 1993, n. 412" -/
theorem v2_006G0171_art_287__para_2_rinvio : (esitoAl ⟨0, [⟨1100, 0, [(300, 20130416)]⟩]⟩ ⟨0, 1100, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0171#art_29-sexies__para_1: rinvio_abrogato, "decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_006G0171_art_29_sexies__para_1_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_295__para_19: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_006G0171_art_295__para_19_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_35__para_2-nonies: rinvio_abrogato, "decreto legislativo 4 luglio 2006, n. 216" -/
theorem v2_006G0171_art_35__para_2_nonies_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_5__para_1: rinvio_abrogato, "articolo 23, commi 5" -/
theorem v2_006G0171_art_5__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_6__para_4: rinvio_abrogato, "articolo 17 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_006G0171_art_6__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_72__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0171_art_72__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_74__para_1: rinvio_abrogato, "legge 19 ottobre 1984, n. 748" -/
theorem v2_006G0171_art_74__para_1_rinvio : (esitoAl ⟨20060429, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_74__para_2: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_006G0171_art_74__para_2_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0171#art_78-bis__para_3: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_006G0171_art_78_bis__para_3_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0178#art_34-bis__para_1: rinvio_abrogato, "articolo 16, comma 1-bis, del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_006G0178_art_34_bis__para_1_rinvio : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0179#art_7__para_3: rinvio_abrogato, "ai sensi dell'articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_006G0179_art_7__para_3_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0182#art_4__para_2: rinvio_abrogato, "articolo 51, comma 4, della legge 7 dicembre 1997, n. 449" -/
theorem v2_006G0182_art_4__para_2_rinvio : (esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0182#art_5__para_1: rinvio_abrogato, "articolo 51, comma 4, della legge n. 449 del 1997" -/
theorem v2_006G0182_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0190#art_4__para_2: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423, o della legge 31 maggio 1965, n. 575" -/
theorem v2_006G0190_art_4__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0202#art_1__para_1: rinvio_abrogato, "articolo 33 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_006G0202_art_1__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0205#art_2__para_6: rinvio_abrogato, "articolo 4, lettera d) e lettera e) del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_006G0205_art_2__para_6_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_3__para_1: rinvio_abrogato, "articoli 3 e 11 del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_5__para_1: rinvio_abrogato, "articoli 7, 8, 9 e 10 del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨800, 20180810, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 20180810, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 20180810, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_7__para_1: rinvio_abrogato, "articolo 4, comma 1, lettera a) del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0209#art_7__para_3: rinvio_abrogato, "articoli 28, 29 e 30 della legge 10 febbraio 1992, n. 164" -/
theorem v2_006G0209_art_7__para_3_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0218#art_1__para_1: rinvio_abrogato, "articolo 11, comma 1, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_006G0218_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 20160826, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0218#art_2__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 24 luglio 1992, n. 358" -/
theorem v2_006G0218_art_2__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0223#art_10__para_4: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0223_art_10__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0232#art_2__para_1: rinvio_abrogato, "articolo 3, lettere a)" -/
theorem v2_006G0232_art_2__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_135__para_1: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 191" -/
theorem v2_006G0237_art_135__para_1_rinvio : (esitoAl ⟨20071220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_135__para_2: rinvio_abrogato, "decreto legislativo n. 191 del 2005" -/
theorem v2_006G0237_art_135__para_2_rinvio : (esitoAl ⟨20071220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_142-quater__para_1: rinvio_abrogato, "articoli 52-ter" -/
theorem v2_006G0237_art_142_quater__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_142-quinquies__para_4: rinvio_abrogato, "articoli 14, comma 3" -/
theorem v2_006G0237_art_142_quinquies__para_4_rinvio : (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0237#art_46__para_1: rinvio_abrogato, "articoli 32" -/
theorem v2_006G0237_art_46__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_46__para_4: rinvio_abrogato, "articoli 32" -/
theorem v2_006G0237_art_46__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_47__para_1: rinvio_abrogato, "articoli 32" -/
theorem v2_006G0237_art_47__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0237#art_47__para_2: rinvio_abrogato, "articoli 32" -/
theorem v2_006G0237_art_47__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0238#art_1__para_2: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_006G0238_art_1__para_2_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0238#art_3__para_1: rinvio_abrogato, "articolo 35, commi 1 e 2, del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_006G0238_art_3__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0242#art_33__para_3: rinvio_abrogato, "articolo 16, comma 1, del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_006G0242_art_33__para_3_rinvio : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0242#art_37__para_16: rinvio_abrogato, "articolo 32-bis del decreto del Presidente della Repubblica 26 ottobre 1972, n. 633" -/
theorem v2_006G0242_art_37__para_16_rinvio : (esitoAl ⟨0, [⟨3202, 20071224, []⟩]⟩ ⟨0, 3202, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0272#art_26__para_1: rinvio_abrogato, "articolo 7 del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_006G0272_art_26__para_1_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0272#art_26__para_2: rinvio_abrogato, "decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_006G0272_art_26__para_2_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0272#art_2__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_006G0272_art_2__para_1_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0272#art_4__para_5: rinvio_abrogato, "articolo 5, comma 2, del Codice dei beni culturali e del paesaggio" -/
theorem v2_006G0272_art_4__para_5_rinvio : (esitoAl ⟨0, [⟨500, 0, [(200, 20150619)]⟩]⟩ ⟨0, 500, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0288#art_2__para_3: rinvio_abrogato, "registro dei revisori contabili istituito ai sensi del decreto legislativo 27 gennaio 1992" -/
theorem v2_006G0288_art_2__para_3_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0320#art_6__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0320_art_6__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0322#art_6__para_8-terdecies: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0322_art_6__para_8_terdecies_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0001#art_1__para_1: rinvio_abrogato, "il decreto legislativo 2 maggio 1994, n. 319" -/
theorem v2_007G0001_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0003#art_1__para_1: rinvio_abrogato, "articoli 20, comma 2, e 21, comma 2, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_007G0003_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0009#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, del decreto del Presidente della Repubblica 14 maggio 2001, n. 258" -/
theorem v2_007G0009_art_1__para_1_rinvio : (esitoAl ⟨20081128, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0009#art_2__para_1: rinvio_abrogato, "articolo 9, comma 2, del decreto del Presidente della Repubblica 14 maggio 2001, n. 258" -/
theorem v2_007G0009_art_2__para_1_rinvio : (esitoAl ⟨20081128, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0009#art_3__para_1: rinvio_abrogato, "articolo 7 del decreto del Presidente della Repubblica 14 maggio 2001, n. 258" -/
theorem v2_007G0009_art_3__para_1_rinvio : (esitoAl ⟨20081128, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0009#art_4__para_1: rinvio_abrogato, "articolo 8, comma 3, del decreto del Presidente della Repubblica 14 maggio 2001, n. 258" -/
theorem v2_007G0009_art_4__para_1_rinvio : (esitoAl ⟨20081128, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0009#art_5__para_1: rinvio_abrogato, "articolo 10, comma 1, del decreto del Presidente della Repubblica 14 maggio 2001, n. 258" -/
theorem v2_007G0009_art_5__para_1_rinvio : (esitoAl ⟨20081128, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0010#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0010_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0011#art_2__para_1: rinvio_abrogato, "articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_007G0011_art_2__para_1_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0013#art_1__para_1: rinvio_abrogato, "articoli 20, comma 2" -/
theorem v2_007G0013_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0013#art_2__para_1: rinvio_abrogato, "articoli 20, comma 2" -/
theorem v2_007G0013_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0016#art_13__para_6: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0016_art_13__para_6_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0016#art_4__para_1: rinvio_abrogato, "articolo 3 del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_007G0016_art_4__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0018#art_6__para_1: rinvio_abrogato, "Le misure di prevenzione di cui alle leggi 27 dicembre 1956, n. 1423, e 31 maggio 1965, n." -/
theorem v2_007G0018_art_6__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0022#art_3__para_7: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0022_art_3__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0024#art_9__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0024_art_9__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0025#art_14__para_1: rinvio_abrogato, "decreto legislativo 24 febbraio 1997, n. 29" -/
theorem v2_007G0025_art_14__para_1_rinvio : (esitoAl ⟨19970708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0033#art_13__para_3: rinvio_abrogato, "articolo 2, comma 1, del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_007G0033_art_13__para_3_rinvio : (esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0033#art_20__para_3: rinvio_abrogato, "articolo 1 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_007G0033_art_20__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0033#art_24__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0033_art_24__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0033#art_7__para_3: rinvio_abrogato, "articolo 2, comma 1, del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_007G0033_art_7__para_3_rinvio : (esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0038#art_8__para_2: rinvio_abrogato, "decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_007G0038_art_8__para_2_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0042#art_2__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0042_art_2__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0062#art_15__para_1: rinvio_abrogato, "si applicano le disposizioni contenute nel decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_007G0062_art_15__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0062#art_2__para_1: rinvio_abrogato, "entita' giuridica partecipante; che e' destinata" -/
theorem v2_007G0062_art_2__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0069#art_1__para_1: rinvio_abrogato, "articoli 20, comma 2" -/
theorem v2_007G0069_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0113#art_1__para_1: rinvio_abrogato, "in attuazione degli articoli 20 e 21 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_007G0113_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0120#art_1__para_1: rinvio_abrogato, "in attuazione degli articoli 20 e 21 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_007G0120_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0122#art_7__para_5: rinvio_abrogato, "nel rispetto delle modalita' previste dagli articoli 20 e 21 del decreto legislativo 30 gi" -/
theorem v2_007G0122_art_7__para_5_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0124#art_12__para_2: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_007G0124_art_12__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0125#art_40__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_007G0125_art_40__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0125#art_40__para_2: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_007G0125_art_40__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0125#art_41__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_007G0125_art_41__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0130#art_6__para_7: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0130_art_6__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0139#art_29__para_4: rinvio_abrogato, "articolo 17 del codice dei contratti pubblici relativi a lavori, servizi e forniture, di c" -/
theorem v2_007G0139_art_29__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0139#art_9__para_9: rinvio_abrogato, "articolo 17, comma 3, del codice dei contratti pubblici relativi a lavori, servizi e forni" -/
theorem v2_007G0139_art_9__para_9_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0161#art_1__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_007G0161_art_1__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0161#art_3__para_1: rinvio_abrogato, "articolo 14 del decreto legislativo 19 agosto 2005, n. 190" -/
theorem v2_007G0161_art_3__para_1_rinvio : (esitoAl ⟨20071023, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0170#art_10__para_1: rinvio_abrogato, "articolo 3 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_007G0170_art_10__para_1_rinvio : (esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0170#art_10__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica del 10 novembre 1997, n. 513" -/
theorem v2_007G0170_art_10__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0170#art_3__para_5: rinvio_abrogato, "ai sensi dell'articolo 90 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_007G0170_art_3__para_5_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0173#art_1__para_2: rinvio_abrogato, "in conformita' all'articolo 5, comma 5, della legge 29 marzo 2001, n. 135" -/
theorem v2_007G0173_art_1__para_2_rinvio : (esitoAl ⟨20110523, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0174#art_34__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0174_art_34__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0179#art_6__para_3: rinvio_abrogato, "articolo 30 e nel decreto legislativo 19 agosto 2005, n. 190" -/
theorem v2_007G0179_art_6__para_3_rinvio : (esitoAl ⟨20071023, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0183#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0183_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0185#art_1__para_1: rinvio_abrogato, "in attuazione degli articoli 20, comma 2, e 21, comma 2, del decreto legislativo 30 giugno" -/
theorem v2_007G0185_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0187#art_9__para_4: rinvio_abrogato, "articolo 12-ter, comma 6, del decreto legislativo 8 maggio 2001, n. 215" -/
theorem v2_007G0187_art_9__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0193#art_1__para_1: rinvio_abrogato, "articolo 7 del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_007G0193_art_1__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0201#art_1__para_3: rinvio_abrogato, "ai sensi dell'articolo 14, comma 2, del decreto legislativo 25 luglio 2005, n. 151" -/
theorem v2_007G0201_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨1400, 20140314, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 0, [(600, 20140314)]⟩]⟩ ⟨0, 1300, 600, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 0, [(700, 20140314)]⟩]⟩ ⟨0, 1300, 700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0201#art_1__para_4: rinvio_abrogato, "di cui agli articoli 10, comma 1, 11, comma 1 e 12, comma 4, del decreto legislativo 25 lu" -/
theorem v2_007G0201_art_1__para_4_rinvio : (esitoAl ⟨0, [⟨1000, 0, [(100, 20140314)]⟩]⟩ ⟨0, 1000, 100, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 0, [(100, 20140314)]⟩]⟩ ⟨0, 1000, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0201#art_3__para_4: rinvio_abrogato, "ai sensi degli articoli 10, comma 1, e 20, comma 4, del decreto legislativo 25 luglio 2005" -/
theorem v2_007G0201_art_3__para_4_rinvio : (esitoAl ⟨0, [⟨1000, 0, [(100, 20140314)]⟩]⟩ ⟨0, 1000, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0201#art_5__para_1: rinvio_abrogato, "del decreto legislativo n. 151, del 2005" -/
theorem v2_007G0201_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨1900, 20140314, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0201#art_6__para_1: rinvio_abrogato, "i dati previsti ai commi 6 e 7 dell'articolo 13 del decreto legislativo 25 luglio 2005, n." -/
theorem v2_007G0201_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 0, [(600, 20140314)]⟩]⟩ ⟨0, 1300, 600, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 0, [(700, 20140314)]⟩]⟩ ⟨0, 1300, 700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0224#art_59__para_1: rinvio_abrogato, "articolo 2, comma 4, della legge 29 marzo 2001 n. 135" -/
theorem v2_007G0224_art_59__para_1_rinvio : (esitoAl ⟨20110523, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0231#art_3__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0231_art_3__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0259#art_28__para_2: rinvio_abrogato, "ai sensi dell'articolo 8 del decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_007G0259_art_28__para_2_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0259#art_28__para_3: rinvio_abrogato, "nell'ambito delle convenzioni di cui all'articolo 8 del decreto legislativo 30 maggio 2005" -/
theorem v2_007G0259_art_28__para_3_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0259#art_29__para_2: rinvio_abrogato, "all'articolo 5 del decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_007G0259_art_29__para_2_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0264#art_1__para_33: rinvio_abrogato, "articolo 1 del decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_007G0264_art_1__para_33_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0264#art_1__para_50: rinvio_abrogato, "articolo 1 del decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_007G0264_art_1__para_50_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 0, [(100, 20150818)]⟩]⟩ ⟨0, 900, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0265#art_3__para_4: rinvio_abrogato, "legge 17 febbraio 1992, n. 166" -/
theorem v2_007G0265_art_3__para_4_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0266#art_1__para_34: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0266_art_1__para_34_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0266#art_1__para_90: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0266_art_1__para_90_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0267#art_10__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0267_art_10__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0268#art_39__para_2-ter: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_007G0268_art_39__para_2_ter_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0268#art_46__para_1: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0268_art_46__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0268#art_47-quater__para_1: rinvio_abrogato, "articolo 6 del codice dei contratti pubblici" -/
theorem v2_007G0268_art_47_quater__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0268#art_50__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0268_art_50__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0268#art_50__para_7: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0268_art_50__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0268#art_6-ter__para_1: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0268_art_6_ter__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0268#art_7-bis__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0268_art_7_bis__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007X0246#art_10__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_007X0246_art_10__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007X0246#art_1__para_1: rinvio_abrogato, "Codice dei contratti pubblici" -/
theorem v2_007X0246_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007X0246#art_39__para_5: rinvio_abrogato, "articoli 42" -/
theorem v2_007X0246_art_39__para_5_rinvio : (esitoAl ⟨0, [⟨4200, 20180810, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4300, 20180810, []⟩]⟩ ⟨0, 4300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4400, 20180810, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0008#art_27__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_008G0008_art_27__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0012#art_15__para_1: rinvio_abrogato, "articolo 5 della legge 10 dicembre 1973, n. 804" -/
theorem v2_008G0012_art_15__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0012#art_8__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 luglio 1986, n. 545" -/
theorem v2_008G0012_art_8__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0019#art_2__para_1: rinvio_abrogato, "commi 13, 14 e 15 dell'articolo 43 del decreto legislativo 3" -/
theorem v2_008G0019_art_2__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0032#art_2__para_1: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_008G0032_art_2__para_1_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_3__para_1: rinvio_abrogato, "del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_3__para_3: rinvio_abrogato, "articolo 6, comma 9, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_3__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_4__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 25 gennaio 2000, n. 34" -/
theorem v2_008G0040_art_4__para_1_rinvio : (esitoAl ⟨19940211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19940211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19940211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_4__para_3: rinvio_abrogato, "articolo 6, comma 11, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_4__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_5__para_2: rinvio_abrogato, "articolo 6, comma 7, lettera m), del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_5__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_5__para_4: rinvio_abrogato, "articolo 10, comma 5, del decreto del Presidente della Repubblica 25 gennaio 2000, n. 34" -/
theorem v2_008G0040_art_5__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0044#art_39__para_8: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0044_art_39__para_8_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0056#art_1__para_1: rinvio_abrogato, "articolo 1 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_008G0056_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0056#art_2__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0056_art_2__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0057#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0057_art_1__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0057#art_1__para_5: rinvio_abrogato, "articolo 11-bis della legge 4 febbraio 2005, n. 11" -/
theorem v2_008G0057_art_1__para_5_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0057#art_1__para_6: rinvio_abrogato, "articolo 11, comma 8, della legge 4 febbraio 2005, n. 11" -/
theorem v2_008G0057_art_1__para_6_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0067#art_1__para_1: rinvio_abrogato, "articoli 20 e 21 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_008G0067_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0067#art_2__para_4: rinvio_abrogato, "articoli 11 e 22, comma 5, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_008G0067_art_2__para_4_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0092#art_2__para_1: rinvio_abrogato, "articolo 22 della legge 22 dicembre 1939, n. 2006" -/
theorem v2_008G0092_art_2__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0094#art_4__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_008G0094_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0094#art_6__para_2: rinvio_abrogato, "articolo 3, comma 1, del decreto legislativo 25 luglio 2005, n. 151" -/
theorem v2_008G0094_art_6__para_2_rinvio : (esitoAl ⟨0, [⟨300, 20140314, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0094#art_8__para_3: rinvio_abrogato, "legge 14 luglio 1965, n. 963" -/
theorem v2_008G0094_art_8__para_3_rinvio : (esitoAl ⟨20120109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_100__para_6-bis: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0104_art_100__para_6_bis_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_14__para_2: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_008G0104_art_14__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_26__para_3: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0104_art_26__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_26__para_3-ter: rinvio_abrogato, "articolo 3, comma 34, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0104_art_26__para_3_ter_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_26__para_7: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0104_art_26__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨800, 20160418, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0104#art_4__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_008G0104_art_4__para_1_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_4__para_2: rinvio_abrogato, "decreto legislativo 25 febbraio 2000, n. 61" -/
theorem v2_008G0104_art_4__para_2_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_71__para_5: rinvio_abrogato, "articolo 1, comma 2, del decreto del Presidente della Repubblica 24 luglio 1996, n. 459" -/
theorem v2_008G0104_art_71__para_5_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0104#art_89__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0104_art_89__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0106#art_3__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_008G0106_art_3__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0106#art_3__para_2: rinvio_abrogato, "articolo 5, comma 2, del decreto legislativo n. 123 del 1998" -/
theorem v2_008G0106_art_3__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0110#art_1__para_14: rinvio_abrogato, "11" -/
theorem v2_008G0110_art_1__para_14_rinvio : (esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0110#art_1__para_4: rinvio_abrogato, "decreto legislativo 5 aprile 2002, n. 77" -/
theorem v2_008G0110_art_1__para_4_rinvio : (esitoAl ⟨20170306, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0119#art_7__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_008G0119_art_7__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0122#art_1__para_1: rinvio_abrogato, "decreto legislativo 9 aprile 2003, n. 96" -/
theorem v2_008G0122_art_1__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0122#art_1__para_2: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_008G0122_art_1__para_2_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0126#art_4-ter__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0126_art_4_ter__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0131#art_1__para_2: rinvio_abrogato, "articolo 4 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_008G0131_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0135#art_11__para_3: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0135_art_11__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_11__para_4: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0135_art_11__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_11__para_5: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0135_art_11__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_21__para_1: rinvio_abrogato, "articolo 1, comma 1, del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_008G0135_art_21__para_1_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_21__para_2: rinvio_abrogato, "articolo 5, comma 4-bis, del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_008G0135_art_21__para_2_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_38__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 20 ottobre 1998, n. 447" -/
theorem v2_008G0135_art_38__para_3_rinvio : (esitoAl ⟨20100907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0135#art_39__para_11: rinvio_abrogato, "trovano applicazione gli articoli 14, 33, 34, 35, 36, 37, 38, 39, 40 del decreto legislati" -/
theorem v2_008G0135_art_39__para_11_rinvio : (esitoAl ⟨0, [⟨3300, 20150615, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3400, 20150615, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3500, 20150615, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3600, 20150615, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3700, 20150615, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3800, 20150615, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3900, 20150615, []⟩]⟩ ⟨0, 3900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4000, 20150615, []⟩]⟩ ⟨0, 4000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0135#art_49__para_1: rinvio_abrogato, "decreto legislativo 6 settembre 2001, n. 368, dall'articolo 3" -/
theorem v2_008G0135_art_49__para_1_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨500, 20091027, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0135#art_72__para_7: rinvio_abrogato, "articolo 16 comma 1 del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_008G0135_art_72__para_7_rinvio : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0137#art_14__para_1: rinvio_abrogato, "decreto legislativo 6 novembre 2007, n. 201" -/
theorem v2_008G0137_art_14__para_1_rinvio : (esitoAl ⟨20110216, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0137#art_15__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0137_art_15__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0137#art_15__para_2: rinvio_abrogato, "articolo 55 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0137_art_15__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0137#art_19__para_2: rinvio_abrogato, "articolo 11, comma 1, del decreto del Presidente della Repubblica 26 agosto 1993, n. 412" -/
theorem v2_008G0137_art_19__para_2_rinvio : (esitoAl ⟨0, [⟨1100, 0, [(100, 20130416)]⟩]⟩ ⟨0, 1100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 008G0139#art_3__para_1: rinvio_abrogato, "legge 29 maggio 1974, n. 256" -/
theorem v2_008G0139_art_3__para_1_rinvio : (esitoAl ⟨19980716, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨500, 19940418, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0139#art_6__para_1: rinvio_abrogato, "decreto legislativo 17 agosto 1999, n. 334" -/
theorem v2_008G0139_art_6__para_1_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0139#art_7__para_1: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_008G0139_art_7__para_1_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_10__para_2: rinvio_abrogato, "allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_10__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_15__para_3: rinvio_abrogato, "articolo 31 dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_15__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_1__para_1: rinvio_abrogato, "articolo 28, comma 4, dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_3__para_3: rinvio_abrogato, "articolo 37 dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_3__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_4__para_2: rinvio_abrogato, "articolo 30, comma 5, dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_4__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_6__para_3: rinvio_abrogato, "articoli 33 e 34 dell'allegato XXI al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0142#art_8__para_3: rinvio_abrogato, "Parti II e III del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0142_art_8__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0143#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera h), del decreto legislativo 3 agosto 2007, n. 152" -/
theorem v2_008G0143_art_1__para_1_rinvio : (esitoAl ⟨20100813, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0143#art_1__para_10: rinvio_abrogato, "decreto legislativo 3 agosto 2007, n. 152" -/
theorem v2_008G0143_art_1__para_10_rinvio : (esitoAl ⟨20100813, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0143#art_1__para_11: rinvio_abrogato, "decreto legislativo 3 agosto 2007, n. 152" -/
theorem v2_008G0143_art_1__para_11_rinvio : (esitoAl ⟨20100813, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0143#art_1__para_12: rinvio_abrogato, "decreto legislativo 3 agosto 2007, n. 152" -/
theorem v2_008G0143_art_1__para_12_rinvio : (esitoAl ⟨20100813, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0161#art_1__para_1: rinvio_abrogato, "articolo 92, comma 5 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0161_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0169#art_2__para_2: rinvio_abrogato, "misure di prevenzione di cui alla legge 31 maggio 1965, n. 575" -/
theorem v2_008G0169_art_2__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0169#art_3__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0169_art_3__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0179#art_5__para_2: rinvio_abrogato, "articolo 7, secondo comma, numero 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0179_art_5__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0182#art_1__para_1: rinvio_abrogato, "ai sensi dell'articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 2" -/
theorem v2_008G0182_art_1__para_1_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0185#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0185_art_1__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_10: rinvio_abrogato, "articolo 142, comma 4, del citato decreto legislativo n. 163 del 2006" -/
theorem v2_008G0189_art_1__para_10_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_6: rinvio_abrogato, "articolo 133, comma 1-bis, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0189_art_1__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_8: rinvio_abrogato, "articolo 133, comma 7, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0189_art_1__para_8_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0201#art_8__para_3: rinvio_abrogato, "di quelle di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0201_art_8__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0226#art_2__para_8: rinvio_abrogato, "articolo 7 della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0226_art_2__para_8_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0226#art_2__para_9: rinvio_abrogato, "articolo 12, commi primo" -/
theorem v2_008G0226_art_2__para_9_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0226#art_3__para_9: rinvio_abrogato, "articolo 36 del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_008G0226_art_3__para_9_rinvio : (esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0226#art_8__para_7: rinvio_abrogato, "articolo 7 della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0226_art_8__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0231#art_1__para_1: rinvio_abrogato, "legge 18 maggio 1989, n. 183" -/
theorem v2_008G0231_art_1__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0231#art_4__para_1: rinvio_abrogato, "articolo 9 del decreto del Presidente della Repubblica 14 maggio 2007, n. 90" -/
theorem v2_008G0231_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨900, 20170616, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 008G0232#art_29__para_1-quinquies: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0232_art_29__para_1_quinquies_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0232#art_44-bis__para_5: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_008G0232_art_44_bis__para_5_rinvio : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0012#art_8__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0012_art_8__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0019#art_13__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0019_art_13__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0028#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0028_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0029#art_6__para_2: rinvio_abrogato, "articoli 24" -/
theorem v2_009G0029_art_6__para_2_rinvio : (esitoAl ⟨0, [⟨2400, 20080728, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0043#art_1__para_3: rinvio_abrogato, "articolo 4, comma 9, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0043_art_1__para_3_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0043#art_9__para_4: rinvio_abrogato, "articolo 4, comma 6, lettera e), del decreto legislativo n. 162 del 2007" -/
theorem v2_009G0043_art_9__para_4_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0044#art_1__para_1: rinvio_abrogato, "«decreto legislativo»: decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0044_art_1__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0047#art_3__para_3: rinvio_abrogato, "articolo 7, secondo comma, numero 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0047_art_3__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0047#art_4__para_1: rinvio_abrogato, "articolo 2-undecies della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0047_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0053#art_22__para_1-ter: rinvio_abrogato, "articoli 5" -/
theorem v2_009G0053_art_22__para_1_ter_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0056#art_1__para_2: rinvio_abrogato, "articolo 13 della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0056_art_1__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0069#art_13__para_3: rinvio_abrogato, "di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0069_art_13__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0069#art_15__para_1: rinvio_abrogato, "articolo 86, comma 1, lettera f), del codice del consumo" -/
theorem v2_009G0069_art_15__para_1_rinvio : (esitoAl ⟨0, [⟨8600, 20110523, []⟩]⟩ ⟨0, 8600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0069#art_1__para_2: rinvio_abrogato, "ai sensi del codice dei contratti pubblici relativi a lavori, servizi e forniture, di cui " -/
theorem v2_009G0069_art_1__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0069#art_22__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 30 luglio 1999, n. 286" -/
theorem v2_009G0069_art_22__para_1_rinvio : (esitoAl ⟨0, [⟨500, 20091027, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0069#art_32__para_7: rinvio_abrogato, "prevista dal codice di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0069_art_32__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0069#art_8__para_1: rinvio_abrogato, "articolo 127 del codice dei contratti pubblici" -/
theorem v2_009G0069_art_8__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0074#art_1__para_1: rinvio_abrogato, "articolo 95, comma 1, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0074_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0074#art_8__para_3: rinvio_abrogato, "articolo 38 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0074_art_8__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0091#art_17__para_20: rinvio_abrogato, "articolo 4 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_009G0091_art_17__para_20_rinvio : (esitoAl ⟨0, [⟨400, 20091201, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0091#art_17__para_21: rinvio_abrogato, "articolo 4, comma 2, del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_009G0091_art_17__para_21_rinvio : (esitoAl ⟨0, [⟨400, 20091201, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0091#art_17__para_26: rinvio_abrogato, "articolo 5, commi 4-quater" -/
theorem v2_009G0091_art_17__para_26_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0091#art_17__para_29: rinvio_abrogato, "articolo 57 del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_009G0091_art_17__para_29_rinvio : (esitoAl ⟨0, [⟨5700, 20130314, []⟩]⟩ ⟨0, 5700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0091#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0091_art_1__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0091#art_3__para_4-ter: rinvio_abrogato, "articolo 11, comma 1, del decreto legislativo 16 marzo 1999, n. 79" -/
theorem v2_009G0091_art_3__para_4_ter_rinvio : (esitoAl ⟨0, [⟨1100, 0, [(100, 20110303)]⟩]⟩ ⟨0, 1100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 009G0091#art_4-sexies__para_1: rinvio_abrogato, "articolo 11 del decreto legislativo 8 luglio 2003, n. 188" -/
theorem v2_009G0091_art_4_sexies__para_1_rinvio : (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0091#art_5__para_2: rinvio_abrogato, "decreto legislativo 17 agosto 1999, n. 334" -/
theorem v2_009G0091_art_5__para_2_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0093#art_18__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_009G0093_art_18__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0093#art_9__para_3: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_009G0093_art_9__para_3_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_10: rinvio_abrogato, "articolo 2-quater della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0096_art_2__para_10_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_12: rinvio_abrogato, "articolo 2-sexies, comma 3, della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0096_art_2__para_12_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_18: rinvio_abrogato, "articolo 2-undecies della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0096_art_2__para_18_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_19: rinvio_abrogato, "articolo 38 del codice dei contratti pubblici" -/
theorem v2_009G0096_art_2__para_19_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_20: rinvio_abrogato, "articolo 2-decies della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0096_art_2__para_20_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_30: rinvio_abrogato, "articolo 1 della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0096_art_2__para_30_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_4: rinvio_abrogato, "articolo 1 della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0096_art_2__para_4_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0096#art_2__para_5: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_009G0096_art_2__para_5_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0100_art_1__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_1__para_6: rinvio_abrogato, "articolo 11, comma 8, della legge 4 febbraio 2005, n. 11" -/
theorem v2_009G0100_art_1__para_6_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_24__para_30: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0100_art_24__para_30_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_26__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_009G0100_art_26__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_27__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_009G0100_art_27__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_27__para_3: rinvio_abrogato, "articolo 29 del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_009G0100_art_27__para_3_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_30__para_1: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n.7" -/
theorem v2_009G0100_art_30__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0100#art_33__para_1: rinvio_abrogato, "articolo 29 del codice in materia di protezione dei dati personali" -/
theorem v2_009G0100_art_33__para_1_rinvio : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0100#art_49__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0100_art_49__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0111#art_27__para_40: rinvio_abrogato, "comma 1 dell'articolo 9 della legge 9 dicembre 1986, n. 896" -/
theorem v2_009G0111_art_27__para_40_rinvio : (esitoAl ⟨20100211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0111#art_27__para_41: rinvio_abrogato, "articolo 1 della legge 9 dicembre 1986, n. 896" -/
theorem v2_009G0111_art_27__para_41_rinvio : (esitoAl ⟨20100211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0111#art_27__para_6: rinvio_abrogato, "articolo 8 del decreto legislativo 11 febbraio 1998, n. 32" -/
theorem v2_009G0111_art_27__para_6_rinvio : (esitoAl ⟨0, [⟨800, 20121231, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 009G0111#art_3__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_009G0111_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0111#art_62__para_1: rinvio_abrogato, "decreto legislativo 8 luglio 2003, n. 188" -/
theorem v2_009G0111_art_62__para_1_rinvio : (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_1__para_18: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_009G0117_art_1__para_18_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_1__para_24: rinvio_abrogato, "le disposizioni di cui alla legge 6 febbraio 1992, n. 180" -/
theorem v2_009G0117_art_1__para_24_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_3: rinvio_abrogato, "legge 8 luglio 1961, n. 642" -/
theorem v2_009G0117_art_3__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_6: rinvio_abrogato, "decreti legislativi 30 dicembre 1997, n. 490, e 5 ottobre 2000, n. 298" -/
theorem v2_009G0117_art_3__para_6_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_7: rinvio_abrogato, "articolo 25 del decreto legislativo 8 maggio 2001, n. 215" -/
theorem v2_009G0117_art_3__para_7_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0119#art_11__para_1: rinvio_abrogato, "articolo 6 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0119_art_11__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0119#art_16__para_2: rinvio_abrogato, "decreto legislativo 12 aprile 2006 n. 163" -/
theorem v2_009G0119_art_16__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0119#art_16__para_3: rinvio_abrogato, "articolo 3, comma 34, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0119_art_16__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0119#art_17__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_009G0119_art_17__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0145#art_2__para_2: rinvio_abrogato, "articolo 26 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0145_art_2__para_2_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0145#art_4__para_2: rinvio_abrogato, "di cui all'articolo 8 del decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_009G0145_art_4__para_2_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0161#art_4__para_2: rinvio_abrogato, "dall'articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0161_art_4__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0165#art_2__para_1: rinvio_abrogato, "dall'articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_009G0165_art_2__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0176#art_4__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0176_art_4__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0177#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0177_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0190#art_8__para_2: rinvio_abrogato, "articolo 35 del codice dei contratti pubblici" -/
theorem v2_009G0190_art_8__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0192#art_1__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0192_art_1__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0201#art_2__para_5: rinvio_abrogato, "di cui agli articoli 5, 8 e 15 della legge 4 febbraio 2005, n. 11" -/
theorem v2_009G0201_art_2__para_5_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0203#art_3__para_9: rinvio_abrogato, "articolo 36 del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_009G0203_art_3__para_9_rinvio : (esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0001#art_2__para_5: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_010G0001_art_2__para_5_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0013#art_15__para_2: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0013_art_15__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0021#art_2__para_1: rinvio_abrogato, "articolo 3, commi 11" -/
theorem v2_010G0021_art_2__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0021#art_4__para_6: rinvio_abrogato, "decreto legislativo n. 163 del 2006" -/
theorem v2_010G0021_art_4__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0022#art_1__para_2: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_010G0022_art_1__para_2_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0022#art_4__para_1: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_010G0022_art_4__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0022#art_4__para_2: rinvio_abrogato, "decreto legislativo 2 gennaio 1997, n. 7" -/
theorem v2_010G0022_art_4__para_2_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0030#art_17__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0030_art_17__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0031#art_16__para_1: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0031_art_16__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0031#art_1__para_2: rinvio_abrogato, "legge 27 dicembre 1973, n. 942" -/
theorem v2_010G0031_art_1__para_2_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0043#art_10__para_7: rinvio_abrogato, "articolo 7, commi 2" -/
theorem v2_010G0043_art_10__para_7_rinvio : (esitoAl ⟨0, [⟨700, 0, [(200, 20211108)]⟩]⟩ ⟨0, 700, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 010G0043#art_13__para_2: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0043_art_13__para_2_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0043#art_9__para_8: rinvio_abrogato, "articolo 7, commi 2" -/
theorem v2_010G0043_art_9__para_8_rinvio : (esitoAl ⟨0, [⟨700, 0, [(200, 20211108)]⟩]⟩ ⟨0, 700, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 010G0046#art_1__para_2: rinvio_abrogato, "articolo 15, comma 6, del decreto del Presidente della Repubblica 26 novembre 2007, n. 233" -/
theorem v2_010G0046_art_1__para_2_rinvio : (esitoAl ⟨20140829, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0048#art_2__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0048_art_2__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0048#art_34-bis__para_4: rinvio_abrogato, "si applicano le disposizioni del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0048_art_34_bis__para_4_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0049#art_8__para_6: rinvio_abrogato, "dell'articolo 21 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0049_art_8__para_6_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0062#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_010G0062_art_5__para_1_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0071#art_6__para_5: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_010G0071_art_6__para_5_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0078#art_5__para_2: rinvio_abrogato, "articolo 17, comma 1, lettera d), del decreto legislativo n. 115 del 2008" -/
theorem v2_010G0078_art_5__para_2_rinvio : (esitoAl ⟨0, [⟨1700, 20140704, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0079#art_2__para_1: rinvio_abrogato, "comma 4 dell'articolo 4 del decreto legislativo 27 maggio 2005, n. 132" -/
theorem v2_010G0079_art_2__para_1_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0079#art_4__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo 3 marzo 1993, n. 93" -/
theorem v2_010G0079_art_4__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0079#art_5__para_2: rinvio_abrogato, "decreto legislativo n. 633 del 1996" -/
theorem v2_010G0079_art_5__para_2_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0079#art_5__para_4: rinvio_abrogato, "decreto legislativo n. 633 del 1996" -/
theorem v2_010G0079_art_5__para_4_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0080#art_27__para_2: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163, all'articolo 6, comma 3" -/
theorem v2_010G0080_art_27__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0080#art_71__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_010G0080_art_71__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0080#art_84__para_1: rinvio_abrogato, "articoli 16, comma 3" -/
theorem v2_010G0080_art_84__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0080#art_9__para_1: rinvio_abrogato, "decreto legislativo 25 febbraio 2000, n. 72" -/
theorem v2_010G0080_art_9__para_1_rinvio : (esitoAl ⟨20160717, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_134__para_3: rinvio_abrogato, "decreto legislativo 2 febbraio 2001, n. 28" -/
theorem v2_010G0089_art_134__para_3_rinvio : (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_136__para_2: rinvio_abrogato, "articolo 21 della legge 14 luglio 1965, n. 963" -/
theorem v2_010G0089_art_136__para_2_rinvio : (esitoAl ⟨20120109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_1506__para_1: rinvio_abrogato, "articolo 9 del decreto del Presidente della Repubblica 8 febbraio 2001, n. 194" -/
theorem v2_010G0089_art_1506__para_1_rinvio : (esitoAl ⟨20180102, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_185__para_2: rinvio_abrogato, "decreto legislativo 6 febbraio 2007, n. 52" -/
theorem v2_010G0089_art_185__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_1861__para_1: rinvio_abrogato, "articolo 124 del decreto del Presidente della Repubblica 29 dicembre 1973, n. 1092" -/
theorem v2_010G0089_art_1861__para_1_rinvio : (esitoAl ⟨0, [⟨12400, 20100531, []⟩]⟩ ⟨0, 12400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0089#art_1__para_3: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_010G0089_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0089#art_2097__para_3: rinvio_abrogato, "decreto legislativo 5 aprile 2002, n. 77" -/
theorem v2_010G0089_art_2097__para_3_rinvio : (esitoAl ⟨20170306, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_2130__para_1: rinvio_abrogato, "articolo 26 del codice dei contratti pubblici" -/
theorem v2_010G0089_art_2130__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨31400, 20120706, []⟩]⟩ ⟨0, 31400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨31400, 20120706, []⟩]⟩ ⟨0, 31400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨31400, 20120706, []⟩]⟩ ⟨0, 31400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0089#art_2212-quinquies__para_1: rinvio_abrogato, "articolo 34 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_010G0089_art_2212_quinquies__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_2212-sexies__para_1: rinvio_abrogato, "articolo 34-bis del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_010G0089_art_2212_sexies__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_2226__para_1: rinvio_abrogato, "articolo 1, comma 1, lettera c), della legge 28 aprile 1976, n. 192" -/
theorem v2_010G0089_art_2226__para_1_rinvio : (esitoAl ⟨20001005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_2270__para_2: rinvio_abrogato, "regio decreto 16 luglio 1940, n. 1056" -/
theorem v2_010G0089_art_2270__para_2_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_297__para_3: rinvio_abrogato, "articoli 153 e seguenti del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0089_art_297__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_300__para_1: rinvio_abrogato, "articolo 26 del codice dei contratti pubblici" -/
theorem v2_010G0089_art_300__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_355__para_3: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_010G0089_art_355__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_358__para_3: rinvio_abrogato, "articolo 182, comma 3, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0089_art_358__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_360__para_1: rinvio_abrogato, "articolo 2, comma 3, del decreto legislativo 25 luglio 2005, n. 151" -/
theorem v2_010G0089_art_360__para_1_rinvio : (esitoAl ⟨0, [⟨200, 20140314, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0089#art_362__para_1: rinvio_abrogato, "articolo 4, comma 1, lettera a), del decreto legislativo 17 agosto 1999, n. 334" -/
theorem v2_010G0089_art_362__para_1_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_362__para_2: rinvio_abrogato, "articolo 22, comma 2, del decreto legislativo n. 334 del 1999" -/
theorem v2_010G0089_art_362__para_2_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_363__para_1-bis: rinvio_abrogato, "articolo 3, comma 1, lettera a), del decreto legislativo 24 giugno 2003, n. 182" -/
theorem v2_010G0089_art_363__para_1_bis_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_44__para_7: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_010G0089_art_44__para_7_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_534__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0089_art_534__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_535__para_3: rinvio_abrogato, "articolo 33 del codice dei contratti pubblici" -/
theorem v2_010G0089_art_535__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_541__para_1: rinvio_abrogato, "articolo 28 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0089_art_541__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_546__para_3: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0089_art_546__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0089#art_548__para_1: rinvio_abrogato, "legge 11 novembre 1986, n. 770" -/
theorem v2_010G0089_art_548__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1060__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_1060__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1062__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_1062__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1063__para_2: rinvio_abrogato, "legge 11 marzo 1926, n. 416" -/
theorem v2_010G0091_art_1063__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_162__para_4: rinvio_abrogato, "articolo 90 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_162__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_22__para_1: rinvio_abrogato, "emanato con decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_22__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_253__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 19 aprile 2005, n. 170" -/
theorem v2_010G0091_art_253__para_4_rinvio : (esitoAl ⟨20121115, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_265__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_265__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_265__para_2: rinvio_abrogato, "decreto legislativo n. 230 del 1995" -/
theorem v2_010G0091_art_265__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_266__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_266__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_267__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_267__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_267__para_2: rinvio_abrogato, "decreto legislativo n. 230 del 1995" -/
theorem v2_010G0091_art_267__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_268__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_268__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_268__para_3: rinvio_abrogato, "decreto legislativo n. 230 del 1995" -/
theorem v2_010G0091_art_268__para_3_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_269__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_269__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_398__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_398__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_401__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica n. 170 del 2005" -/
theorem v2_010G0091_art_401__para_1_rinvio : (esitoAl ⟨20121115, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121115, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_406__para_2: rinvio_abrogato, "articolo 25, comma 3, del decreto del Presidente della Repubblica n. 170 del 2005" -/
theorem v2_010G0091_art_406__para_2_rinvio : (esitoAl ⟨20121115, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_42__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_010G0091_art_42__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_43__para_3: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_010G0091_art_43__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_43__para_4: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_010G0091_art_43__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_45__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 20 agosto 2001, n. 384" -/
theorem v2_010G0091_art_45__para_1_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_543__para_1: rinvio_abrogato, "articolo 16 del decreto legislativo n. 39 del 1993" -/
theorem v2_010G0091_art_543__para_1_rinvio : (esitoAl ⟨0, [⟨1600, 20160826, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_545__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo n. 39 del 1993" -/
theorem v2_010G0091_art_545__para_1_rinvio : (esitoAl ⟨0, [⟨100, 20160826, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_547__para_4: rinvio_abrogato, "articolo 16 del decreto legislativo n. 39 del 1993" -/
theorem v2_010G0091_art_547__para_4_rinvio : (esitoAl ⟨0, [⟨1600, 20160826, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_549__para_1: rinvio_abrogato, "articolo 13, comma 2, del decreto legislativo n. 39 del 1993" -/
theorem v2_010G0091_art_549__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 20160826, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_550__para_2: rinvio_abrogato, "articolo 17 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_550__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_551__para_1: rinvio_abrogato, "articolo 15 del decreto legislativo n. 39 del 1993" -/
theorem v2_010G0091_art_551__para_1_rinvio : (esitoAl ⟨0, [⟨1500, 20160826, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_551__para_3: rinvio_abrogato, "articolo 2, comma 2, del decreto legislativo n. 39 del 1993" -/
theorem v2_010G0091_art_551__para_3_rinvio : (esitoAl ⟨0, [⟨200, 20160826, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_566__para_1: rinvio_abrogato, "articolo 9 della legge 11 novembre 1986, n. 770" -/
theorem v2_010G0091_art_566__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_568__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_568__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_636__para_3: rinvio_abrogato, "14 del decreto del Presidente della Repubblica 9 maggio 1994, n. 487" -/
theorem v2_010G0091_art_636__para_3_rinvio : (esitoAl ⟨0, [⟨1400, 20230616, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_684__para_2: rinvio_abrogato, "articolo 112 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_010G0091_art_684__para_2_rinvio : (esitoAl ⟨0, [⟨11200, 20180810, []⟩]⟩ ⟨0, 11200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_695__para_3: rinvio_abrogato, "articolo 19, comma 2, del decreto legislativo n. 196 del 2003" -/
theorem v2_010G0091_art_695__para_3_rinvio : (esitoAl ⟨0, [⟨1900, 20180810, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0091#art_84__para_4: rinvio_abrogato, "articolo 215 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0091_art_84__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0095#art_2__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_010G0095_art_2__para_1_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0101#art_49__para_3: rinvio_abrogato, "del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0101_art_49__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0101#art_51__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_010G0101_art_51__para_1_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0102#art_1__para_1: rinvio_abrogato, "decreto legislativo 8 maggio 2001, n. 215" -/
theorem v2_010G0102_art_1__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0125#art_5__para_6: rinvio_abrogato, "articolo 16, comma 1, della legge 23 agosto 2004, n. 226" -/
theorem v2_010G0125_art_5__para_6_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨219900, 20220805, []⟩]⟩ ⟨0, 219900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0125#art_5__para_9: rinvio_abrogato, "articolo 11, quarto comma, del decreto del Presidente della Repubblica 31 luglio 1980, n. " -/
theorem v2_010G0125_art_5__para_9_rinvio : (esitoAl ⟨20120928, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0141#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_010G0141_art_1__para_1_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0145#art_41__para_1: rinvio_abrogato, "comma ibis dell' articolo 214-bis" -/
theorem v2_010G0145_art_41__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240926, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0145#art_58__para_1: rinvio_abrogato, "articolo 74 del codice in materia di protezione dei dati personali" -/
theorem v2_010G0145_art_58__para_1_rinvio : (esitoAl ⟨0, [⟨7400, 20180810, []⟩]⟩ ⟨0, 7400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0147#art_2__para_20: rinvio_abrogato, "decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_010G0147_art_2__para_20_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 20050218, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 20260928, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0147#art_3__para_1: rinvio_abrogato, "decreto legislativo 11 maggio 2005, n. 133" -/
theorem v2_010G0147_art_3__para_1_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0156#art_27__para_1: rinvio_abrogato, "registro dei revisori contabili di cui al decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_010G0156_art_27__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0162#art_14__para_1: rinvio_abrogato, "regio decreto 17 agosto 1907, n. 642" -/
theorem v2_010G0162_art_14__para_1_rinvio : (esitoAl ⟨20100702, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0168#art_29__para_4: rinvio_abrogato, "articoli 31 e seguenti del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_010G0168_art_29__para_4_rinvio : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0169#art_4__para_2: rinvio_abrogato, "articolo 7, comma 10, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0169_art_4__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0170#art_15__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_010G0170_art_15__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0170#art_30-ter__para_5: rinvio_abrogato, "articolo 2, comma 1, lettera q), del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_010G0170_art_30_ter__para_5_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0177#art_22__para_7: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0177_art_22__para_7_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0183#art_10__para_1: rinvio_abrogato, "articolo 25 del testo unico delle disposizioni legislative e regolamentari in materia di e" -/
theorem v2_010G0183_art_10__para_1_rinvio : (esitoAl ⟨0, [⟨2500, 20161125, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0183#art_2__para_4: rinvio_abrogato, "articoli 161 e seguenti del decreto legislativo 12 aprile 2006, n.163" -/
theorem v2_010G0183_art_2__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0183#art_4__para_9: rinvio_abrogato, "articolo 11 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_010G0183_art_4__para_9_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0184#art_3__para_6: rinvio_abrogato, "articolo 5 del decreto legislativo 12 aprile 2006, n.163" -/
theorem v2_010G0184_art_3__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0189#art_6__para_1: rinvio_abrogato, "le disposizioni di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0189_art_6__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0189#art_6__para_2: rinvio_abrogato, "L'articolo 32, comma 3, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0189_art_6__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0196#art_1__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_010G0196_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0196#art_2__para_1: rinvio_abrogato, "articolo 10, comma 5-bis.2, della legge 31 maggio 1965, n. 575" -/
theorem v2_010G0196_art_2__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0198#art_10__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0198_art_10__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0198#art_9__para_4: rinvio_abrogato, "articoli 1, 2 e 3 del decreto legislativo 19 novembre 2008, n. 194" -/
theorem v2_010G0198_art_9__para_4_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0208#art_14__para_1: rinvio_abrogato, "articolo 52 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_010G0208_art_14__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0209#art_22__para_1: rinvio_abrogato, "articolo 16 del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_010G0209_art_22__para_1_rinvio : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0209#art_22__para_2: rinvio_abrogato, "comma 1 dell'articolo 16 del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_010G0209_art_22__para_2_rinvio : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0209#art_24__para_5: rinvio_abrogato, "articolo 22, commi 6" -/
theorem v2_010G0209_art_24__para_5_rinvio : (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0209#art_27__para_4: rinvio_abrogato, "articolo 43, comma 2, della legge 19 maggio 1986, n. 224" -/
theorem v2_010G0209_art_27__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0211#art_6__para_3: rinvio_abrogato, "articolo 118, comma 11, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0211_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0212#art_18__para_1: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0212_art_18__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0216#art_4__para_1: rinvio_abrogato, "decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_010G0216_art_4__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0220#art_6__para_2: rinvio_abrogato, "articolo 13-bis, comma 3, del decreto legislativo 30 gennaio 1993, n. 28" -/
theorem v2_010G0220_art_6__para_2_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0220#art_6__para_3: rinvio_abrogato, "articolo 13-bis, comma 3, del decreto legislativo 30 gennaio 1993, n. 28" -/
theorem v2_010G0220_art_6__para_3_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0222#art_1__para_2: rinvio_abrogato, "articolo 57 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0222_art_1__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0233#art_1__para_2: rinvio_abrogato, "ai sensi dell'articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0233_art_1__para_2_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0235#art_27__para_3: rinvio_abrogato, "decreto legislativo 11 maggio 2005, n. 133" -/
theorem v2_010G0235_art_27__para_3_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0235#art_31__para_3: rinvio_abrogato, "decreto legislativo 11 maggio 2005, n. 133" -/
theorem v2_010G0235_art_31__para_3_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0235#art_6__para_1: rinvio_abrogato, "articolo 83, comma 1, lettera e), del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0235_art_6__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0235#art_8__para_1: rinvio_abrogato, "decreto legislativo 11 maggio 2005, n. 133" -/
theorem v2_010G0235_art_8__para_1_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0239#art_10__para_7: rinvio_abrogato, "regio decreto 6 febbraio 1933, n. 391" -/
theorem v2_010G0239_art_10__para_7_rinvio : (esitoAl ⟨20221005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0239#art_3__para_9: rinvio_abrogato, "articolo 36 del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_010G0239_art_3__para_9_rinvio : (esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0244#art_1__para_1: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_010G0244_art_1__para_1_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0244#art_4__para_1: rinvio_abrogato, "legge 18 maggio 1989, n. 183" -/
theorem v2_010G0244_art_4__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0251#art_2__para_11: rinvio_abrogato, "articolo 314 del codice dell'ordinamento militare" -/
theorem v2_010G0251_art_2__para_11_rinvio : (esitoAl ⟨0, [⟨31400, 20120706, []⟩]⟩ ⟨0, 31400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0251#art_2__para_12: rinvio_abrogato, "articolo 314, comma 4, del codice dell'ordinamento militare" -/
theorem v2_010G0251_art_2__para_12_rinvio : (esitoAl ⟨0, [⟨31400, 20120706, []⟩]⟩ ⟨0, 31400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0251#art_2__para_4-duodevicies: rinvio_abrogato, "decreto del Presidente della Repubblica 20 gennaio 2009, n. 17" -/
theorem v2_010G0251_art_2__para_4_duodevicies_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0251#art_2__para_5-ter: rinvio_abrogato, "decreto del Presidente della Repubblica 29 ottobre 2010, n. 222" -/
theorem v2_010G0251_art_2__para_5_ter_rinvio : (esitoAl ⟨20170804, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0257#art_2__para_7: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_010G0257_art_2__para_7_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0257#art_3__para_5: rinvio_abrogato, "articolo 57, commi 6" -/
theorem v2_010G0257_art_3__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0002#art_18__para_1: rinvio_abrogato, "articolo 26, comma 1, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_011G0002_art_18__para_1_rinvio : (esitoAl ⟨0, [⟨2600, 20160826, []⟩]⟩ ⟨0, 2600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0002#art_23__para_1: rinvio_abrogato, "articolo 33, comma 1, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_011G0002_art_23__para_1_rinvio : (esitoAl ⟨0, [⟨3300, 20171213, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0002#art_30__para_1: rinvio_abrogato, "articolo 29 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_011G0002_art_30__para_1_rinvio : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0009#art_19__para_1: rinvio_abrogato, "articolo 50 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_011G0009_art_19__para_1_rinvio : (esitoAl ⟨0, [⟨5000, 20110914, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0013#art_12__para_3: rinvio_abrogato, "art. 13 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_12__para_3_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_1__para_2: rinvio_abrogato, "art. 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0013_art_1__para_2_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_23__para_1: rinvio_abrogato, "in conformita' all'art. 13 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_23__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_3__para_1: rinvio_abrogato, "di cui al capo II del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_3__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_6__para_2: rinvio_abrogato, "conformemente all'art. 17, comma 6, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_6__para_2_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0039#art_3__para_2: rinvio_abrogato, "articolo 19 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_011G0039_art_3__para_2_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0055#art_19__para_1: rinvio_abrogato, "articolo 11, comma 5, della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0055_art_19__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0074#art_2__para_5: rinvio_abrogato, "articoli 70, 71, 72 e 79 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0074_art_2__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0074#art_2__para_7: rinvio_abrogato, "articoli 26 e 27 del codice dei contratti pubblici, di cui al decreto legislativo 12 april" -/
theorem v2_011G0074_art_2__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0082#art_2__para_2: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_011G0082_art_2__para_2_rinvio : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 011G0083#art_2__para_11: rinvio_abrogato, "articolo 56 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_011G0083_art_2__para_11_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0092#art_27__para_1: rinvio_abrogato, "articolo 7" -/
theorem v2_011G0092_art_27__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0097#art_32__para_1: rinvio_abrogato, "articolo 11, comma 5, della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0097_art_32__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0098#art_1__para_8: rinvio_abrogato, "decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0098_art_1__para_8_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0098#art_1__para_9: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0098_art_1__para_9_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0098#art_2__para_6: rinvio_abrogato, "articolo 7-quater, comma 1, del decreto legislativo 21 marzo 2005, n. 66" -/
theorem v2_011G0098_art_2__para_6_rinvio : (esitoAl ⟨0, [⟨704, 20260109, []⟩]⟩ ⟨0, 704, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨704, 20260109, []⟩]⟩ ⟨0, 704, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0099#art_1__para_17: rinvio_abrogato, "articolo 11, comma 5, della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0099_art_1__para_17_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0107#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera q), del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_011G0107_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0130#art_6__para_3: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0130_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0145#art_1__para_1: rinvio_abrogato, "articolo 157 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_011G0145_art_1__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0145#art_1__para_2: rinvio_abrogato, "articolo 107, comma 2, lettera d-ter), del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_011G0145_art_1__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0145#art_1__para_3: rinvio_abrogato, "comma 3 dell'articolo 157 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_011G0145_art_1__para_3_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0145#art_2__para_2: rinvio_abrogato, "articolo 78 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_011G0145_art_2__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_11__para_10: rinvio_abrogato, "ai sensi dell'articolo 3, comma 34, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_11__para_10_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_11__para_7: rinvio_abrogato, "articolo 7, comma 8, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_11__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_12__para_2: rinvio_abrogato, "dagli articoli 127 e 128 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_12__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_14__para_28: rinvio_abrogato, "ai sensi del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_14__para_28_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_14__para_9: rinvio_abrogato, "ai sensi del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_011G0146_art_14__para_9_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_17__para_1: rinvio_abrogato, "di cui all'articolo 7 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_17__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_24__para_25: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_011G0146_art_24__para_25_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_24__para_28: rinvio_abrogato, "situazioni ostative previste dall'articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_011G0146_art_24__para_28_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0148#art_3__para_5: rinvio_abrogato, "articolo 57, commi 6" -/
theorem v2_011G0148_art_3__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0148#art_6__para_4: rinvio_abrogato, "articolo 11, quarto comma, del decreto del Presidente della Repubblica 31 luglio 1980, n. " -/
theorem v2_011G0148_art_6__para_4_rinvio : (esitoAl ⟨20120928, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0164#art_10__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0164_art_10__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0165#art_5__para_4: rinvio_abrogato, "articolo 17, comma 7, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0165_art_5__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0166#art_10__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0166_art_10__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0174#art_1__para_1: rinvio_abrogato, "articolo 5, del decreto del Presidente della Repubblica 20 gennaio 2009, n. 17" -/
theorem v2_011G0174_art_1__para_1_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0174#art_2__para_1: rinvio_abrogato, "articolo 6, del decreto del Presidente della Repubblica 20 gennaio 2009, n. 17" -/
theorem v2_011G0174_art_2__para_1_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0174#art_3__para_1: rinvio_abrogato, "articolo 7, del decreto del Presidente della Repubblica 20 gennaio 2009, n. 17" -/
theorem v2_011G0174_art_3__para_1_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0174#art_4__para_1: rinvio_abrogato, "articolo 8 del decreto del Presidente della Repubblica 20 gennaio 2009, n. 17" -/
theorem v2_011G0174_art_4__para_1_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20251202, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0174#art_5__para_1: rinvio_abrogato, "articolo 11 del decreto del Presidente della Repubblica 20 gennaio 2009, n. 17" -/
theorem v2_011G0174_art_5__para_1_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0174#art_5__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 20 gennaio 2009, n. 17" -/
theorem v2_011G0174_art_5__para_2_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0180#art_1__para_1: rinvio_abrogato, "articolo 15 del decreto del Presidente della Repubblica 28 maggio 2001, n. 284" -/
theorem v2_011G0180_art_1__para_1_rinvio : (esitoAl ⟨20140219, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0183#art_6__para_1: rinvio_abrogato, "31, comma 2, del decreto legislativo 27 ottobre 2009, n. 150" -/
theorem v2_011G0183_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨3100, 0, [(200, 20170525)]⟩]⟩ ⟨0, 3100, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 011G0185#art_1__para_17: rinvio_abrogato, "articolo 16, comma 1, del decreto legislativo 30 dicembre 1992, n. 503" -/
theorem v2_011G0185_art_1__para_17_rinvio : (esitoAl ⟨0, [⟨1600, 20140624, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0185#art_4__para_15: rinvio_abrogato, "le disposizioni di cui al decreto legislativo 12 aprile 2006, n. 163, e successive modific" -/
theorem v2_011G0185_art_4__para_15_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0185#art_4__para_16: rinvio_abrogato, "L'articolo 32, comma 3, del decreto legislativo 12 aprile 2006, n. 163, e successive modif" -/
theorem v2_011G0185_art_4__para_16_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0185#art_6__para_5: rinvio_abrogato, "articolo 81 del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_011G0185_art_6__para_5_rinvio : (esitoAl ⟨0, [⟨8100, 20160826, []⟩]⟩ ⟨0, 8100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0192#art_34__para_6: rinvio_abrogato, "articolo 19 del decreto legislativo 1° settembre 2011, n. 150" -/
theorem v2_011G0192_art_34__para_6_rinvio : (esitoAl ⟨0, [⟨1900, 20170217, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0199#art_7__para_1: rinvio_abrogato, "a norma degli articoli 65 e 67 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_011G0199_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨6500, 20180810, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨6700, 20180810, []⟩]⟩ ⟨0, 6700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0199#art_7__para_2: rinvio_abrogato, "articolo 20, comma 2, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_011G0199_art_7__para_2_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0201#art_113-bis__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 15 dicembre 2011, n. 235, e dell'articolo 1, comma" -/
theorem v2_011G0201_art_113_bis__para_3_rinvio : (esitoAl ⟨20180809, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_83__para_2: rinvio_abrogato, "articolo 176 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_83__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_84__para_4: rinvio_abrogato, "lettera b) dell'articolo 38 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_84__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_88__para_4-quinquies: rinvio_abrogato, "articolo 79, comma 5-bis, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_88__para_4_quinquies_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_91__para_7-bis: rinvio_abrogato, "articolo 7, comma 10, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_91__para_7_bis_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_92__para_2-ter: rinvio_abrogato, "articolo 76, comma 6, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_011G0201_art_92__para_2_ter_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0201#art_97__para_1: rinvio_abrogato, "articolo 6-bis del codice di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0201_art_97__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0206#art_3__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 2 febbraio 2001, n. 28" -/
theorem v2_011G0206_art_3__para_1_rinvio : (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200422, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_17__para_5: rinvio_abrogato, "decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_17__para_5_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_19__para_2: rinvio_abrogato, "articolo 13 del decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_19__para_2_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_23__para_3: rinvio_abrogato, "decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_23__para_3_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_23__para_5: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_23__para_5_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_24__para_1: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_24__para_1_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_25__para_1: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_25__para_1_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_25__para_4: rinvio_abrogato, "decreto legislativo n. 216 del 2006" -/
theorem v2_011G0207_art_25__para_4_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0207#art_3__para_2: rinvio_abrogato, "articolo 3 del decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_011G0207_art_3__para_2_rinvio : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_1__para_2: rinvio_abrogato, "comma 5 dell'articolo 92, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_1__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_1__para_3: rinvio_abrogato, "articolo 92, comma 5, del citato decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_1__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_1__para_6: rinvio_abrogato, "articolo 90 comma 6 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_1__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_2__para_4: rinvio_abrogato, "comma 8 dell'articolo 141 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_2__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_2__para_6: rinvio_abrogato, "articolo 141 comma 7 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_2__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_4__para_1: rinvio_abrogato, "comma 5 dell'articolo 92 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_4__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0211#art_4__para_2: rinvio_abrogato, "articolo 92, comma 5 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0211_art_4__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0212#art_3__para_1: rinvio_abrogato, "articoli 11, comma 1, lettera d), e 22, comma 3, del decreto legislativo 30 giugno 2003, n" -/
theorem v2_011G0212_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 011G0218#art_12__para_1: rinvio_abrogato, "articolo 13, comma 6, lettera a), del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_011G0218_art_12__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0218#art_17__para_1: rinvio_abrogato, "decreto legislativo 19 novembre 2008, n. 194" -/
theorem v2_011G0218_art_17__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0218#art_26__para_1: rinvio_abrogato, "articolo 13, comma 6, lettera a), del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_011G0218_art_26__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0218#art_30__para_1: rinvio_abrogato, "decreto legislativo 19 novembre 2008, n. 194" -/
theorem v2_011G0218_art_30__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0222#art_4__para_2: rinvio_abrogato, "comma 3 dell'articolo 58-bis del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_011G0222_art_4__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0234#art_18__para_1: rinvio_abrogato, "articolo 3, comma 15-ter, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0234_art_18__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0234#art_24__para_1: rinvio_abrogato, "articolo 12, comma 1, del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_011G0234_art_24__para_1_rinvio : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0238#art_15__para_1: rinvio_abrogato, "articolo 118, comma 3, secondo periodo, del codice di cui al decreto legislativo 12 aprile" -/
theorem v2_011G0238_art_15__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0247#art_10__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 settembre 1972, n. 633" -/
theorem v2_011G0247_art_10__para_1_rinvio : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20241105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0247#art_10__para_9: rinvio_abrogato, "risultanti dell'applicazione degli studi medesimi" -/
theorem v2_011G0247_art_10__para_9_rinvio : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20241105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0247#art_22__para_8: rinvio_abrogato, "legge 25 marzo 1997, n. 68" -/
theorem v2_011G0247_art_22__para_8_rinvio : (esitoAl ⟨20110706, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0257#art_9__para_5: rinvio_abrogato, "articolo 57, commi 6" -/
theorem v2_011G0257_art_9__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0259#art_5__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_011G0259_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0001#art_13__para_1: rinvio_abrogato, "articolo 27 della legge 14 luglio 1965, n. 963" -/
theorem v2_012G0001_art_13__para_1_rinvio : (esitoAl ⟨20120109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0001#art_2__para_1: rinvio_abrogato, "articolo 9, commi 2" -/
theorem v2_012G0001_art_2__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0001#art_9__para_3: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_012G0001_art_9__para_3_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0001#art_9__para_4: rinvio_abrogato, "legge 28 marzo 1991, n. 109" -/
theorem v2_012G0001_art_9__para_4_rinvio : (esitoAl ⟨20101026, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0005#art_20__para_1: rinvio_abrogato, "articolo 4, comma 8, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_012G0005_art_20__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0005#art_21__para_1: rinvio_abrogato, "articolo 26 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_012G0005_art_21__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0009#art_25__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0009_art_25__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0009#art_25__para_2: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n.163" -/
theorem v2_012G0009_art_25__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0009#art_40__para_2: rinvio_abrogato, "articolo 72 del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_012G0009_art_40__para_2_rinvio : (esitoAl ⟨0, [⟨7200, 20160826, []⟩]⟩ ⟨0, 7200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0009#art_43__para_1: rinvio_abrogato, "previste dall'articolo 153 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0009_art_43__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0010#art_10__para_2: rinvio_abrogato, "articolo 38 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0010_art_10__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0010#art_10__para_7: rinvio_abrogato, "articolo 37 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0010_art_10__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0010#art_10__para_9: rinvio_abrogato, "articolo 48 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0010_art_10__para_9_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0010#art_16__para_7: rinvio_abrogato, "articoli 87" -/
theorem v2_012G0010_art_16__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0015#art_2__para_1: rinvio_abrogato, "articolo 128 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0015_art_2__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0015#art_3__para_2: rinvio_abrogato, "articolo 128 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0015_art_3__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0015#art_3__para_4: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_012G0015_art_3__para_4_rinvio : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 012G0015#art_4__para_3: rinvio_abrogato, "articolo 161, comma 1-quater, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0015_art_4__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0015#art_5__para_3: rinvio_abrogato, "articolo 153, commi 19" -/
theorem v2_012G0015_art_5__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0016#art_10__para_4: rinvio_abrogato, "articolo 4, comma 1, della legge 17 maggio 1999, n. 144" -/
theorem v2_012G0016_art_10__para_4_rinvio : (esitoAl ⟨0, [⟨400, 0, [(100, 20181230)]⟩]⟩ ⟨0, 400, 100, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0016#art_1__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0016_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0016#art_6__para_4: rinvio_abrogato, "decreto legislativo n. 163 del 2006" -/
theorem v2_012G0016_art_6__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0019#art_17__para_4: rinvio_abrogato, "comma 3 dell'articolo 38-bis del decreto del Presidente della Repubblica 31 agosto 1999, n" -/
theorem v2_012G0019_art_17__para_4_rinvio : (esitoAl ⟨0, [⟨3802, 20161029, []⟩]⟩ ⟨0, 3802, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0019#art_18__para_2: rinvio_abrogato, "articolo 10, comma 3, del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_012G0019_art_18__para_2_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0019#art_20__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0019_art_20__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0019#art_20__para_4: rinvio_abrogato, "articolo 6-bis del decreto legislativo n. 163 del 2006" -/
theorem v2_012G0019_art_20__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0019#art_26__para_1: rinvio_abrogato, "articolo 2 del decreto legislativo 18 maggio 2001, n. 227" -/
theorem v2_012G0019_art_26__para_1_rinvio : (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0019#art_61__para_1: rinvio_abrogato, "articolo 199-bis del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0019_art_61__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0044#art_4__para_1: rinvio_abrogato, "articolo 105 del decreto legislativo 6 settembre 2005, n. 206" -/
theorem v2_012G0044_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨10500, 20260408, []⟩]⟩ ⟨0, 10500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0046#art_6__para_1: rinvio_abrogato, "trova applicazione il decreto legislativo 25 febbraio 2000, n. 61" -/
theorem v2_012G0046_art_6__para_1_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0052#art_4__para_4: rinvio_abrogato, "articolo 7 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_012G0052_art_4__para_4_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0052#art_5__para_3: rinvio_abrogato, "all'articolo 58 del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_012G0052_art_5__para_3_rinvio : (esitoAl ⟨0, [⟨5800, 20160826, []⟩]⟩ ⟨0, 5800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0052#art_8__para_5: rinvio_abrogato, "dall'articolo 31 e seguenti del decreto legislativo 30 giugno 2003, n. 196 e relativo alle" -/
theorem v2_012G0052_art_8__para_5_rinvio : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0062#art_1__para_1: rinvio_abrogato, "articolo 2, comma 6, del decreto del Presidente della Repubblica 14 maggio 2001, n. 303" -/
theorem v2_012G0062_art_1__para_1_rinvio : (esitoAl ⟨20191205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0066#art_3__para_1: rinvio_abrogato, "ai sensi dell'articolo 11, comma 5, della legge 4 febbraio 2005, n. 11" -/
theorem v2_012G0066_art_3__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0074#art_8__para_1: rinvio_abrogato, "ai sensi dell'articolo 7, comma 8, lettere a) e b), del decreto legislativo 12 aprile 2006" -/
theorem v2_012G0074_art_8__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_85__para_6: rinvio_abrogato, "decreto legislativo del 17 agosto 1999, n. 334, e successive modificazioni" -/
theorem v2_012G0084_art_85__para_6_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_86__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37, e successive modificazioni" -/
theorem v2_012G0084_art_86__para_1_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_86__para_2: rinvio_abrogato, "a norma del decreto legislativo del 17 agosto 1999, n. 334, e successive modificazioni" -/
theorem v2_012G0084_art_86__para_2_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_87__para_2: rinvio_abrogato, "articolo 3, comma 5, del decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_012G0084_art_87__para_2_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0088#art_7__para_5: rinvio_abrogato, "articolo 3, comma 2, del decreto legislativo 28 novembre 1997, n. 464" -/
theorem v2_012G0088_art_7__para_5_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_26__para_1: rinvio_abrogato, "articolo 39 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_26__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_27__para_1: rinvio_abrogato, "articolo 40 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_27__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_28__para_1: rinvio_abrogato, "articolo 41 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_28__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_29__para_1: rinvio_abrogato, "articolo 42 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_29__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_2__para_1: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_2__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_2__para_2: rinvio_abrogato, "articolo 5 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_2__para_2_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_30__para_1: rinvio_abrogato, "articolo 44 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_30__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_31__para_1: rinvio_abrogato, "articolo 45 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_31__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_32__para_1: rinvio_abrogato, "articolo 46 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_32__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_33__para_1: rinvio_abrogato, "articolo 47 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_33__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_34__para_1: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_34__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_35__para_1: rinvio_abrogato, "articolo 49 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_35__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_36__para_1: rinvio_abrogato, "articolo 50 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_36__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_37__para_1: rinvio_abrogato, "articolo 51 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_37__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_38__para_1: rinvio_abrogato, "articolo 52 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_38__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_3__para_1: rinvio_abrogato, "articolo 7 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_3__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_4__para_1: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_4__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_5__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_5__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_6__para_1: rinvio_abrogato, "articolo 11 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_6__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_7__para_1: rinvio_abrogato, "articolo 12 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_7__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_7__para_2: rinvio_abrogato, "articolo 13 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_7__para_2_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_8__para_1: rinvio_abrogato, "articolo 14 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_8__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0103#art_9__para_1: rinvio_abrogato, "articolo 16 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_012G0103_art_9__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_10__para_7: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_10__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_14__para_1: rinvio_abrogato, "articolo 153 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_14__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_1__para_1: rinvio_abrogato, "articolo 157 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_1__para_2: rinvio_abrogato, "articolo 157 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_1__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_24__para_5: rinvio_abrogato, "secondo le modalita' e le procedure di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_24__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_34__para_2: rinvio_abrogato, "articolo 33, comma 5, del decreto legislativo 3 marzo 2011 n. 28" -/
theorem v2_012G0109_art_34__para_2_rinvio : (esitoAl ⟨0, [⟨3300, 0, [(500, 20211108)]⟩]⟩ ⟨0, 3300, 500, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 012G0109#art_3__para_1: rinvio_abrogato, "articolo 153 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0109_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_59__para_1: rinvio_abrogato, "articolo 24 del decreto legislativo 8 aprile 2010, n. 61" -/
theorem v2_012G0109_art_59__para_1_rinvio : (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_59__para_2: rinvio_abrogato, "comma 5 dell'articolo 24 del decreto legislativo 8 aprile 2010, n. 61" -/
theorem v2_012G0109_art_59__para_2_rinvio : (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_60__para_5: rinvio_abrogato, "articolo 7, commi 1 e 4, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_60__para_5_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_62__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_62__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_62__para_2: rinvio_abrogato, "di cui al decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_62__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0109#art_62__para_5: rinvio_abrogato, "articolo 3, comma 2, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_012G0109_art_62__para_5_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0115#art_1__para_10: rinvio_abrogato, "comma 1-bis dell'articolo 1 del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_012G0115_art_1__para_10_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0115#art_1__para_11: rinvio_abrogato, "articoli 1" -/
theorem v2_012G0115_art_1__para_11_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0115#art_2__para_14: rinvio_abrogato, "stato di disoccupazione di cui all'articolo 1, comma 2, lettera c), del decreto legislativ" -/
theorem v2_012G0115_art_2__para_14_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_2__para_32: rinvio_abrogato, "ai sensi dell'articolo 2, comma 1, lettera m), del testo unico dell'apprendistato, di cui " -/
theorem v2_012G0115_art_2__para_32_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0115#art_2__para_4: rinvio_abrogato, "siano in stato di disoccupazione ai sensi dell'articolo 1, comma 2, lettera c), del decret" -/
theorem v2_012G0115_art_2__para_4_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_38: rinvio_abrogato, "la dichiarazione di cui all'articolo 2, comma 1, del decreto legislativo 21 aprile 2000, n" -/
theorem v2_012G0115_art_4__para_38_rinvio : (esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_41: rinvio_abrogato, "servizi competenti di cui all'articolo 1, comma 2, lettera g), del decreto legislativo 21 " -/
theorem v2_012G0115_art_4__para_41_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_44: rinvio_abrogato, "servizi competenti di cui all'articolo 1, comma 2, lettera g), del decreto legislativo 21 " -/
theorem v2_012G0115_art_4__para_44_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_52: rinvio_abrogato, "a norma del testo unico di cui al decreto legislativo 14 settembre 2011, n. 167" -/
theorem v2_012G0115_art_4__para_52_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0117#art_12__para_83: rinvio_abrogato, "articolo 2, comma 5, del decreto del Presidente della Repubblica 3 dicembre 2008, n. 211" -/
theorem v2_012G0117_art_12__para_83_rinvio : (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20140211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0117#art_14__para_22: rinvio_abrogato, "articolo 459 del decreto legislativo n. 297 del 1994" -/
theorem v2_012G0117_art_14__para_22_rinvio : (esitoAl ⟨0, [⟨45900, 20141223, []⟩]⟩ ⟨0, 45900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0117#art_4__para_7: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0117_art_4__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0119#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 25 luglio 2001, n. 315" -/
theorem v2_012G0119_art_2__para_1_rinvio : (esitoAl ⟨20190619, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0126#art_9__para_1: rinvio_abrogato, "codice dei contratti pubblici di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0126_art_9__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0126#art_9__para_2: rinvio_abrogato, "articolo 28 del codice dei contratti pubblici di cui al decreto legislativo 12 aprile 2006" -/
theorem v2_012G0126_art_9__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0131#art_2__para_2: rinvio_abrogato, "articolo 6, comma 1, del decreto legislativo 25 febbraio 2000, n. 61" -/
theorem v2_012G0131_art_2__para_2_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0167#art_17__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_012G0167_art_17__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0180#art_15__para_2: rinvio_abrogato, "articoli 56 e 57 del decreto del Presidente della Repubblica 8 febbraio 1954, n. 320" -/
theorem v2_012G0180_art_15__para_2_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0201#art_11__para_4: rinvio_abrogato, "articolo 3, comma 15-ter, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0201_art_11__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0201#art_19__para_5: rinvio_abrogato, "articolo 3, comma 34, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0201_art_19__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0206#art_13__para_1: rinvio_abrogato, "decreto legislativo 25 febbraio 2000, n. 80" -/
theorem v2_012G0206_art_13__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0206#art_18__para_5: rinvio_abrogato, "decreto legislativo 25 febbraio 2000, n. 80" -/
theorem v2_012G0206_art_18__para_5_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0213#art_1__para_16: rinvio_abrogato, "codice dei contratti pubblici relativi a lavori, servizi e forniture, di cui al decreto le" -/
theorem v2_012G0213_art_1__para_16_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0250#art_6__para_8: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_012G0250_art_6__para_8_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 02G00158#art_1__para_1: rinvio_abrogato, "articolo 2 del decreto del Presidente della Repubblica 1 dicembre 1999, n. 477" -/
theorem v2_02G00158_art_1__para_1_rinvio : (esitoAl ⟨20071129, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨600, 0, [(300, 20091027)]⟩]⟩ ⟨0, 600, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 02G00158#art_1__para_2: rinvio_abrogato, "articolo 6 del decreto del Presidente della Repubblica 1 dicembre 1999, n. 477" -/
theorem v2_02G00158_art_1__para_2_rinvio : (esitoAl ⟨20071129, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 040G0302#art_2__para_2: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_040G0302_art_2__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 054U0663#art_1__para_663: rinvio_abrogato, "art. 266 del testo unico 3 marzo 1934, n. 383" -/
theorem v2_054U0663_art_1__para_663_rinvio : (esitoAl ⟨19441117, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 054U0704#art_1__para_704: rinvio_abrogato, "art. 266 del testo unico 3 marzo 1934, n. 383" -/
theorem v2_054U0704_art_1__para_704_rinvio : (esitoAl ⟨19441117, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 065U1124#art_29__para_4: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_065U1124_art_29__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 067U0018#art_183__para_3: rinvio_abrogato, "legge 30 dicembre 1971, n. 1204" -/
theorem v2_067U0018_art_183__para_3_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 072U0633#art_74-ter__para_1: rinvio_abrogato, "articolo 2 del decreto legislativo 17 marzo 1995, n. 111" -/
theorem v2_072U0633_art_74_ter__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 072U0633#art_74-ter__para_5-bis: rinvio_abrogato, "articolo 2 del decreto legislativo 17 marzo 1995, n. 111" -/
theorem v2_072U0633_art_74_ter__para_5_bis_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 073U0600#art_12-bis__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_073U0600_art_12_bis__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 074U0039#art_6__para_425: rinvio_abrogato, "legge 7 ottobre 1969, n. 747" -/
theorem v2_074U0039_art_6__para_425_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 074U0298#art_58__para_56: rinvio_abrogato, "articoli 14" -/
theorem v2_074U0298_art_58__para_56_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 080U0753#art_35__para_6: rinvio_abrogato, "articolo 21 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_080U0753_art_35__para_6_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 082U0470#art_8__para_1: rinvio_abrogato, "decreto legislativo 11 maggio 1999, n. 152" -/
theorem v2_082U0470_art_8__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 084U0019#art_2__para_2: rinvio_abrogato, "ai sensi della legge 1 giugno 1939, n. 1089" -/
theorem v2_084U0019_art_2__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 084U0019#art_5__para_3: rinvio_abrogato, "vincolati ai sensi della legge 1 giugno 1939, n. 1089" -/
theorem v2_084U0019_art_5__para_3_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 084U0528#art_3__para_4: rinvio_abrogato, "articolo 26 della legge 4 gennaio 1968, n. 15" -/
theorem v2_084U0528_art_3__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 084U0853#art_4__para_10: rinvio_abrogato, "ai sensi della legge 30 dicembre 1971, n. 1204" -/
theorem v2_084U0853_art_4__para_10_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 085U0023#art_5__para_3: rinvio_abrogato, "il comitato di cui all'articolo 6 della legge 10 ottobre 1975, n. 517" -/
theorem v2_085U0023_art_5__para_3_rinvio : (esitoAl ⟨20001215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 085U0372#art_5__para_6: rinvio_abrogato, "si applicano le norme stabilite dalla legge 25 giugno 1865, numero 2359" -/
theorem v2_085U0372_art_5__para_6_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 085U0372#art_5__para_8: rinvio_abrogato, "Competente per l'opposizione prevista dall'articolo 51 della legge 25 giugno 1865, n. 2359" -/
theorem v2_085U0372_art_5__para_8_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 085U0591#art_1__para_2: rinvio_abrogato, "legge 28 aprile 1983, n. 174" -/
theorem v2_085U0591_art_1__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0041#art_32__para_20: rinvio_abrogato, "decreto del Presidente della Repubblica 27 aprile 1978, n. 384" -/
theorem v2_086U0041_art_32__para_20_rinvio : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0041#art_4__para_5: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_086U0041_art_4__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0042#art_10__para_3: rinvio_abrogato, "articolo 7 della legge 5 agosto 1978, n. 468" -/
theorem v2_086U0042_art_10__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0282#art_11__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 23 novembre 1967, n. 1318" -/
theorem v2_086U0282_art_11__para_1_rinvio : (esitoAl ⟨19991029, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0282#art_12__para_3: rinvio_abrogato, "articolo 5, secondo comma, della legge 4 agosto 1975, n. 397" -/
theorem v2_086U0282_art_12__para_3_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0282#art_12__para_4: rinvio_abrogato, "articolo 6 della legge 4 agosto 1975, n. 397" -/
theorem v2_086U0282_art_12__para_4_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0282#art_13__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 febbraio 1965, n. 162" -/
theorem v2_086U0282_art_13__para_1_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0282#art_7__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 febbraio 1965, n. 162" -/
theorem v2_086U0282_art_7__para_1_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0282#art_7__para_4: rinvio_abrogato, "articolo 35 del decreto del Presidente della Repubblica 12 febbraio 1965, n. 162" -/
theorem v2_086U0282_art_7__para_4_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0282#art_9__para_1: rinvio_abrogato, "articolo 74 del decreto del Presidente della Repubblica 12 febbraio 1965, n. 162" -/
theorem v2_086U0282_art_9__para_1_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0349#art_2__para_1: rinvio_abrogato, "articolo 3 della legge 10 maggio 1976, n. 319" -/
theorem v2_086U0349_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨8200, 19991029, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 086U0429#art_36__para_1: rinvio_abrogato, "articolo 1 del decreto del Presidente della Repubblica 10 febbraio 1984, n. 21" -/
theorem v2_086U0429_art_36__para_1_rinvio : (esitoAl ⟨20260108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0530#art_2__para_2: rinvio_abrogato, "legge 8 maggio 1985, n. 205" -/
theorem v2_086U0530_art_2__para_2_rinvio : (esitoAl ⟨20031023, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0530#art_3__para_3: rinvio_abrogato, "articolo 2 della legge 4 gennaio 1968, n. 15" -/
theorem v2_086U0530_art_3__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0582#art_1__para_1: rinvio_abrogato, "articolo 1, primo comma, della legge 11 gennaio 1986, n. 3" -/
theorem v2_086U0582_art_1__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0582#art_1__para_2: rinvio_abrogato, "articolo 1 della legge 11 gennaio 1986, n. 3" -/
theorem v2_086U0582_art_1__para_2_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0663#art_14__para_1: rinvio_abrogato, "articolo 92 del decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_086U0663_art_14__para_1_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0663#art_30__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_086U0663_art_30__para_1_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0663#art_32__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_086U0663_art_32__para_1_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0668#art_15__para_1: rinvio_abrogato, "articolo 94 del testo unico delle norme sulla circolazione" -/
theorem v2_086U0668_art_15__para_1_rinvio : (esitoAl ⟨20070206, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0668#art_16__para_1: rinvio_abrogato, "terzo comma dell'articolo 46 del decreto del Presidente della Repubblica 29 dicembre 1973," -/
theorem v2_086U0668_art_16__para_1_rinvio : (esitoAl ⟨0, [⟨4600, 19971227, []⟩]⟩ ⟨0, 4600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 086U0668#art_20__para_1: rinvio_abrogato, "legge 10 dicembre 1973, n. 804" -/
theorem v2_086U0668_art_20__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0668#art_23__para_2: rinvio_abrogato, "articolo 30" -/
theorem v2_086U0668_art_23__para_2_rinvio : (esitoAl ⟨20010907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0668#art_27__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 24 aprile 1982, n. 340" -/
theorem v2_086U0668_art_27__para_1_rinvio : (esitoAl ⟨20010907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0668#art_27__para_3: rinvio_abrogato, "articolo 7, secondo comma, del decreto del Presidente della Repubblica 24 aprile 1982, n. " -/
theorem v2_086U0668_art_27__para_3_rinvio : (esitoAl ⟨20001005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0668#art_52__para_1: rinvio_abrogato, "comma quinto dell'articolo 30 del decreto del Presidente della Repubblica 24 aprile 1982, " -/
theorem v2_086U0668_art_52__para_1_rinvio : (esitoAl ⟨20010907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0668#art_61__para_2: rinvio_abrogato, "articolo 3 della legge 23 dicembre 1970, n. 1094" -/
theorem v2_086U0668_art_61__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0730#art_13__para_1: rinvio_abrogato, "articolo 13 del decreto-legge 26 maggio 1984, n. 159" -/
theorem v2_086U0730_art_13__para_1_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0730#art_14__para_1: rinvio_abrogato, "comma 1-quater dell'articolo 5 del decreto-legge 30 dicembre 1985, n. 791" -/
theorem v2_086U0730_art_14__para_1_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0730#art_14__para_2: rinvio_abrogato, "comma 1-octies dell'articolo 5 del decreto-legge 30 dicembre 1985, n. 791" -/
theorem v2_086U0730_art_14__para_2_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0835#art_8__para_4: rinvio_abrogato, "articolo 4 della legge 25 ottobre 1968, n. 1089" -/
theorem v2_086U0835_art_8__para_4_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0867#art_1__para_1: rinvio_abrogato, "legge 25 ottobre 1968, n. 1089" -/
theorem v2_086U0867_art_1__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0878#art_3__para_8: rinvio_abrogato, "articolo 12 della legge 24 aprile 1980, n. 146" -/
theorem v2_086U0878_art_3__para_8_rinvio : (esitoAl ⟨0, [⟨1200, 20080625, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 086U0878#art_6__para_1: rinvio_abrogato, "articolo 15 della legge 5 agosto 1978, n. 468" -/
theorem v2_086U0878_art_6__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0878#art_8__para_1: rinvio_abrogato, "quarto comma dell'articolo 4 della legge 5 agosto 1978, n. 468" -/
theorem v2_086U0878_art_8__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_15__para_1: rinvio_abrogato, "legge 1 giugno 1939, n. 1089" -/
theorem v2_086U0917_art_15__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_190__para_3: rinvio_abrogato, "legge 11 giugno 1939, n. 1089" -/
theorem v2_086U0917_art_190__para_3_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_19__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_086U0917_art_19__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_19__para_2-bis: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_086U0917_art_19__para_2_bis_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_19__para_4: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_086U0917_art_19__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_45__para_4: rinvio_abrogato, "ai sensi del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_086U0917_art_45__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_96__para_11: rinvio_abrogato, "della Parte V del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_086U0917_art_96__para_11_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087G0626#art_52__para_1: rinvio_abrogato, "di cui all'art. 51 del decreto del Presidente della Repubblica 23 novembre 1967, n. 1318" -/
theorem v2_087G0626_art_52__para_1_rinvio : (esitoAl ⟨19991029, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_1__para_2: rinvio_abrogato, "ai sensi dell'art. 3 della legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_1__para_2_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_1__para_3: rinvio_abrogato, "dalla legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_1__para_3_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_3__para_6: rinvio_abrogato, "di cui all'art. 3, comma 1, della legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_3__para_6_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_4__para_1: rinvio_abrogato, "di cui agli articoli 4 e 6 della legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_4__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0016#art_5__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 15 giugno 1959, n. 393" -/
theorem v2_087U0016_art_5__para_2_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0016#art_8__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 15 giugno 1959, n. 393" -/
theorem v2_087U0016_art_8__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0016#art_8__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 15 giugno 1959, n. 393" -/
theorem v2_087U0016_art_8__para_3_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0016#art_9__para_3: rinvio_abrogato, "commi terzo" -/
theorem v2_087U0016_art_9__para_3_rinvio : (esitoAl ⟨20070206, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070206, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0067#art_16__para_4: rinvio_abrogato, "articolo 2 della legge 5 agosto 1978, n. 502" -/
theorem v2_087U0067_art_16__para_4_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0067#art_23__para_1: rinvio_abrogato, "legge 13 giugno 1935, n. 1453" -/
theorem v2_087U0067_art_23__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0067#art_28__para_1: rinvio_abrogato, "legge 28 marzo 1956, n. 168" -/
theorem v2_087U0067_art_28__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0067#art_9__para_3: rinvio_abrogato, "articolo 20 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_087U0067_art_9__para_3_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0074#art_13__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_087U0074_art_13__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0091#art_4__para_2: rinvio_abrogato, "art. 15, commi 3" -/
theorem v2_087U0091_art_4__para_2_rinvio : (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0114#art_1__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_087U0114_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0133#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 13 marzo 1986, n. 128" -/
theorem v2_087U0133_art_1__para_1_rinvio : (esitoAl ⟨19980313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0133#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 13 marzo 1986, n. 128" -/
theorem v2_087U0133_art_2__para_1_rinvio : (esitoAl ⟨19980313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0216#art_1__para_1: rinvio_abrogato, "art. 3, terzo comma, del decreto-legge 29 aprile 1987, n. 165" -/
theorem v2_087U0216_art_1__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0237#art_1__para_1: rinvio_abrogato, "art. 1 della legge 10 ottobre 1975, n. 517" -/
theorem v2_087U0237_art_1__para_1_rinvio : (esitoAl ⟨20001215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0237#art_2__para_2: rinvio_abrogato, "art. 6 della legge 10 ottobre 1975, n. 517" -/
theorem v2_087U0237_art_2__para_2_rinvio : (esitoAl ⟨20001215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0240#art_30__para_2: rinvio_abrogato, "legge 5 giugno 1965, n. 707" -/
theorem v2_087U0240_art_30__para_2_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0270#art_59__para_1: rinvio_abrogato, "legge 9 aprile 1953, n. 310" -/
theorem v2_087U0270_art_59__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0305#art_1__para_1: rinvio_abrogato, "art. 3, terzo comma, del decreto-legge 30 giugno 1987, n. 253" -/
theorem v2_087U0305_art_1__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0306#art_10__para_2: rinvio_abrogato, "82 del decreto del Presidente della Repubblica 24 luglio 1977, n. 616" -/
theorem v2_087U0306_art_10__para_2_rinvio : (esitoAl ⟨0, [⟨8200, 19991029, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 087U0306#art_4__para_1: rinvio_abrogato, "decreto-legge 10 luglio 1924, n. 1100" -/
theorem v2_087U0306_art_4__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0306#art_8__para_1: rinvio_abrogato, "decreto-legge 10 luglio 1924, n. 1100" -/
theorem v2_087U0306_art_8__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0317#art_3__para_1: rinvio_abrogato, "articoli 4" -/
theorem v2_087U0317_art_3__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0511#art_4__para_1: rinvio_abrogato, "art. 62 del decreto del Presidente della Repubblica 10 giugno 1955, n. 987" -/
theorem v2_087U0511_art_4__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0526#art_14__para_1: rinvio_abrogato, "art. 62 del decreto del Presidente della Repubblica 10 giugno 1955, n. 987" -/
theorem v2_087U0526_art_14__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0526#art_1__para_1: rinvio_abrogato, "art. 31 della legge 4 novembre 1965, n. 1213" -/
theorem v2_087U0526_art_1__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0527#art_1-bis__para_3: rinvio_abrogato, "articolo 8, commi 3" -/
theorem v2_087U0527_art_1_bis__para_3_rinvio : (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0029#art_1__para_1: rinvio_abrogato, "articoli 4" -/
theorem v2_088G0029_art_1__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0029#art_3__para_1: rinvio_abrogato, "art. 17 della legge 14 luglio 1967, n. 592" -/
theorem v2_088G0029_art_3__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0029#art_4__para_1: rinvio_abrogato, "art. 7 della legge 14 luglio 1967, n. 592" -/
theorem v2_088G0029_art_4__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0054#art_3__para_1: rinvio_abrogato, "art. 3 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_088G0054_art_3__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0054#art_3__para_3: rinvio_abrogato, "art. 9 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_088G0054_art_3__para_3_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0054#art_5__para_2: rinvio_abrogato, "art. 20 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_088G0054_art_5__para_2_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0054#art_6__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_088G0054_art_6__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0054#art_6__para_2: rinvio_abrogato, "quarto comma dell'art. 1 del decreto del Presidente della Repubblica 9 novembre 1976, n. 9" -/
theorem v2_088G0054_art_6__para_2_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0055#art_5__para_1: rinvio_abrogato, "art. 20 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_088G0055_art_5__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0091#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 maggio 1982, n. 322" -/
theorem v2_088G0091_art_5__para_1_rinvio : (esitoAl ⟨19920127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0117#art_22__para_1: rinvio_abrogato, "c), dell'articolo 10 della legge 14 febbraio 1963, n. 60" -/
theorem v2_088G0117_art_22__para_1_rinvio : (esitoAl ⟨19770808, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0185#art_16__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 maggio 1982, n. 322" -/
theorem v2_088G0185_art_16__para_1_rinvio : (esitoAl ⟨19920127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0188#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 23 agosto 1982, n. 871" -/
theorem v2_088G0188_art_2__para_1_rinvio : (esitoAl ⟨20100125, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0188#art_2__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 23 agosto 1982, n. 871" -/
theorem v2_088G0188_art_2__para_2_rinvio : (esitoAl ⟨20100125, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0202#art_11__para_11: rinvio_abrogato, "legge 9 febbraio 1979, n. 38" -/
theorem v2_088G0202_art_11__para_11_rinvio : (esitoAl ⟨19870226, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0202#art_18__para_1: rinvio_abrogato, "articolo 9 della legge 2 aprile 1968, n. 482" -/
theorem v2_088G0202_art_18__para_1_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0244#art_3__para_1: rinvio_abrogato, "primo comma dell'art. 19 del regio decreto 8 febbraio 1923, n. 422" -/
theorem v2_088G0244_art_3__para_1_rinvio : (esitoAl ⟨19991221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0276#art_1__para_4: rinvio_abrogato, "art. 6 della legge n. 256/73" -/
theorem v2_088G0276_art_1__para_4_rinvio : (esitoAl ⟨20001124, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0279#art_11__para_2: rinvio_abrogato, "legge 18 ottobre 1977, n. 791" -/
theorem v2_088G0279_art_11__para_2_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0279#art_3__para_1: rinvio_abrogato, "legge 18 ottobre 1977, n. 791" -/
theorem v2_088G0279_art_3__para_1_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_32__para_8: rinvio_abrogato, "legge 14 ottobre 1974, n.524" -/
theorem v2_088G0426_art_32__para_8_rinvio : (esitoAl ⟨19910825, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_40__para_3: rinvio_abrogato, "legge 14 ottobre 1974, n. 524" -/
theorem v2_088G0426_art_40__para_3_rinvio : (esitoAl ⟨19910825, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_42__para_9: rinvio_abrogato, "legge 31 luglio 1956, n. 1002" -/
theorem v2_088G0426_art_42__para_9_rinvio : (esitoAl ⟨20060704, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_49__para_12: rinvio_abrogato, "legge 31 luglio 1956, n. 1002" -/
theorem v2_088G0426_art_49__para_12_rinvio : (esitoAl ⟨20060704, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_57__para_1: rinvio_abrogato, "legge 31 luglio 1956, n. 1002" -/
theorem v2_088G0426_art_57__para_1_rinvio : (esitoAl ⟨20060704, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_59__para_5: rinvio_abrogato, "legge 19 maggio 1976, n. 398" -/
theorem v2_088G0426_art_59__para_5_rinvio : (esitoAl ⟨19910328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_61__para_10: rinvio_abrogato, "legge 30 gennaio 1968, n. 46" -/
theorem v2_088G0426_art_61__para_10_rinvio : (esitoAl ⟨19990522, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19990522, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_61__para_11: rinvio_abrogato, "art. 1 della legge 18 giugno 1931, n. 987" -/
theorem v2_088G0426_art_61__para_11_rinvio : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_61__para_12: rinvio_abrogato, "art. 9, terzo comma, della legge 2 febbraio 1973, n. 7" -/
theorem v2_088G0426_art_61__para_12_rinvio : (esitoAl ⟨20060222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0426#art_61__para_7: rinvio_abrogato, "art. 6 del R.D. 31 maggio 1928, n. 1334" -/
theorem v2_088G0426_art_61__para_7_rinvio : (esitoAl ⟨0, [⟨600, 19980331, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 088G0454#art_31__para_1-ter: rinvio_abrogato, "articoli 13" -/
theorem v2_088G0454_art_31__para_1_ter_rinvio : (esitoAl ⟨0, [⟨1300, 20060424, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 088G0454#art_33__para_1: rinvio_abrogato, "articolo 2199, commi 1" -/
theorem v2_088G0454_art_33__para_1_rinvio : (esitoAl ⟨0, [⟨219900, 20220805, []⟩]⟩ ⟨0, 219900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨219900, 20220805, []⟩]⟩ ⟨0, 219900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 088G0456#art_11__para_1: rinvio_abrogato, "articolo 7 del decreto del Presidente della Repubblica 6 novembre 2000, n. 347" -/
theorem v2_088G0456_art_11__para_1_rinvio : (esitoAl ⟨20030811, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0460#art_14__para_17: rinvio_abrogato, "legge 30 luglio 1973, n. 488" -/
theorem v2_088G0460_art_14__para_17_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0570#art_2__para_1: rinvio_abrogato, "articolo 7, primo comma, della legge 24 ottobre 1977, n. 801" -/
theorem v2_088G0570_art_2__para_1_rinvio : (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0600#art_11__para_10: rinvio_abrogato, "articoli 19" -/
theorem v2_088G0600_art_11__para_10_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0600#art_11__para_15: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_088G0600_art_11__para_15_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0600#art_1__para_6: rinvio_abrogato, "articolo 36 del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_088G0600_art_1__para_6_rinvio : (esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 088G0600#art_21__para_2: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_088G0600_art_21__para_2_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0600#art_29__para_5: rinvio_abrogato, "regio decreto-legge 10 settembre 1923, n. 2000" -/
theorem v2_088G0600_art_29__para_5_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0600#art_2__para_2: rinvio_abrogato, "regio decreto-legge 10 settembre 1923, n. 2000" -/
theorem v2_088G0600_art_2__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0633#art_1__para_8: rinvio_abrogato, "articolo 26 della legge 4 gennaio 1968, n. 15" -/
theorem v2_088G0633_art_1__para_8_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 088G0633#art_2__para_7: rinvio_abrogato, "articolo 26 della legge 4 gennaio 1968, n. 15" -/
theorem v2_088G0633_art_2__para_7_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0117#art_18__para_4: rinvio_abrogato, "primo comma dell'articolo 44 del decreto del Presidente della Repubblica 26 ottobre 1972, " -/
theorem v2_089G0117_art_18__para_4_rinvio : (esitoAl ⟨0, [⟨4400, 19971218, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 089G0117#art_21__para_2: rinvio_abrogato, "terzo comma dell'articolo 55 del decreto del Presidente della Repubblica 29 settembre 1973" -/
theorem v2_089G0117_art_21__para_2_rinvio : (esitoAl ⟨0, [⟨5500, 19971218, []⟩]⟩ ⟨0, 5500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨5800, 19971218, []⟩]⟩ ⟨0, 5800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 089G0117#art_26__para_11: rinvio_abrogato, "lettere a)" -/
theorem v2_089G0117_art_26__para_11_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0117#art_26__para_6: rinvio_abrogato, "articolo 26, lettere a)" -/
theorem v2_089G0117_art_26__para_6_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0131#art_3__para_2: rinvio_abrogato, "articolo 11-quater della legge 5 agosto 1978, n. 468" -/
theorem v2_089G0131_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0148#art_6__para_2: rinvio_abrogato, "comma 7, lettera a), dell'articolo 9 della legge 1 marzo 1986, n. 64" -/
theorem v2_089G0148_art_6__para_2_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0148#art_8__para_12: rinvio_abrogato, "articolo 7 della legge 1 marzo 1986, n. 64" -/
theorem v2_089G0148_art_8__para_12_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0168#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 5 giugno 1976, n. 1076" -/
theorem v2_089G0168_art_1__para_1_rinvio : (esitoAl ⟨20060221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0170#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_089G0170_art_2__para_1_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0199#art_5__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 18 maggio 1982, n. 322" -/
theorem v2_089G0199_art_5__para_4_rinvio : (esitoAl ⟨19920127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0202#art_6__para_4: rinvio_abrogato, "articolo 65 del decreto del presidente della repubblica 11 luglio 1980, n. 382" -/
theorem v2_089G0202_art_6__para_4_rinvio : (esitoAl ⟨0, [⟨6500, 19970515, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 089G0265#art_1__para_2: rinvio_abrogato, "primo comma dell'articolo 3 del decreto del Presidente della Repubblica 11 settembre 1950," -/
theorem v2_089G0265_art_1__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0282#art_3__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 17 gennaio 1959, n. 2" -/
theorem v2_089G0282_art_3__para_1_rinvio : (esitoAl ⟨19770808, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0288#art_8__para_5: rinvio_abrogato, "art. 1, comma 9, del decreto legge 30 giugno 1982, n. 389" -/
theorem v2_089G0288_art_8__para_5_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_2__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_089G0301_art_2__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_3__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_089G0301_art_3__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_4__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_089G0301_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_4__para_3: rinvio_abrogato, "articolo 2-octies della legge 31 maggio 1965, n. 575" -/
theorem v2_089G0301_art_4__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_5__para_1: rinvio_abrogato, "sesto comma dell'articolo 3- bis della legge 31 maggio 1965, n. 575" -/
theorem v2_089G0301_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_5__para_2: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_089G0301_art_5__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_6__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_089G0301_art_6__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0301#art_7__para_1: rinvio_abrogato, "articoli 2-sexies" -/
theorem v2_089G0301_art_7__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0350#art_4__para_2: rinvio_abrogato, "legge 31 marzo 1980, n. 139" -/
theorem v2_089G0350_art_4__para_2_rinvio : (esitoAl ⟨20040220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0350#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 maggio 1982, n. 322" -/
theorem v2_089G0350_art_5__para_1_rinvio : (esitoAl ⟨19920127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0367#art_3__para_1: rinvio_abrogato, "art. 19 della legge 2 aprile 1968, n. 482" -/
theorem v2_089G0367_art_3__para_1_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0398#art_6-bis__para_8: rinvio_abrogato, "articolo 13 della legge 31 dicembre 1996, n. 675" -/
theorem v2_089G0398_art_6_bis__para_8_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0398#art_7__para_2: rinvio_abrogato, "articoli 22 e 24 della legge 31 dicembre 1996, n. 675" -/
theorem v2_089G0398_art_7__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0416#art_6__para_11: rinvio_abrogato, "articolo 7 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_089G0416_art_6__para_11_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0420#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 ottobre 1976, n. 967" -/
theorem v2_089G0420_art_1__para_1_rinvio : (esitoAl ⟨20010820, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0475#art_4__para_1: rinvio_abrogato, "articolo 11 della legge 5 agosto 1978, n. 468" -/
theorem v2_089G0475_art_4__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0480#art_9__para_3: rinvio_abrogato, "art. 65 del decreto del Presidente della Repubblica 11 luglio 1980, n. 382" -/
theorem v2_089G0480_art_9__para_3_rinvio : (esitoAl ⟨0, [⟨6500, 19970515, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 090G0035#art_21__para_1: rinvio_abrogato, "art. 4 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_090G0035_art_21__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0035#art_2__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0035_art_2__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0120#art_5__para_1: rinvio_abrogato, "art. 19, comma 14, della legge 11 marzo 1988, n. 67" -/
theorem v2_090G0120_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨1900, 0, [(1400, 20011228)]⟩]⟩ ⟨0, 1900, 1400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 090G0120#art_7__para_1: rinvio_abrogato, "art. 19, comma 14, della legge 11 marzo 1988, n. 67" -/
theorem v2_090G0120_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨1900, 0, [(1400, 20011228)]⟩]⟩ ⟨0, 1900, 1400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 090G0139#art_2__para_1: rinvio_abrogato, "art. 11- ter della legge 5 agosto 1978, n. 468" -/
theorem v2_090G0139_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0142#art_12__para_4: rinvio_abrogato, "articoli 4" -/
theorem v2_090G0142_art_12__para_4_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0147#art_20__para_2: rinvio_abrogato, "art. 14 della legge 28 settembre 1942, n. 1140" -/
theorem v2_090G0147_art_20__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0151#art_2__para_1: rinvio_abrogato, "art. 3 della legge 4 novembre 1965, n. 1213" -/
theorem v2_090G0151_art_2__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0163#art_1__para_1: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0163_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0163#art_5__para_2: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0163_art_5__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0255#art_7__para_3: rinvio_abrogato, "articolo 11- ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_090G0255_art_7__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0276#art_7__para_1: rinvio_abrogato, "art. 4 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_090G0276_art_7__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0278#art_15__para_1: rinvio_abrogato, "art. 4 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_090G0278_art_15__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0291#art_3__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1987, n. 490" -/
theorem v2_090G0291_art_3__para_3_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0291#art_4__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1987, n. 490" -/
theorem v2_090G0291_art_4__para_3_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0291#art_7__para_1: rinvio_abrogato, "articolo 13, comma 1, del decreto del Presidente della Repubblica 24 aprile 1982, n. 335" -/
theorem v2_090G0291_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 19950512, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 090G0291#art_7__para_2: rinvio_abrogato, "articolo 1, primo comma, della legge 28 marzo 1968, n. 397" -/
theorem v2_090G0291_art_7__para_2_rinvio : (esitoAl ⟨19950512, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0315#art_22__para_4: rinvio_abrogato, "legge 30 marzo 1971, n. 118" -/
theorem v2_090G0315_art_22__para_4_rinvio : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0315#art_2__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0315_art_2__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0315#art_54__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 13 febbraio 1964, n. 185" -/
theorem v2_090G0315_art_54__para_6_rinvio : (esitoAl ⟨19950317, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0315#art_56__para_1: rinvio_abrogato, "articolo 4 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_090G0315_art_56__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0315#art_61__para_13: rinvio_abrogato, "articoli 4" -/
theorem v2_090G0315_art_61__para_13_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0315#art_72__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0315_art_72__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0315#art_90__para_4: rinvio_abrogato, "legge 30 marzo 1971, n. 118" -/
theorem v2_090G0315_art_90__para_4_rinvio : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0324#art_11__para_1: rinvio_abrogato, "legge 24 luglio 1985, n. 410" -/
theorem v2_090G0324_art_11__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0324#art_12__para_2: rinvio_abrogato, "primo comma dell'articolo 1 della legge 28 marzo 1968, n. 397" -/
theorem v2_090G0324_art_12__para_2_rinvio : (esitoAl ⟨19950512, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0348#art_17__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 26 ottobre 1972, n. 639" -/
theorem v2_090G0348_art_17__para_2_rinvio : (esitoAl ⟨19931115, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0353#art_6__para_3: rinvio_abrogato, "art. 10 del decreto del Presidente della Repubblica n. 322/82" -/
theorem v2_090G0353_art_6__para_3_rinvio : (esitoAl ⟨19920127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0353#art_7__para_2: rinvio_abrogato, "art. 17 del decreto del Presidente della Repubblica n. 162 del 12 febbraio 1965" -/
theorem v2_090G0353_art_7__para_2_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0360#art_4__para_3: rinvio_abrogato, "legge 29 luglio 1981, n. 394" -/
theorem v2_090G0360_art_4__para_3_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0363#art_124__para_3: rinvio_abrogato, "art. 1, secondo comma, lettera b), della legge 18 aprile 1962, n. 230" -/
theorem v2_090G0363_art_124__para_3_rinvio : (esitoAl ⟨20010906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0363#art_129__para_3: rinvio_abrogato, "art. 1, commi 1" -/
theorem v2_090G0363_art_129__para_3_rinvio : (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0363#art_70__para_6: rinvio_abrogato, "articolo 2, lettere c)" -/
theorem v2_090G0363_art_70__para_6_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0366#art_28__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0366_art_28__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0366#art_7__para_5: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0366_art_7__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0371#art_1__para_1: rinvio_abrogato, "legge 1 dicembre 1977, n. 907" -/
theorem v2_090G0371_art_1__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0371#art_1__para_2: rinvio_abrogato, "legge 1 dicembre 1977, n. 907" -/
theorem v2_090G0371_art_1__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0400#art_10__para_1: rinvio_abrogato, "articolo 24, sesto comma, del decreto del Presidente della Repubblica 25 giugno 1983, n. 3" -/
theorem v2_090G0400_art_10__para_1_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0421#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_090G0421_art_5__para_1_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0438#art_1__para_3: rinvio_abrogato, "articoli 3" -/
theorem v2_090G0438_art_1__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0446#art_4__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_090G0446_art_4__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0449#art_22__para_2: rinvio_abrogato, "regio decreto 12 febbraio 1940, n. 740" -/
theorem v2_090G0449_art_22__para_2_rinvio : (esitoAl ⟨19750526, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20170413, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20170413, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 090G0458#art_8__para_2: rinvio_abrogato, "legge 19 gennaio 1955, n. 25" -/
theorem v2_090G0458_art_8__para_2_rinvio : (esitoAl ⟨20110914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0013#art_68__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 24 maggio 1988, n. 217" -/
theorem v2_091G0013_art_68__para_2_rinvio : (esitoAl ⟨19920127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_15__para_1: rinvio_abrogato, "articolo 4 della legge 9 dicembre 1986, n. 896" -/
theorem v2_091G0014_art_15__para_1_rinvio : (esitoAl ⟨20100211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_18__para_2: rinvio_abrogato, "legge 1 marzo 1986, n. 64" -/
theorem v2_091G0014_art_18__para_2_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_21__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 18 marzo 1965, n. 342" -/
theorem v2_091G0014_art_21__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_21__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 25 febbraio 1963, n. 138" -/
theorem v2_091G0014_art_21__para_5_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_21__para_6: rinvio_abrogato, "articolo 3 della legge 1 luglio 1966, n. 509" -/
theorem v2_091G0014_art_21__para_6_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_22__para_7: rinvio_abrogato, "articoli 2" -/
theorem v2_091G0014_art_22__para_7_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_24__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 marzo 1965, n. 342" -/
theorem v2_091G0014_art_24__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_25__para_1: rinvio_abrogato, "legge 27 novembre 1982, n. 873" -/
theorem v2_091G0014_art_25__para_1_rinvio : (esitoAl ⟨19930830, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0014#art_31__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 10 settembre 1982, n. 784" -/
theorem v2_091G0014_art_31__para_2_rinvio : (esitoAl ⟨20120628, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20000818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0015#art_14__para_2: rinvio_abrogato, "articolo 5 della legge 27 giugno 1964, n. 452" -/
theorem v2_091G0015_art_14__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0015#art_15__para_1: rinvio_abrogato, "articolo 9, comma 13, della legge 1 marzo 1986, n. 64" -/
theorem v2_091G0015_art_15__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0019#art_4__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 17 maggio 1978, n. 509" -/
theorem v2_091G0019_art_4__para_1_rinvio : (esitoAl ⟨20010820, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0045#art_2__para_8: rinvio_abrogato, "art. 1, secondo comma, della legge 18 aprile 1962, n. 230" -/
theorem v2_091G0045_art_2__para_8_rinvio : (esitoAl ⟨20010906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0045#art_3__para_1: rinvio_abrogato, "5 del decreto del Presidente della Repubblica 26 luglio 1976, n. 752" -/
theorem v2_091G0045_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨500, 19970909, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0103#art_22__para_1: rinvio_abrogato, "legge 21 marzo 1958, n. 253" -/
theorem v2_091G0103_art_22__para_1_rinvio : (esitoAl ⟨19890203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0103#art_23__para_1: rinvio_abrogato, "legge 21 marzo 1958, n. 253" -/
theorem v2_091G0103_art_23__para_1_rinvio : (esitoAl ⟨19890203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0129#art_8__para_3: rinvio_abrogato, "primo comma dell'articolo 44 del decreto del Presidente della Repubblica 26 ottobre 1972, " -/
theorem v2_091G0129_art_8__para_3_rinvio : (esitoAl ⟨0, [⟨4400, 19971218, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0189#art_10__para_2: rinvio_abrogato, "articolo 24 del decreto legislativo 20 novembre 1990, n. 356" -/
theorem v2_091G0189_art_10__para_2_rinvio : (esitoAl ⟨0, [⟨2400, 19930901, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0221#art_2__para_1: rinvio_abrogato, "comma 16 dell'art. 10-sexies della legge 31 maggio 1965, n. 575" -/
theorem v2_091G0221_art_2__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0235#art_1__para_1: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0235_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0235#art_4__para_1: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0235_art_4__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0254#art_12__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 8 marzo 1983, n. 73" -/
theorem v2_091G0254_art_12__para_3_rinvio : (esitoAl ⟨19961023, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0261#art_5__para_3: rinvio_abrogato, "articolo 1, commi 1" -/
theorem v2_091G0261_art_5__para_3_rinvio : (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0288#art_6__para_1: rinvio_abrogato, "art. 4 della legge n. 183/1989" -/
theorem v2_091G0288_art_6__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0288#art_6__para_2: rinvio_abrogato, "art. 4 della legge n. 183/1989" -/
theorem v2_091G0288_art_6__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0288#art_8__para_2: rinvio_abrogato, "art. 4 della legge n. 183/1989" -/
theorem v2_091G0288_art_8__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0288#art_9__para_4: rinvio_abrogato, "art. 2 della legge 11 marzo 1988, n. 67" -/
theorem v2_091G0288_art_9__para_4_rinvio : (esitoAl ⟨0, [⟨200, 19880823, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0291#art_17__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 26 ottobre 1972, n. 639" -/
theorem v2_091G0291_art_17__para_3_rinvio : (esitoAl ⟨19931115, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0317#art_24__para_11: rinvio_abrogato, "decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_091G0317_art_24__para_11_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0317#art_26__para_1: rinvio_abrogato, "legge 19 ottobre 1956, n. 1224" -/
theorem v2_091G0317_art_26__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0320#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 giugno 1959, n. 420" -/
theorem v2_091G0320_art_1__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0320#art_2__para_1: rinvio_abrogato, "art. 4 della legge 18 marzo 1988, n. 111" -/
theorem v2_091G0320_art_2__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0324#art_2__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 8 febbraio 1954, n. 320" -/
theorem v2_091G0324_art_2__para_6_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0328#art_1__para_5: rinvio_abrogato, "legge 5 dicembre 1985, n. 730, nonche' l'articolo 5, sesto comma" -/
theorem v2_091G0328_art_1__para_5_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0334#art_1__para_1: rinvio_abrogato, "art. 2-sexies della legge 31 maggio 1965, n. 575" -/
theorem v2_091G0334_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0334#art_2__para_1: rinvio_abrogato, "comma 1 dell'art. 2-octies della legge 31 maggio 1965, n. 575" -/
theorem v2_091G0334_art_2__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0334#art_3__para_3: rinvio_abrogato, "comma 3 dell'art. 2-septies della legge 31 maggio 1965, n. 575" -/
theorem v2_091G0334_art_3__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0334#art_4__para_1: rinvio_abrogato, "comma 5 dell'art. 2-octies della legge 31 maggio 1965, n. 575" -/
theorem v2_091G0334_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0334#art_5__para_1: rinvio_abrogato, "commi 3" -/
theorem v2_091G0334_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0364#art_1__para_2: rinvio_abrogato, "art. 3 della legge 31 marzo 1976, n. 124" -/
theorem v2_091G0364_art_1__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0364#art_8__para_1: rinvio_abrogato, "legge 31 marzo 1976, n. 124" -/
theorem v2_091G0364_art_8__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0368#art_24__para_1: rinvio_abrogato, "art. 380 del decreto del Presidente della Repubblica 10 gennaio 1957, n. 3" -/
theorem v2_091G0368_art_24__para_1_rinvio : (esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0368#art_8__para_13: rinvio_abrogato, "art. 380 del decreto del Presidente della Repubblica 10 gennaio 1957, n. 3" -/
theorem v2_091G0368_art_8__para_13_rinvio : (esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0368#art_8__para_14: rinvio_abrogato, "decreto del Presidente della Repubblica n. 718 del 30 novembre 1979" -/
theorem v2_091G0368_art_8__para_14_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0368#art_8__para_17: rinvio_abrogato, "decreto del Presidente della Repubblica n. 718 del 30 novembre 1979" -/
theorem v2_091G0368_art_8__para_17_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0368#art_8__para_20: rinvio_abrogato, "decreto del Presidente della Repubblica n. 718 del 30 novembre 1979" -/
theorem v2_091G0368_art_8__para_20_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0368#art_8__para_21: rinvio_abrogato, "decreto del Presidente della Repubblica n. 718 del 30 novembre 1979" -/
theorem v2_091G0368_art_8__para_21_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0368#art_8__para_5: rinvio_abrogato, "art. 69 del decreto del Presidente della Repubblica 11 luglio 1980, n. 382" -/
theorem v2_091G0368_art_8__para_5_rinvio : (esitoAl ⟨0, [⟨6900, 19990430, []⟩]⟩ ⟨0, 6900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0370#art_1__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0370_art_1__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0370#art_2__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0370_art_2__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0370#art_5__para_2: rinvio_abrogato, "legge 19 gennaio 1955, n. 25" -/
theorem v2_091G0370_art_5__para_2_rinvio : (esitoAl ⟨20110914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0373#art_11__para_2: rinvio_abrogato, "articolo 12, quarto comma, della legge 24 aprile 1980, n. 146" -/
theorem v2_091G0373_art_11__para_2_rinvio : (esitoAl ⟨0, [⟨1200, 20080625, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0373#art_12__para_13: rinvio_abrogato, "terzo comma dell'articolo 11 della legge 24 aprile 1980, n. 146" -/
theorem v2_091G0373_art_12__para_13_rinvio : (esitoAl ⟨0, [⟨1100, 20080625, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 091G0401#art_3__para_3: rinvio_abrogato, "art. 9 del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_091G0401_art_3__para_3_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0401#art_5__para_1: rinvio_abrogato, "art. 9, quinto comma, del decreto del Presidente della Repubblica 9 novembre 1976, n. 902" -/
theorem v2_091G0401_art_5__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0409#art_19__para_8: rinvio_abrogato, "pubblici ufficiali di cui alla legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0409_art_19__para_8_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0433#art_1__para_2: rinvio_abrogato, "comma 2 dell'art. 1 della legge 15 ottobre 1990, n. 295" -/
theorem v2_091G0433_art_1__para_2_rinvio : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0433#art_2__para_1: rinvio_abrogato, "legge 15 ottobre 1990, n. 295" -/
theorem v2_091G0433_art_2__para_1_rinvio : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0433#art_6__para_1: rinvio_abrogato, "art. 1, comma 8, della legge 15 ottobre 1990, n. 295" -/
theorem v2_091G0433_art_6__para_1_rinvio : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0433#art_6__para_2: rinvio_abrogato, "art. 1, comma 8, della legge 15 ottobre 1990, n. 295" -/
theorem v2_091G0433_art_6__para_2_rinvio : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0433#art_9__para_1: rinvio_abrogato, "art. 2 della legge 15 ottobre 1990, n. 295" -/
theorem v2_091G0433_art_9__para_1_rinvio : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0453#art_3__para_1: rinvio_abrogato, "articolo 6 della legge 3 giugno 1981, n. 308" -/
theorem v2_091G0453_art_3__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0454#art_1__para_1: rinvio_abrogato, "art. 3 della legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0454_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0454#art_3__para_2: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0454_art_3__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0460#art_27__para_2: rinvio_abrogato, "imposta unica sui giuochi di cui alla legge 22 dicembre 1951, n. 1379" -/
theorem v2_091G0460_art_27__para_2_rinvio : (esitoAl ⟨19981223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0004#art_4__para_3: rinvio_abrogato, "articolo 14 del regio decreto 4 maggio 1925, n. 653" -/
theorem v2_092G0004_art_4__para_3_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0018#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 20 marzo 1986, n. 189" -/
theorem v2_092G0018_art_1__para_1_rinvio : (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0019#art_5__para_2: rinvio_abrogato, "comma 6 dell'art. 1 della legge 10 aprile 1991, n. 137" -/
theorem v2_092G0019_art_5__para_2_rinvio : (esitoAl ⟨20080225, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0019#art_5__para_3: rinvio_abrogato, "legge 10 aprile 1991, n. 137" -/
theorem v2_092G0019_art_5__para_3_rinvio : (esitoAl ⟨20080225, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0025#art_1__para_1: rinvio_abrogato, "articolo 3 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_092G0025_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0026#art_14__para_2: rinvio_abrogato, "legge 30 marzo 1971, n. 118" -/
theorem v2_092G0026_art_14__para_2_rinvio : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0026#art_6__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 15 giugno 1959, n. 393" -/
theorem v2_092G0026_art_6__para_2_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0050#art_4__para_2: rinvio_abrogato, "quarto comma dell'articolo 7 del decreto del Presidente della Repubblica 3 dicembre 1975, " -/
theorem v2_092G0050_art_4__para_2_rinvio : (esitoAl ⟨0, [⟨700, 20001229, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 092G0081#art_18__para_1: rinvio_abrogato, "legge 5 aprile 1969, n. 119" -/
theorem v2_092G0081_art_18__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0082#art_19__para_1: rinvio_abrogato, "regio decreto 12 febbraio 1911, n. 278" -/
theorem v2_092G0082_art_19__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0099#art_16__para_2: rinvio_abrogato, "art. 3 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_092G0099_art_16__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0099#art_16__para_6: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_092G0099_art_16__para_6_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0099#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 15 giugno 1959, n. 393" -/
theorem v2_092G0099_art_2__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0102#art_1__para_1: rinvio_abrogato, "art. 1 del decreto del Presidente della Repubblica 23 agosto 1982, n. 871" -/
theorem v2_092G0102_art_1__para_1_rinvio : (esitoAl ⟨20100125, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0102#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 23 agosto 1982, n. 871" -/
theorem v2_092G0102_art_2__para_1_rinvio : (esitoAl ⟨20100125, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0108#art_24__para_1: rinvio_abrogato, "legge 30 marzo 1971, n. 118" -/
theorem v2_092G0108_art_24__para_1_rinvio : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0108#art_28__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 27 aprile 1978, n. 384" -/
theorem v2_092G0108_art_28__para_2_rinvio : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0118#art_5__para_2: rinvio_abrogato, "legge 18 ottobre 1977, n. 791" -/
theorem v2_092G0118_art_5__para_2_rinvio : (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0119#art_1__para_2: rinvio_abrogato, "art. 3, comma 2, lettera c), della legge 2 gennaio 1991, n. 1" -/
theorem v2_092G0119_art_1__para_2_rinvio : (esitoAl ⟨19980224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 19930901, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 092G0119#art_8__para_1: rinvio_abrogato, "articoli 9" -/
theorem v2_092G0119_art_8__para_1_rinvio : (esitoAl ⟨0, [⟨900, 19930901, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 19930901, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1100, 19930901, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 092G0139#art_12__para_4: rinvio_abrogato, "legge 748/84" -/
theorem v2_092G0139_art_12__para_4_rinvio : (esitoAl ⟨20060429, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0141#art_4__para_10: rinvio_abrogato, "articolo 8 del decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_092G0141_art_4__para_10_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0148#art_13__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 maggio 1982, n. 322" -/
theorem v2_092G0148_art_13__para_1_rinvio : (esitoAl ⟨19920127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0189#art_1__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_092G0189_art_1__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_11__para_3: rinvio_abrogato, "testo unico delle norme sulla circolazione" -/
theorem v2_092G0209_art_11__para_3_rinvio : (esitoAl ⟨20070206, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_11__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica n. 393 del 1959" -/
theorem v2_092G0209_art_11__para_4_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_11__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica n. 393 del 1959" -/
theorem v2_092G0209_art_11__para_5_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_11__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica n. 393 del 1959" -/
theorem v2_092G0209_art_11__para_6_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_11__para_7: rinvio_abrogato, "decreto del Presidente della Repubblica n. 393 del 1959" -/
theorem v2_092G0209_art_11__para_7_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_28__para_1: rinvio_abrogato, "articolo 4 della legge 24 dicembre 1969, n. 990" -/
theorem v2_092G0209_art_28__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_29__para_1: rinvio_abrogato, "articolo 1 della legge 24 dicembre 1969, n. 990" -/
theorem v2_092G0209_art_29__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_31__para_1: rinvio_abrogato, "secondo comma dell'articolo 19 della legge 24 dicembre 1969, n. 990" -/
theorem v2_092G0209_art_31__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0209#art_48__para_1: rinvio_abrogato, "articolo 26, comma 2, della legge 30 aprile 1976, n. 397" -/
theorem v2_092G0209_art_48__para_1_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0217#art_4__para_1: rinvio_abrogato, "articoli 45" -/
theorem v2_092G0217_art_4__para_1_rinvio : (esitoAl ⟨20070206, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070206, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_14__para_1: rinvio_abrogato, "art. 32 della legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_14__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_15__para_1: rinvio_abrogato, "articoli 31" -/
theorem v2_092G0228_art_15__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_15__para_7: rinvio_abrogato, "art. 52 della legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_15__para_7_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_1__para_1: rinvio_abrogato, "art. 31 della legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_1__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_1__para_4: rinvio_abrogato, "legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_1__para_4_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_1__para_5: rinvio_abrogato, "legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_1__para_5_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_2__para_1: rinvio_abrogato, "art. 31 della legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_2__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_3__para_1: rinvio_abrogato, "art. 31 della legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_3__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_9__para_1: rinvio_abrogato, "art. 31 della legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_9__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_9__para_2: rinvio_abrogato, "art. 52 della legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_9__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0228#art_9__para_3: rinvio_abrogato, "legge 4 novembre 1965, n. 1213" -/
theorem v2_092G0228_art_9__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0295#art_8__para_1: rinvio_abrogato, "legge 29 maggio 1974, n. 256" -/
theorem v2_092G0295_art_8__para_1_rinvio : (esitoAl ⟨19980716, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0296#art_1__para_1: rinvio_abrogato, "art. 1 del regio decreto 12 maggio 1930, n. 674" -/
theorem v2_092G0296_art_1__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19981223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0296#art_2__para_1: rinvio_abrogato, "secondo comma dell'art. 147 del regio decreto 8 maggio 1933, n. 841" -/
theorem v2_092G0296_art_2__para_1_rinvio : (esitoAl ⟨19981223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0297#art_1__para_2: rinvio_abrogato, "regio decreto-legge 10 luglio 1924, n. 1100" -/
theorem v2_092G0297_art_1__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0301#art_4__para_1: rinvio_abrogato, "art. 12, comma 4, lettera c), della legge 18 maggio 1989, n. 183" -/
theorem v2_092G0301_art_4__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0306#art_120__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_092G0306_art_120__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0306#art_169__para_6: rinvio_abrogato, "art. 38 del decreto del Presidente della Repubblica 8 febbraio 1954, n. 320" -/
theorem v2_092G0306_art_169__para_6_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0306#art_175__para_14: rinvio_abrogato, "legge 28 marzo 1991, n. 112" -/
theorem v2_092G0306_art_175__para_14_rinvio : (esitoAl ⟨19980331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0322#art_6__para_1: rinvio_abrogato, "commi secondo" -/
theorem v2_092G0322_art_6__para_1_rinvio : (esitoAl ⟨19971204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19971204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19971204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0325#art_1__para_1: rinvio_abrogato, "art. 10- bis, comma 4, del decreto del Presidente della Repubblica 15 giugno 1959, n. 393" -/
theorem v2_092G0325_art_1__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070206, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0328#art_2__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_092G0328_art_2__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0347#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_092G0347_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0353#art_26__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 28 giugno 1955, n. 1538" -/
theorem v2_092G0353_art_26__para_5_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0360#art_3__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica n. 1496 del 1970" -/
theorem v2_092G0360_art_3__para_3_rinvio : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0362#art_4__para_1: rinvio_abrogato, "articoli 3" -/
theorem v2_092G0362_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0362#art_4__para_3: rinvio_abrogato, "art. 10-sexies della legge 31 maggio 1965, n. 575" -/
theorem v2_092G0362_art_4__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0365#art_5__para_1: rinvio_abrogato, "art. 9 della legge n. 942 del 27 dicembre 1973" -/
theorem v2_092G0365_art_5__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0411#art_2__para_1: rinvio_abrogato, "decreto legislativo 19 dicembre 1991, n. 406" -/
theorem v2_092G0411_art_2__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0415#art_4__para_2: rinvio_abrogato, "art. 5, comma 1, della legge 29 luglio 1991, n. 237" -/
theorem v2_092G0415_art_4__para_2_rinvio : (esitoAl ⟨19951228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0431#art_7__para_2: rinvio_abrogato, "comma 7 dell'art. 69- ter del decreto del Presidente della Repubblica 15 giugno 1959, n. 3" -/
theorem v2_092G0431_art_7__para_2_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0444#art_1__para_1: rinvio_abrogato, "art. 5, comma 4, della legge 14 ottobre 1991, n. 336" -/
theorem v2_092G0444_art_1__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0447#art_67__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 30 giugno 1959, n.420" -/
theorem v2_092G0447_art_67__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0467#art_6__para_1: rinvio_abrogato, "art. 9 della legge 27 dicembre 1973, n. 942" -/
theorem v2_092G0467_art_6__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0480#art_106__para_4: rinvio_abrogato, "secondo comma dell'articolo 120 del decreto del Presidente della Repubblica 29 aprile 1976" -/
theorem v2_092G0480_art_106__para_4_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0480#art_56__para_2: rinvio_abrogato, "articolo 3 della legge 23 dicembre 1970, n. 1094" -/
theorem v2_092G0480_art_56__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0480#art_75__para_8: rinvio_abrogato, "articoli 165 e seguenti del decreto del Presidente della Repubblica 29 dicembre 1973, n. 1" -/
theorem v2_092G0480_art_75__para_8_rinvio : (esitoAl ⟨0, [⟨16500, 20100315, []⟩]⟩ ⟨0, 16500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 092G0481#art_8__para_1: rinvio_abrogato, "articolo 120 del decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_092G0481_art_8__para_1_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0486#art_6__para_3: rinvio_abrogato, "articolo 3 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_092G0486_art_6__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_092G0514_art_1__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_2__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_092G0514_art_2__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_2__para_2: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_092G0514_art_2__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_3__para_1: rinvio_abrogato, "art. 12 del regio decreto-legge 24 luglio 1936, n. 1548" -/
theorem v2_092G0514_art_3__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_3__para_7: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_092G0514_art_3__para_7_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_4__para_1: rinvio_abrogato, "art. 12 del regio decreto-legge 24 luglio 1936, n. 1548" -/
theorem v2_092G0514_art_4__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_5__para_1: rinvio_abrogato, "art. 4 del regio decreto 22 aprile 1940, n. 531" -/
theorem v2_092G0514_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨400, 19940418, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 092G0514#art_5__para_3: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_092G0514_art_5__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0514#art_7__para_1: rinvio_abrogato, "art. 11 del regio decreto-legge 24 luglio 1936, n. 1548" -/
theorem v2_092G0514_art_7__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0528#art_3__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 8 febbraio 1954, n. 320" -/
theorem v2_092G0528_art_3__para_3_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0545#art_4__para_4: rinvio_abrogato, "articolo 1, comma 5, della legge 10 marzo 1987, n. 100" -/
theorem v2_092G0545_art_4__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0549#art_12-bis__para_3: rinvio_abrogato, "articolo 2, comma 7, del decreto legislativo 30 giugno 1993, n. 266" -/
theorem v2_092G0549_art_12_bis__para_3_rinvio : (esitoAl ⟨0, [⟨200, 20001207, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 092G0549#art_12-bis__para_8: rinvio_abrogato, "articolo 2, comma 7, del decreto legislativo 30 giugno 1993, n. 266" -/
theorem v2_092G0549_art_12_bis__para_8_rinvio : (esitoAl ⟨0, [⟨200, 20001207, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 092G0549#art_12__para_2: rinvio_abrogato, "art. 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_092G0549_art_12__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0551#art_23__para_4: rinvio_abrogato, "articolo 25 della legge 24 luglio 1961, n. 729" -/
theorem v2_092G0551_art_23__para_4_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0551#art_34__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_092G0551_art_34__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0551#art_8__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_092G0551_art_8__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0564#art_14__para_2: rinvio_abrogato, "art. 59 del decreto del Presidente della Repubblica 15 giugno 1959, n. 393" -/
theorem v2_092G0564_art_14__para_2_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0001#art_5__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_093G0001_art_5__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0006#art_36__para_2: rinvio_abrogato, "art. 49 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_093G0006_art_36__para_2_rinvio : (esitoAl ⟨0, [⟨4900, 20010326, []⟩]⟩ ⟨0, 4900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 093G0074#art_14__para_2: rinvio_abrogato, "art. 16, comma 2, della legge n. 166/1992" -/
theorem v2_093G0074_art_14__para_2_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_1__para_1: rinvio_abrogato, "legge 17 febbraio 1992, n. 166" -/
theorem v2_093G0074_art_1__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_1__para_2: rinvio_abrogato, "art. 5, lettera c), della legge n. 166/1992" -/
theorem v2_093G0074_art_1__para_2_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_1__para_3: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0074_art_1__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_1__para_4: rinvio_abrogato, "n. 177, lettera b), della tariffa" -/
theorem v2_093G0074_art_1__para_4_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_2__para_1: rinvio_abrogato, "art. 5, comma 3, della legge 17 febbraio 1992, n. 166" -/
theorem v2_093G0074_art_2__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_4__para_1: rinvio_abrogato, "lettera e) dell'art. 5 della legge 17 febbraio 1992, n. 166" -/
theorem v2_093G0074_art_4__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_5__para_3: rinvio_abrogato, "art. 16, comma 2, della legge n. 166/1992" -/
theorem v2_093G0074_art_5__para_3_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_7__para_2: rinvio_abrogato, "legge n. 166/1992" -/
theorem v2_093G0074_art_7__para_2_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_8__para_1: rinvio_abrogato, "art. 7 della legge n. 166/1992" -/
theorem v2_093G0074_art_8__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0074#art_9__para_1: rinvio_abrogato, "art. 7, commi 2" -/
theorem v2_093G0074_art_9__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0080#art_4__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_093G0080_art_4__para_2_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0102#art_11__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 8 giugno 1982, n. 524" -/
theorem v2_093G0102_art_11__para_3_rinvio : (esitoAl ⟨19960814, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0102#art_1__para_1: rinvio_abrogato, "legge 1° giugno 1939, n. 1089" -/
theorem v2_093G0102_art_1__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0102#art_2__para_1: rinvio_abrogato, "legge n. 1089/1939" -/
theorem v2_093G0102_art_2__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0102#art_2__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 8 giugno 1982, n. 524" -/
theorem v2_093G0102_art_2__para_6_rinvio : (esitoAl ⟨19960814, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0109#art_1__para_2: rinvio_abrogato, "art. 9, comma 9, della legge 18 maggio 1989, n. 183" -/
theorem v2_093G0109_art_1__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0153#art_5__para_4: rinvio_abrogato, "decreto-legge 5 maggio 1957, n. 271" -/
theorem v2_093G0153_art_5__para_4_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0160#art_5__para_2: rinvio_abrogato, "art. 10, comma 3, della legge 31 maggio 1965, n. 575" -/
theorem v2_093G0160_art_5__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0160#art_6__para_2: rinvio_abrogato, "art. 9 della legge 4 giugno 1985, n. 281" -/
theorem v2_093G0160_art_6__para_2_rinvio : (esitoAl ⟨0, [⟨900, 19930901, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 093G0170#art_6__para_7: rinvio_abrogato, "regio decreto 18 giugno 1931, n. 778" -/
theorem v2_093G0170_art_6__para_7_rinvio : (esitoAl ⟨20021114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0188#art_4__para_1: rinvio_abrogato, "art. 9 della legge 27 dicembre 1973, n. 942" -/
theorem v2_093G0188_art_4__para_1_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0199#art_1__para_1: rinvio_abrogato, "13 dell'art. 11 della legge 30 dicembre 1991, n. 413" -/
theorem v2_093G0199_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 0, [(1300, 20150924)]⟩]⟩ ⟨0, 1100, 1300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 093G0199#art_2__para_1: rinvio_abrogato, "13 dell'art. 11 della legge 30 dicembre 1991, n. 413" -/
theorem v2_093G0199_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 0, [(1300, 20150924)]⟩]⟩ ⟨0, 1100, 1300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 093G0231#art_19__para_1: rinvio_abrogato, "legge 5 aprile 1969, n. 119" -/
theorem v2_093G0231_art_19__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0234#art_10__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0234_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0234#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_093G0234_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0305#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 26 ottobre 1972, n. 639" -/
theorem v2_093G0305_art_2__para_1_rinvio : (esitoAl ⟨19931115, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0316#art_29__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_093G0316_art_29__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0336#art_2__para_3: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0336_art_2__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0342#art_3__para_4: rinvio_abrogato, "art. 1 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_093G0342_art_3__para_4_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0353#art_10__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0353_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0353#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_093G0353_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0353#art_9__para_2: rinvio_abrogato, "art. 7 del decreto del Presidente della Repubblica 24 aprile 1982, n. 340" -/
theorem v2_093G0353_art_9__para_2_rinvio : (esitoAl ⟨20010907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0366#art_2__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0366_art_2__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0366#art_8__para_5: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0366_art_8__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0367#art_30__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_093G0367_art_30__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0390#art_2__para_5: rinvio_abrogato, "regio decreto 25 maggio 1895, n. 350" -/
theorem v2_093G0390_art_2__para_5_rinvio : (esitoAl ⟨19991221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0410#art_18__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_093G0410_art_18__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0410#art_21__para_2: rinvio_abrogato, "articolo 5 del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_093G0410_art_21__para_2_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0412#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 10 febbraio 1984, n. 21" -/
theorem v2_093G0412_art_2__para_1_rinvio : (esitoAl ⟨20260108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0417#art_66__para_6: rinvio_abrogato, "regio decreto 30 dicembre 1923, n. 3278" -/
theorem v2_093G0417_art_66__para_6_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0417#art_67__para_7: rinvio_abrogato, "articolo 11 del regio decreto-legge 24 luglio 1936, n. 1548" -/
theorem v2_093G0417_art_67__para_7_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0417#art_67__para_8: rinvio_abrogato, "articolo 28, comma 2, del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_093G0417_art_67__para_8_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0440#art_8__para_2: rinvio_abrogato, "art. 30, comma 1, della legge 30 gennaio 1968, n. 46" -/
theorem v2_093G0440_art_8__para_2_rinvio : (esitoAl ⟨19990522, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0440#art_8__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 30 dicembre 1970, n. 1496" -/
theorem v2_093G0440_art_8__para_4_rinvio : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0440#art_9__para_1: rinvio_abrogato, "art. 30 della legge 30 gennaio 1968, n. 46" -/
theorem v2_093G0440_art_9__para_1_rinvio : (esitoAl ⟨19990522, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0445#art_5__para_2: rinvio_abrogato, "articolo 8 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_093G0445_art_5__para_2_rinvio : (esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 093G0466#art_1__para_1: rinvio_abrogato, "art. 11, comma 3, del decreto legislativo 27 gennaio 1992, n. 133" -/
theorem v2_093G0466_art_1__para_1_rinvio : (esitoAl ⟨19990511, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0472#art_11__para_1: rinvio_abrogato, "legge 14 febbraio 1963, n. 60" -/
theorem v2_093G0472_art_11__para_1_rinvio : (esitoAl ⟨19770808, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0472#art_12__para_1: rinvio_abrogato, "articolo 12, comma 4, della legge 18 maggio 1989, n. 183" -/
theorem v2_093G0472_art_12__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0551#art_19__para_1: rinvio_abrogato, "art. 11 della legge 5 agosto 1978, n. 468" -/
theorem v2_093G0551_art_19__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0551#art_21__para_1: rinvio_abrogato, "decreto legislativo luogotenenziale 17 maggio 1945, n. 331" -/
theorem v2_093G0551_art_21__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0563#art_10__para_6: rinvio_abrogato, "articoli 33" -/
theorem v2_093G0563_art_10__para_6_rinvio : (esitoAl ⟨0, [⟨3300, 19930901, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3400, 19930901, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 093G0564#art_1__para_3: rinvio_abrogato, "articolo 24 del decreto legislativo 20 novembre 1990, n. 356" -/
theorem v2_093G0564_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨2400, 19930901, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 093G0569#art_4__para_3: rinvio_abrogato, "articoli 25" -/
theorem v2_093G0569_art_4__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0599#art_13__para_1: rinvio_abrogato, "art. 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_093G0599_art_13__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0599#art_14__para_1: rinvio_abrogato, "art. 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_093G0599_art_14__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0599#art_6__para_1: rinvio_abrogato, "art. 30 della legge 5 agosto 1978, n. 468" -/
theorem v2_093G0599_art_6__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0599#art_7__para_1: rinvio_abrogato, "decreto legislativo 8 agosto 1991, n. 257" -/
theorem v2_093G0599_art_7__para_1_rinvio : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0599#art_9__para_1: rinvio_abrogato, "art. 2 del decreto legislativo 8 agosto 1991, n. 256" -/
theorem v2_093G0599_art_9__para_1_rinvio : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0608#art_1__para_3: rinvio_abrogato, "articolo 11, comma 1, della legge 18 maggio 1989, n. 183" -/
theorem v2_093G0608_art_1__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0608#art_2__para_1: rinvio_abrogato, "articolo 14 della legge 18 maggio 1989, n. 183" -/
theorem v2_093G0608_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0617#art_2__para_1: rinvio_abrogato, "regio decreto n. 1239/1924" -/
theorem v2_093G0617_art_2__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0620#art_3__para_4: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0620_art_3__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0621#art_14__para_8: rinvio_abrogato, "articolo 26, lettere a)" -/
theorem v2_093G0621_art_14__para_8_rinvio : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0654#art_8__para_4: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_093G0654_art_8__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0004#art_6__para_2: rinvio_abrogato, "legge 2 dicembre 1975, n. 644" -/
theorem v2_094G0004_art_6__para_2_rinvio : (esitoAl ⟨19990401, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0011#art_10__para_1: rinvio_abrogato, "art. 9 del decreto legislativo 15 gennaio 1992, n. 50" -/
theorem v2_094G0011_art_10__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0011#art_13__para_1: rinvio_abrogato, "decreto legislativo 25 gennaio 1992, n. 74" -/
theorem v2_094G0011_art_13__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_16__para_1: rinvio_abrogato, "articolo 27 della legge 4 novembre 1965, n. 1213" -/
theorem v2_094G0027_art_16__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_16__para_2: rinvio_abrogato, "legge 14 agosto 1971, n. 819" -/
theorem v2_094G0027_art_16__para_2_rinvio : (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_17__para_5: rinvio_abrogato, "legge 14 agosto 1971, n. 819" -/
theorem v2_094G0027_art_17__para_5_rinvio : (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_19__para_1: rinvio_abrogato, "legge 14 agosto 1971, n. 819" -/
theorem v2_094G0027_art_19__para_1_rinvio : (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_1__para_1: rinvio_abrogato, "legge 4 novembre 1965, n. 1213" -/
theorem v2_094G0027_art_1__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_20__para_1: rinvio_abrogato, "legge 23 luglio 1980, n. 378" -/
theorem v2_094G0027_art_20__para_1_rinvio : (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_24__para_1: rinvio_abrogato, "articolo 30 della legge 4 novembre 1965, n. 1213" -/
theorem v2_094G0027_art_24__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_26__para_6: rinvio_abrogato, "articolo 4 della legge 4 novembre 1965, n. 1213" -/
theorem v2_094G0027_art_26__para_6_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_26__para_8: rinvio_abrogato, "primo comma dell'articolo 7 della legge 4 novembre 1965, n. 1213" -/
theorem v2_094G0027_art_26__para_8_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0027#art_27__para_2: rinvio_abrogato, "articolo 2, comma terzo, della legge 14 agosto 1971, n. 819" -/
theorem v2_094G0027_art_27__para_2_rinvio : (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0057#art_1__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_094G0057_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0108#art_17__para_3: rinvio_abrogato, "legge 5 dicembre 1985, n. 730" -/
theorem v2_094G0108_art_17__para_3_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0117#art_2__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 10 febbraio 1984, n. 21" -/
theorem v2_094G0117_art_2__para_1_rinvio : (esitoAl ⟨20260108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0164#art_19__para_1: rinvio_abrogato, "legge 10 giugno 1978, n. 295" -/
theorem v2_094G0164_art_19__para_1_rinvio : (esitoAl ⟨19950317, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0164#art_35__para_3: rinvio_abrogato, "legge 29 maggio 1974, n. 256" -/
theorem v2_094G0164_art_35__para_3_rinvio : (esitoAl ⟨19980716, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0164#art_44__para_1: rinvio_abrogato, "articolo 22, comma 2, del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_094G0164_art_44__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0164#art_9__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_094G0164_art_9__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0223#art_5__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 116" -/
theorem v2_094G0223_art_5__para_2_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0224#art_8__para_1: rinvio_abrogato, "art. 11 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_094G0224_art_8__para_1_rinvio : (esitoAl ⟨0, [⟨1100, 20160826, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0257#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 137" -/
theorem v2_094G0257_art_1__para_1_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0257#art_2__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 137" -/
theorem v2_094G0257_art_2__para_2_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0288#art_4__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_094G0288_art_4__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0291#art_390__para_3: rinvio_abrogato, "Ai sensi del decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_094G0291_art_390__para_3_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0303#art_9__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0303_art_9__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0306#art_1__para_5: rinvio_abrogato, "art. 2 della legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0306_art_1__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0307#art_10__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0307_art_10__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0325#art_1__para_1: rinvio_abrogato, "articolo 14 della legge 11 febbraio 1994, n. 109" -/
theorem v2_094G0325_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0327#art_3__para_2-bis: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_094G0327_art_3__para_2_bis_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0342#art_2__para_1: rinvio_abrogato, "art. 20, comma 1, del decreto del Presidente della Repubblica 30 giugno 1965, n. 1124" -/
theorem v2_094G0342_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20080625, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 094G0350#art_5__para_2: rinvio_abrogato, "art. 11 della legge 26 dicembre 1969, n. 990" -/
theorem v2_094G0350_art_5__para_2_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0350#art_6__para_3: rinvio_abrogato, "art. 1 della legge 18 marzo 1976, n. 64" -/
theorem v2_094G0350_art_6__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0352#art_5__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_094G0352_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0354#art_13__para_2: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_094G0354_art_13__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0354#art_5__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_094G0354_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0355#art_11__para_2: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_094G0355_art_11__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0374#art_6__para_1: rinvio_abrogato, "art. 80 del decreto del Presidente della Repubblica 11 luglio 1980, n. 382" -/
theorem v2_094G0374_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨8000, 19891130, []⟩]⟩ ⟨0, 8000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 094G0417#art_2__para_1: rinvio_abrogato, "secondo comma dell'articolo 8 della legge 8 marzo 1985, n. 73" -/
theorem v2_094G0417_art_2__para_1_rinvio : (esitoAl ⟨19870226, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0417#art_3__para_1: rinvio_abrogato, "legge 1 giugno 1939, n. 1089" -/
theorem v2_094G0417_art_3__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0423#art_4__para_1: rinvio_abrogato, "decreto legislativo del 27 gennaio 1992, n. 109" -/
theorem v2_094G0423_art_4__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0427#art_3__para_3: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0427_art_3__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0427#art_4__para_2: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0427_art_4__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0428#art_1__para_2: rinvio_abrogato, "legge 1 giugno 1939, n. 1089" -/
theorem v2_094G0428_art_1__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0459#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_094G0459_art_1__para_1_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0481#art_16__para_3: rinvio_abrogato, "art. 8 della legge 20 giugno 1952, n. 724" -/
theorem v2_094G0481_art_16__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0516#art_5__para_1: rinvio_abrogato, "legge 5 agosto 1978, n. 468" -/
theorem v2_094G0516_art_5__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0527#art_9__para_4: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0527_art_9__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0587#art_1__para_2: rinvio_abrogato, "art. 2, primo comma, della legge 8 giugno 1961, n. 509" -/
theorem v2_094G0587_art_1__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0590#art_3__para_10: rinvio_abrogato, "comma 2 dell'articolo 13 della legge 10 febbraio 1992, n. 164" -/
theorem v2_094G0590_art_3__para_10_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0590#art_9__para_2: rinvio_abrogato, "articolo 1 del decreto-legge 23 dicembre 1978, n. 813" -/
theorem v2_094G0590_art_9__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0635#art_2__para_1: rinvio_abrogato, "legge n. 180/1992" -/
theorem v2_094G0635_art_2__para_1_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0653#art_3__para_2: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0653_art_3__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0686#art_11__para_2: rinvio_abrogato, "art. 4, comma 1, lettera c), del decreto legislativo 24 luglio 1992, n. 358" -/
theorem v2_094G0686_art_11__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0693#art_2__para_3: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_094G0693_art_2__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0694#art_13__para_1: rinvio_abrogato, "articolo 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_094G0694_art_13__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0760#art_23__para_9: rinvio_abrogato, "articolo 61-bis del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_094G0760_art_23__para_9_rinvio : (esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 095G0010#art_4__para_1: rinvio_abrogato, "legge 31 dicembre 1991, n. 437" -/
theorem v2_095G0010_art_4__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0020#art_11__para_7: rinvio_abrogato, "art. 8 della legge 20 giugno 1952, n. 724" -/
theorem v2_095G0020_art_11__para_7_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0039#art_5__para_3: rinvio_abrogato, "regio decreto 10 settembre 1923, n. 1956" -/
theorem v2_095G0039_art_5__para_3_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0039#art_8__para_1: rinvio_abrogato, "art. 12 della legge 10 gennaio 1935, n. 112" -/
theorem v2_095G0039_art_8__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0047#art_1__para_6: rinvio_abrogato, "articolo 7 del decreto legislativo luogotenenziale 1 novembre 1944, n. 367" -/
theorem v2_095G0047_art_1__para_6_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0076#art_38__para_5: rinvio_abrogato, "commi 1" -/
theorem v2_095G0076_art_38__para_5_rinvio : (esitoAl ⟨0, [⟨4200, 19971218, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4200, 19971218, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 095G0119#art_1__para_2: rinvio_abrogato, "legge 31 gennaio 1992, n. 64" -/
theorem v2_095G0119_art_1__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0121#art_9__para_1: rinvio_abrogato, "legge 9 gennaio 1991, n. 20" -/
theorem v2_095G0121_art_9__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0141#art_6__para_1: rinvio_abrogato, "articoli 1" -/
theorem v2_095G0141_art_6__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0198#art_10__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_095G0198_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0213#art_7__para_2: rinvio_abrogato, "2199 del decreto legislativo 15 marzo 2010, n. 66" -/
theorem v2_095G0213_art_7__para_2_rinvio : (esitoAl ⟨0, [⟨219900, 20220805, []⟩]⟩ ⟨0, 219900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 095G0215#art_4__para_4-bis: rinvio_abrogato, "decreto del Presidente della Repubblica 2 settembre 1997, n. 332" -/
theorem v2_095G0215_art_4__para_4_bis_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0221#art_10__para_2: rinvio_abrogato, "legge 4 agosto 1968, n. 15" -/
theorem v2_095G0221_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0221#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_095G0221_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0231#art_14__para_2: rinvio_abrogato, "legge 29 maggio 1974, n. 256" -/
theorem v2_095G0231_art_14__para_2_rinvio : (esitoAl ⟨19980716, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0231#art_15__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 24 maggio 1988, n. 223" -/
theorem v2_095G0231_art_15__para_1_rinvio : (esitoAl ⟨20030314, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0231#art_16__para_1: rinvio_abrogato, "articolo 5, comma 1, lettere d)" -/
theorem v2_095G0231_art_16__para_1_rinvio : (esitoAl ⟨20030314, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030314, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030314, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030314, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19980716, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030314, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0231#art_1__para_1: rinvio_abrogato, "decreto legislativo 3 marzo 1993, n. 92" -/
theorem v2_095G0231_art_1__para_1_rinvio : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0231#art_4__para_4: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 120" -/
theorem v2_095G0231_art_4__para_4_rinvio : (esitoAl ⟨20070302, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0340#art_2__para_1: rinvio_abrogato, "art. 44 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_095G0340_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨4400, 20010326, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 095G0359#art_3__para_3: rinvio_abrogato, "art. 3 del decreto-legge 5 maggio 1957, n. 271" -/
theorem v2_095G0359_art_3__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0360#art_2__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 27 ottobre 1953, n. 1067" -/
theorem v2_095G0360_art_2__para_3_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0361#art_1__para_2: rinvio_abrogato, "articoli 25" -/
theorem v2_095G0361_art_1__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0410#art_10__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_095G0410_art_10__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0423#art_2__para_4: rinvio_abrogato, "articoli 10" -/
theorem v2_095G0423_art_2__para_4_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0424#art_4__para_1: rinvio_abrogato, "art. 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_095G0424_art_4__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0424#art_8__para_1: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_095G0424_art_8__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_40__para_2: rinvio_abrogato, "legge 10 marzo 1987, n. 100" -/
theorem v2_095G0426_art_40__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_44__para_3: rinvio_abrogato, "decreto legislativo 12 maggio 1995, n. 196" -/
theorem v2_095G0426_art_44__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_58__para_5: rinvio_abrogato, "art. 12 del decreto del Presidente della Repubblica 4 novembre 1979, n. 691" -/
theorem v2_095G0426_art_58__para_5_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_7__para_2: rinvio_abrogato, "legge 10 marzo 1987, n. 100" -/
theorem v2_095G0426_art_7__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0451#art_3__para_1: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_095G0451_art_3__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0452#art_10__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 8 giugno 1982, n. 524" -/
theorem v2_095G0452_art_10__para_3_rinvio : (esitoAl ⟨19960814, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0452#art_11__para_1: rinvio_abrogato, "legge 1 giugno 1939, n. 1089" -/
theorem v2_095G0452_art_11__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0452#art_1__para_1: rinvio_abrogato, "legge 1 giugno 1939, n. 1089" -/
theorem v2_095G0452_art_1__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0452#art_2__para_2: rinvio_abrogato, "legge n. 1089/1939" -/
theorem v2_095G0452_art_2__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0452#art_2__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 8 giugno 1982, n. 524" -/
theorem v2_095G0452_art_2__para_5_rinvio : (esitoAl ⟨19960814, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0452#art_3__para_4: rinvio_abrogato, "legge n. 1089/1939" -/
theorem v2_095G0452_art_3__para_4_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0452#art_4__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica n. 524/1982" -/
theorem v2_095G0452_art_4__para_2_rinvio : (esitoAl ⟨19960814, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0471#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 25 gennaio 1994, n. 130" -/
theorem v2_095G0471_art_1__para_1_rinvio : (esitoAl ⟨19981020, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0471#art_1__para_2: rinvio_abrogato, "art. 2 della legge 4 gennaio 1968, n. 15" -/
theorem v2_095G0471_art_1__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0471#art_2__para_1: rinvio_abrogato, "art. 4, comma 2, del decreto del Presidente della Repubblica 25 gennaio 1994, n. 130" -/
theorem v2_095G0471_art_2__para_1_rinvio : (esitoAl ⟨19981020, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0471#art_3__para_1: rinvio_abrogato, "art. 5 del decreto del Presidente della Repubblica 25 gennaio 1994, n. 130" -/
theorem v2_095G0471_art_3__para_1_rinvio : (esitoAl ⟨19981020, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0471#art_4__para_1: rinvio_abrogato, "art. 5 del decreto del Presidente della Repubblica 25 gennaio 1994, n. 130" -/
theorem v2_095G0471_art_4__para_1_rinvio : (esitoAl ⟨19981020, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0471#art_5__para_1: rinvio_abrogato, "articoli 2" -/
theorem v2_095G0471_art_5__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0482#art_8__para_3: rinvio_abrogato, "articoli 80" -/
theorem v2_095G0482_art_8__para_3_rinvio : (esitoAl ⟨0, [⟨8000, 20091231, []⟩]⟩ ⟨0, 8000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 095G0523#art_10-bis__para_6: rinvio_abrogato, "acquisiti di tabacchi lavorati" -/
theorem v2_095G0523_art_10_bis__para_6_rinvio : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_39-terdecies__para_1: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_095G0523_art_39_terdecies__para_1_rinvio : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_39-terdecies__para_4: rinvio_abrogato, "decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_095G0523_art_39_terdecies__para_4_rinvio : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_8__para_5: rinvio_abrogato, "decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_095G0523_art_8__para_5_rinvio : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0543#art_17__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_095G0543_art_17__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0543#art_3__para_4: rinvio_abrogato, "legge 5 agosto 1978, n. 468" -/
theorem v2_095G0543_art_3__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0569#art_1__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_095G0569_art_1__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0569#art_4__para_4: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_095G0569_art_4__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0570#art_10__para_2: rinvio_abrogato, "legge 4 agosto 1968, n. 15" -/
theorem v2_095G0570_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0570#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_095G0570_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0580#art_10__para_2: rinvio_abrogato, "legge 4 agosto 1968, n. 15" -/
theorem v2_095G0580_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0580#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_095G0580_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0587#art_5__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_095G0587_art_5__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0587#art_5__para_2: rinvio_abrogato, "art. 8, comma 1, del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_095G0587_art_5__para_2_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0016#art_9__para_3: rinvio_abrogato, "regio decreto 20 settembre 1934, n. 2011" -/
theorem v2_096G0016_art_9__para_3_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0031#art_1__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_096G0031_art_1__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0031#art_1__para_2: rinvio_abrogato, "decreto legislativo n. 124 del 1993" -/
theorem v2_096G0031_art_1__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0031#art_1__para_3: rinvio_abrogato, "art. 3 del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_096G0031_art_1__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0031#art_1__para_5: rinvio_abrogato, "decreto legislativo n. 124 del 1993" -/
theorem v2_096G0031_art_1__para_5_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0032#art_18__para_4: rinvio_abrogato, "art. 3 del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_096G0032_art_18__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0038#art_18__para_1: rinvio_abrogato, "legge 22 giugno 1990, n. 164" -/
theorem v2_096G0038_art_18__para_1_rinvio : (esitoAl ⟨20030731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0038#art_28__para_2: rinvio_abrogato, "articolo 4, comma 4, del decreto del Presidente della Repubblica 2 febbraio 1994, n. 196" -/
theorem v2_096G0038_art_28__para_2_rinvio : (esitoAl ⟨0, [⟨400, 20001207, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20001207, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0038#art_29__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_096G0038_art_29__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0038#art_3__para_1: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_096G0038_art_3__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0083#art_2__para_3: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_096G0083_art_2__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0084#art_2__para_3: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_096G0084_art_2__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0120#art_3__para_2: rinvio_abrogato, "articolo 2-octies della legge 31 maggio 1965, n. 575" -/
theorem v2_096G0120_art_3__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4200, 20010326, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0205#art_1__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_096G0205_art_1__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0218#art_15__para_3: rinvio_abrogato, "decreto legislativo 25 gennaio 1992, n. 105" -/
theorem v2_096G0218_art_15__para_3_rinvio : (esitoAl ⟨20111008, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20040220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0289#art_2__para_5: rinvio_abrogato, "legge 14 febbraio 1992, n. 185" -/
theorem v2_096G0289_art_2__para_5_rinvio : (esitoAl ⟨20040329, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20040329, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0328#art_2__para_1: rinvio_abrogato, "articolo 13 del decreto-legge 26 maggio 1984, n. 159" -/
theorem v2_096G0328_art_2__para_1_rinvio : (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120209, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0330#art_3__para_1: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_096G0330_art_3__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0336#art_46__para_1: rinvio_abrogato, "articoli 5" -/
theorem v2_096G0336_art_46__para_1_rinvio : (esitoAl ⟨0, [⟨500, 19950225, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨600, 19950225, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0359#art_18__para_3: rinvio_abrogato, "decreto legislativo 12 maggio 1995, n. 196" -/
theorem v2_096G0359_art_18__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0359#art_9__para_3: rinvio_abrogato, "decreto legislativo 12 maggio 1995, n. 196" -/
theorem v2_096G0359_art_9__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0379#art_2__para_1: rinvio_abrogato, "legge 30 aprile 1976, n. 397" -/
theorem v2_096G0379_art_2__para_1_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0379#art_7__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 8 febbraio 1954, n. 320" -/
theorem v2_096G0379_art_7__para_2_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0379#art_7__para_6: rinvio_abrogato, "art. 9 del decreto del Presidente della Repubblica 8 febbraio 1954, n. 320" -/
theorem v2_096G0379_art_7__para_6_rinvio : (esitoAl ⟨20220805, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0414#art_4__para_1: rinvio_abrogato, "legge 15 gennaio 1968, n. 15" -/
theorem v2_096G0414_art_4__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0450#art_4__para_1: rinvio_abrogato, "art. 9 del decreto legislativo 16 marzo 1992, n. 268" -/
theorem v2_096G0450_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨900, 19720831, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0450#art_5__para_1: rinvio_abrogato, "art. 10 del decreto legislativo 16 marzo 1992, n. 268" -/
theorem v2_096G0450_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 19720831, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0450#art_6__para_1: rinvio_abrogato, "art. 10 del decreto legislativo 16 marzo 1992, n. 268" -/
theorem v2_096G0450_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 19720831, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0450#art_8__para_1: rinvio_abrogato, "art. 9 del decreto legislativo 16 marzo 1992, n. 268" -/
theorem v2_096G0450_art_8__para_1_rinvio : (esitoAl ⟨0, [⟨900, 19720831, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0450#art_8__para_4: rinvio_abrogato, "comma 10 dell'art. 10 del decreto legislativo 16 marzo 1992, n. 268" -/
theorem v2_096G0450_art_8__para_4_rinvio : (esitoAl ⟨0, [⟨1000, 19720831, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0457#art_3__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_096G0457_art_3__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0554#art_1__para_4: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_096G0554_art_1__para_4_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0554#art_2__para_2: rinvio_abrogato, "articoli da 12" -/
theorem v2_096G0554_art_2__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0554#art_3__para_1: rinvio_abrogato, "commi 1" -/
theorem v2_096G0554_art_3__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0562#art_6__para_4: rinvio_abrogato, "legge 11 luglio 1986, n. 390" -/
theorem v2_096G0562_art_6__para_4_rinvio : (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0562#art_9__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_096G0562_art_9__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0597#art_1__para_2: rinvio_abrogato, "legge 19 ottobre 1984, n. 748" -/
theorem v2_096G0597_art_1__para_2_rinvio : (esitoAl ⟨20060429, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0606#art_11__para_1: rinvio_abrogato, "articolo 4, terzo comma, del decreto del Presidente della Repubblica 17 maggio 1978, n. 50" -/
theorem v2_096G0606_art_11__para_1_rinvio : (esitoAl ⟨20010820, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0606#art_1__para_3: rinvio_abrogato, "legge 14 febbraio 1992, n. 185" -/
theorem v2_096G0606_art_1__para_3_rinvio : (esitoAl ⟨20040329, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0624#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 9 ottobre 1981, n. 811" -/
theorem v2_096G0624_art_1__para_1_rinvio : (esitoAl ⟨19980310, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0641#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 8 gennaio 1977, n. 64" -/
theorem v2_096G0641_art_1__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0641#art_1__para_4: rinvio_abrogato, "articolo 6, comma 2, della legge 24 dicembre 1993, n. 537" -/
theorem v2_096G0641_art_1__para_4_rinvio : (esitoAl ⟨0, [⟨600, 20060412, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0643#art_3__para_1: rinvio_abrogato, "articolo 9 della legge 9 dicembre 1986, n. 896" -/
theorem v2_096G0643_art_3__para_1_rinvio : (esitoAl ⟨20100211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0644#art_28__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica del 18 aprile 1994, n. 526" -/
theorem v2_096G0644_art_28__para_6_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_1__para_117: rinvio_abrogato, "articolo 3, comma 1, del decreto-legge 25 luglio 1992, n. 349" -/
theorem v2_096G0686_art_1__para_117_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_1__para_244: rinvio_abrogato, "legge 19 ottobre 1956, n. 1224" -/
theorem v2_096G0686_art_1__para_244_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_1__para_257: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_096G0686_art_1__para_257_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_3__para_126: rinvio_abrogato, "articolo 55, quarto comma, del decreto del Presidente della Repubblica 29 settembre 1973, " -/
theorem v2_096G0686_art_3__para_126_rinvio : (esitoAl ⟨0, [⟨5500, 19971218, []⟩]⟩ ⟨0, 5500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 096G0688#art_9__para_5: rinvio_abrogato, "articolo 7 della legge 5 agosto 1978, n. 468" -/
theorem v2_096G0688_art_9__para_5_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0689#art_7__para_2: rinvio_abrogato, "articoli 25" -/
theorem v2_096G0689_art_7__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0692#art_2__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_096G0692_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0697#art_14__para_2: rinvio_abrogato, "articolo 7 della legge 5 agosto 1978, n. 468" -/
theorem v2_096G0697_art_14__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0697#art_1__para_7: rinvio_abrogato, "articolo 13, comma 10, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_096G0697_art_1__para_7_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0697#art_3__para_7: rinvio_abrogato, "articolo 29 della legge 25 giugno 1943, n. 540" -/
theorem v2_096G0697_art_3__para_7_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0697#art_6__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 26 ottobre 1972, n. 644" -/
theorem v2_096G0697_art_6__para_5_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0009#art_2__para_1: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0009_art_2__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0033#art_2__para_2: rinvio_abrogato, "legge 24 dicembre 1986, n. 958" -/
theorem v2_097G0033_art_2__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0033#art_5__para_1: rinvio_abrogato, "articolo 3, comma 65, della legge 24 dicembre 1993, n. 537" -/
theorem v2_097G0033_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨300, 0, [(6500, 20100315)]⟩]⟩ ⟨0, 300, 6500, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0036#art_1__para_1: rinvio_abrogato, "articolo 25 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0036_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0036#art_2__para_1: rinvio_abrogato, "articolo 25 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0036_art_2__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0036#art_3__para_2: rinvio_abrogato, "articolo 25 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0036_art_3__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0036#art_8__para_1: rinvio_abrogato, "articolo 25 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0036_art_8__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0036#art_8__para_6: rinvio_abrogato, "articolo 14 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0036_art_8__para_6_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0036#art_9__para_1: rinvio_abrogato, "articolo 25 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0036_art_9__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0047#art_1__para_2: rinvio_abrogato, "4, del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_097G0047_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨100, 0, [(400, 20010326)]⟩]⟩ ⟨0, 100, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 097G0047#art_1__para_3: rinvio_abrogato, "art. 38, comma 1, del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_097G0047_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨3800, 20010326, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_2__para_3: rinvio_abrogato, "art. 41 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_097G0047_art_2__para_3_rinvio : (esitoAl ⟨0, [⟨4100, 20010326, []⟩]⟩ ⟨0, 4100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_2__para_5: rinvio_abrogato, "art. 42 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_097G0047_art_2__para_5_rinvio : (esitoAl ⟨0, [⟨4200, 20010326, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_3__para_3: rinvio_abrogato, "art. 3 del decreto del Presidente della Repubblica 21 dicembre 1996, n. 699" -/
theorem v2_097G0047_art_3__para_3_rinvio : (esitoAl ⟨0, [⟨300, 20010326, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_3__para_5: rinvio_abrogato, "art. 44, commi 1" -/
theorem v2_097G0047_art_3__para_5_rinvio : (esitoAl ⟨0, [⟨4400, 20010326, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4400, 20010326, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_6__para_1: rinvio_abrogato, "art. 37 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_097G0047_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨3700, 20010326, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3600, 20010326, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_6__para_2: rinvio_abrogato, "art. 40 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_097G0047_art_6__para_2_rinvio : (esitoAl ⟨0, [⟨4000, 20010326, []⟩]⟩ ⟨0, 4000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_6__para_3: rinvio_abrogato, "articoli 41" -/
theorem v2_097G0047_art_6__para_3_rinvio : (esitoAl ⟨0, [⟨4100, 20010326, []⟩]⟩ ⟨0, 4100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨7500, 0, [(300, 20010326)]⟩]⟩ ⟨0, 7500, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 097G0047#art_6__para_4: rinvio_abrogato, "art. 39 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_097G0047_art_6__para_4_rinvio : (esitoAl ⟨0, [⟨3900, 20010326, []⟩]⟩ ⟨0, 3900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3800, 20010326, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0047#art_6__para_5: rinvio_abrogato, "articoli 42" -/
theorem v2_097G0047_art_6__para_5_rinvio : (esitoAl ⟨0, [⟨4200, 20010326, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨7500, 0, [(400, 20010326)]⟩]⟩ ⟨0, 7500, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 097G0047#art_6__para_6: rinvio_abrogato, "art. 44, commi 3" -/
theorem v2_097G0047_art_6__para_6_rinvio : (esitoAl ⟨0, [⟨4400, 20010326, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4400, 20010326, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4400, 20010326, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0048#art_1__para_2: rinvio_abrogato, "articolo 8 del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_097G0048_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨800, 20010820, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0053#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_097G0053_art_1__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0053#art_2__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_097G0053_art_2__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0053#art_2__para_3: rinvio_abrogato, "articolo 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0053_art_2__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0053#art_4__para_1: rinvio_abrogato, "articolo 11 del regio decreto-legge 24 luglio 1936, n. 1548" -/
theorem v2_097G0053_art_4__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0101#art_1__para_13: rinvio_abrogato, "articolo 61 -bis del regio decreto del 18 novembre 1923, n. 2440" -/
theorem v2_097G0101_art_1__para_13_rinvio : (esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0117#art_6__para_1: rinvio_abrogato, "leggi 11 giugno 1971, n. 426, e 28 marzo 1991, n. 112" -/
theorem v2_097G0117_art_6__para_1_rinvio : (esitoAl ⟨19980331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0122#art_2__para_1: rinvio_abrogato, "legge 18 maggio 1989, n. 183" -/
theorem v2_097G0122_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0136#art_6__para_3: rinvio_abrogato, "articolo 15, comma 1, della legge 15 marzo 1997, n. 59" -/
theorem v2_097G0136_art_6__para_3_rinvio : (esitoAl ⟨0, [⟨1500, 0, [(100, 20050307)]⟩]⟩ ⟨0, 1500, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 097G0137#art_1__para_1: rinvio_abrogato, "articolo 1, comma 1 della legge 10 aprile 1991, n. 126" -/
theorem v2_097G0137_art_1__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0137#art_8__para_1: rinvio_abrogato, "legge 29 maggio 1974, n. 256" -/
theorem v2_097G0137_art_8__para_1_rinvio : (esitoAl ⟨19980716, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0141#art_5__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_097G0141_art_5__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0159#art_10__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_097G0159_art_10__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070302, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0159#art_3__para_2: rinvio_abrogato, "articolo 16, comma 2, del decreto legislativo 27 gennaio 1992, n. 116" -/
theorem v2_097G0159_art_3__para_2_rinvio : (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0161#art_11__para_2: rinvio_abrogato, "articolo 6 della legge 11 febbraio 1994, n. 109" -/
theorem v2_097G0161_art_11__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0161#art_12__para_1: rinvio_abrogato, "articolo 4 della legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0161_art_12__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0161#art_12__para_5: rinvio_abrogato, "legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0161_art_12__para_5_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0161#art_15__para_1: rinvio_abrogato, "legge 2 maggio 1983, n. 185" -/
theorem v2_097G0161_art_15__para_1_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0161#art_17__para_20: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1979, n. 718" -/
theorem v2_097G0161_art_17__para_20_rinvio : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0161#art_2__para_1: rinvio_abrogato, "articolo 2 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0161_art_2__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19981020, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0172#art_4__para_4: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_097G0172_art_4__para_4_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0186#art_3__para_2: rinvio_abrogato, "articolo 4, comma 1, della legge 22 dicembre 1951, n. 1379" -/
theorem v2_097G0186_art_3__para_2_rinvio : (esitoAl ⟨19981223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0186#art_4__para_1: rinvio_abrogato, "legge 22 dicembre 1951, n. 1379" -/
theorem v2_097G0186_art_4__para_1_rinvio : (esitoAl ⟨19981223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0196#art_1__para_2: rinvio_abrogato, "decreto legislativo 12 novembre 1996, n. 614" -/
theorem v2_097G0196_art_1__para_2_rinvio : (esitoAl ⟨20010509, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0204#art_29__para_1: rinvio_abrogato, "articolo 10, comma 5, del decreto legislativo 17 marzo 1995, n. 174" -/
theorem v2_097G0204_art_29__para_1_rinvio : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0227#art_12__para_1: rinvio_abrogato, "secondo comma dell'articolo 2 della legge 18 aprile 1962, n. 230" -/
theorem v2_097G0227_art_12__para_1_rinvio : (esitoAl ⟨20010906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0227#art_16__para_1: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_097G0227_art_16__para_1_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0227#art_18__para_1: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_097G0227_art_18__para_1_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0233#art_1__para_1: rinvio_abrogato, "articolo 21 della legge 30 dicembre 1991, n. 413" -/
theorem v2_097G0233_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 20010326, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0233#art_2__para_2: rinvio_abrogato, "articolo 21, comma 4, lettere e)" -/
theorem v2_097G0233_art_2__para_2_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0233#art_5__para_1: rinvio_abrogato, "commi 2" -/
theorem v2_097G0233_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0233#art_5__para_12: rinvio_abrogato, "articolo 21, comma 10, della legge 30 dicembre 1991, n. 413" -/
theorem v2_097G0233_art_5__para_12_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0233#art_5__para_13: rinvio_abrogato, "articolo 21, comma 10, della legge 30 dicembre 1991, n. 413" -/
theorem v2_097G0233_art_5__para_13_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0234#art_1__para_1: rinvio_abrogato, "comma 9 dell'articolo 21 della legge 30 dicembre 1991, n. 413" -/
theorem v2_097G0234_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0234#art_1__para_5: rinvio_abrogato, "articolo 21, comma 10, della legge 30 dicembre 1991, n. 413" -/
theorem v2_097G0234_art_1__para_5_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0245#art_18__para_2: rinvio_abrogato, "articolo 7 del decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_18__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_18__para_3: rinvio_abrogato, "articolo 17, comma 2, lettera g), del decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_18__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_19__para_2: rinvio_abrogato, "articolo 17, comma 2, lettera b), del decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_19__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_1__para_1: rinvio_abrogato, "articolo 4, comma 1, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_097G0245_art_1__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_21__para_1: rinvio_abrogato, "articolo 4, comma 6, del decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_21__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_2__para_2: rinvio_abrogato, "decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_2__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_3__para_1: rinvio_abrogato, "articolo 7 del decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_3__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_3__para_2: rinvio_abrogato, "articolo 4, comma 4, del decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_3__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0245#art_9__para_2: rinvio_abrogato, "articolo 17, comma 2, lettera b), del decreto legislativo n. 124 del 1993" -/
theorem v2_097G0245_art_9__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0247#art_1__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0247_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0247#art_1__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0247_art_1__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0261#art_1__para_1: rinvio_abrogato, "articolo 9, comma 3, della legge 28 marzo 1968, n. 415" -/
theorem v2_097G0261_art_1__para_1_rinvio : (esitoAl ⟨20010518, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0277#art_17-bis__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica n. 600 del 1973, 50, comma 4" -/
theorem v2_097G0277_art_17_bis__para_1_rinvio : (esitoAl ⟨0, [⟨5000, 19971218, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0285#art_9__para_2: rinvio_abrogato, "articoli 25" -/
theorem v2_097G0285_art_9__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0287#art_1__para_28: rinvio_abrogato, "articolo 1, comma 1, della legge 31 dicembre 1996, n. 675" -/
theorem v2_097G0287_art_1__para_28_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0287#art_1__para_6: rinvio_abrogato, "articolo 15 della legge 31 dicembre 1996, n. 675" -/
theorem v2_097G0287_art_1__para_6_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_1__para_1: rinvio_abrogato, "legge n. 164 del 1992" -/
theorem v2_097G0289_art_1__para_1_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_1__para_5: rinvio_abrogato, "legge n. 164 del 1992" -/
theorem v2_097G0289_art_1__para_5_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_3__para_1: rinvio_abrogato, "articolo 19, comma 1, lettera a), della legge n. 164 del 1992" -/
theorem v2_097G0289_art_3__para_1_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_3__para_3: rinvio_abrogato, "articolo 19, comma 1" -/
theorem v2_097G0289_art_3__para_3_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_6__para_1: rinvio_abrogato, "articolo 21 della legge n. 164 del 1992" -/
theorem v2_097G0289_art_6__para_1_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_6__para_3: rinvio_abrogato, "articoli 28" -/
theorem v2_097G0289_art_6__para_3_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_6__para_4: rinvio_abrogato, "articolo 21 della legge n. 164 del 1992" -/
theorem v2_097G0289_art_6__para_4_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_6__para_5: rinvio_abrogato, "articolo 21 della legge n. 164 del 1992" -/
theorem v2_097G0289_art_6__para_5_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_7__para_2: rinvio_abrogato, "articolo 21 della legge n. 164 del 1992" -/
theorem v2_097G0289_art_7__para_2_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0289#art_7__para_3: rinvio_abrogato, "articolo 19, comma 1, lettera c), della legge n. 164 del 1992" -/
theorem v2_097G0289_art_7__para_3_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0313#art_3__para_1: rinvio_abrogato, "articoli 1" -/
theorem v2_097G0313_art_3__para_1_rinvio : (esitoAl ⟨20000610, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20000610, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20000610, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0313#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_097G0313_art_3__para_5_rinvio : (esitoAl ⟨20000610, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20000610, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0326#art_20__para_1: rinvio_abrogato, "articolo 18, lettera d), del decreto del Presidente della Repubblica 3 dicembre 1975, n. 8" -/
theorem v2_097G0326_art_20__para_1_rinvio : (esitoAl ⟨0, [⟨1800, 20090702, []⟩]⟩ ⟨0, 1800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0340#art_18__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_097G0340_art_18__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0340#art_19__para_1: rinvio_abrogato, "decreto legislativo 3 marzo 1993, n. 123" -/
theorem v2_097G0340_art_19__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0340#art_20__para_1: rinvio_abrogato, "articolo 18 del decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_097G0340_art_20__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0342#art_9__para_1: rinvio_abrogato, "articolo 2 del decreto legislativo 17 marzo 1995, n. 111" -/
theorem v2_097G0342_art_9__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0343#art_3__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_097G0343_art_3__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0343#art_4__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_097G0343_art_4__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0343#art_6__para_1: rinvio_abrogato, "articoli 1" -/
theorem v2_097G0343_art_6__para_1_rinvio : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0345#art_2__para_2: rinvio_abrogato, "decreto legislativo 12 novembre 1996, n. 614" -/
theorem v2_097G0345_art_2__para_2_rinvio : (esitoAl ⟨20010509, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0351#art_1__para_1: rinvio_abrogato, "articolo 5, comma 1, del decreto del Presidente della Repubblica 18 maggio 1982, n. 489" -/
theorem v2_097G0351_art_1__para_1_rinvio : (esitoAl ⟨20040521, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0351#art_2__para_1: rinvio_abrogato, "articolo 8 del decreto del Presidente della Repubblica 18 maggio 1982, n. 489" -/
theorem v2_097G0351_art_2__para_1_rinvio : (esitoAl ⟨20040521, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0351#art_3__para_1: rinvio_abrogato, "articolo 6, comma 1, lettera b), del decreto del Presidente della Repubblica 18 maggio 198" -/
theorem v2_097G0351_art_3__para_1_rinvio : (esitoAl ⟨20040521, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0352#art_6__para_3: rinvio_abrogato, "articolo 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0352_art_6__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0354#art_1__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_097G0354_art_1__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0359#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 6 settembre 1996, n. 522" -/
theorem v2_097G0359_art_1__para_1_rinvio : (esitoAl ⟨19991201, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0367#art_1__para_6: rinvio_abrogato, "legge 19 ottobre 1984, n. 748" -/
theorem v2_097G0367_art_1__para_6_rinvio : (esitoAl ⟨20060429, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0369#art_12__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_097G0369_art_12__para_1_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0369#art_9__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_097G0369_art_9__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0373#art_1__para_6: rinvio_abrogato, "articolo 25 della legge 11 febbraio 1994, n. 109" -/
theorem v2_097G0373_art_1__para_6_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0382#art_1__para_4: rinvio_abrogato, "articolo 14, comma 7, della legge 28 febbraio 1986, n. 41" -/
theorem v2_097G0382_art_1__para_4_rinvio : (esitoAl ⟨0, [⟨1400, 0, [(700, 20070514)]⟩]⟩ ⟨0, 1400, 700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 097G0382#art_7__para_4: rinvio_abrogato, "articolo 25, commi 1" -/
theorem v2_097G0382_art_7__para_4_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0384#art_1__para_1: rinvio_abrogato, "articolo 45 della legge 4 novembre 1965, n. 1213" -/
theorem v2_097G0384_art_1__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0457#art_18__para_1-bis: rinvio_abrogato, "articolo 3, comma 1, lettera r), del decreto legislativo 8 luglio 2003, n. 188" -/
theorem v2_097G0457_art_18__para_1_bis_rinvio : (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0457#art_20__para_6: rinvio_abrogato, "articolo 11, comma 3, lettera i), della legge 5 agosto 1978, n. 468" -/
theorem v2_097G0457_art_20__para_6_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0457#art_8__para_4-bis: rinvio_abrogato, "decreto del Presidente della Repubblica 8 luglio 1998, n. 277" -/
theorem v2_097G0457_art_8__para_4_bis_rinvio : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0459#art_2__para_2: rinvio_abrogato, "articolo 2 della legge 4 gennaio 1968, n. 15" -/
theorem v2_097G0459_art_2__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0467#art_2__para_1: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_097G0467_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0478#art_11__para_4-bis: rinvio_abrogato, "articolo 1 del decreto legislativo 25 febbraio 2000, n. 61" -/
theorem v2_097G0478_art_11__para_4_bis_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0478#art_3__para_2: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_097G0478_art_3__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0478#art_6__para_1: rinvio_abrogato, "articolo 9, comma 1, del decreto legislativo 28 febbraio 2005, n. 38" -/
theorem v2_097G0478_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨900, 0, [(100, 20150818)]⟩]⟩ ⟨0, 900, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 097G0484#art_15__para_2: rinvio_abrogato, "articolo 8 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_097G0484_art_15__para_2_rinvio : (esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0484#art_1__para_1: rinvio_abrogato, "articolo 12 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_097G0484_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨1200, 20160826, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0484#art_2__para_1: rinvio_abrogato, "articolo 10, comma 1, del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_097G0484_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0484#art_2__para_2: rinvio_abrogato, "decreto legislativo 24 luglio 1992, n. 358" -/
theorem v2_097G0484_art_2__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0484#art_34__para_2: rinvio_abrogato, "articolo 8 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_097G0484_art_34__para_2_rinvio : (esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0484#art_3__para_2: rinvio_abrogato, "articolo 9" -/
theorem v2_097G0484_art_3__para_2_rinvio : (esitoAl ⟨0, [⟨900, 20091201, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1700, 20091201, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0484#art_7__para_3: rinvio_abrogato, "articolo 7, comma 1, del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_097G0484_art_7__para_3_rinvio : (esitoAl ⟨0, [⟨700, 20091201, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0484#art_9__para_2: rinvio_abrogato, "articolo 8 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_097G0484_art_9__para_2_rinvio : (esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0488#art_1__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 7 novembre 1994, n. 681" -/
theorem v2_097G0488_art_1__para_4_rinvio : (esitoAl ⟨20100709, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100709, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_1: rinvio_abrogato, "cose d'interesse artistico e storico di cui alla legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0489_art_10__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_4: rinvio_abrogato, "cose d'interesse artistico e storico di cui alla legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0489_art_10__para_4_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_6: rinvio_abrogato, "compenso massimo previsto dal decreto del Presidente della Repubblica 10 ottobre 1994, n. " -/
theorem v2_097G0489_art_10__para_6_rinvio : (esitoAl ⟨20100902, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_28__para_2: rinvio_abrogato, "ai sensi dell'articolo 54, primo e secondo comma, del decreto del Presidente della Repubbl" -/
theorem v2_097G0489_art_28__para_2_rinvio : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0490#art_1__para_1: rinvio_abrogato, "immobili oggetto di vincolo ai sensi della legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0490_art_1__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0490#art_24__para_29: rinvio_abrogato, "legge 23 marzo 1940, n. 217" -/
theorem v2_097G0490_art_24__para_29_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0490#art_39__para_1: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_097G0490_art_39__para_1_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0490#art_39__para_9: rinvio_abrogato, "articolo 11, commi settimo" -/
theorem v2_097G0490_art_39__para_9_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0490#art_49__para_10: rinvio_abrogato, "regio decreto 2 gennaio 1913, n. 453" -/
theorem v2_097G0490_art_49__para_10_rinvio : (esitoAl ⟨19990730, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0497#art_12__para_3: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_097G0497_art_12__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0497#art_12__para_4: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_097G0497_art_12__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0501#art_4__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_097G0501_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0505#art_7__para_7: rinvio_abrogato, "articolo 8 della legge 31 dicembre 1996, n. 675" -/
theorem v2_097G0505_art_7__para_7_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0507#art_1__para_1: rinvio_abrogato, "legge 25 marzo 1997, n. 68" -/
theorem v2_097G0507_art_1__para_1_rinvio : (esitoAl ⟨20110706, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0507#art_3__para_8: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_097G0507_art_3__para_8_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0004#art_18__para_3: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_098G0004_art_18__para_3_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0004#art_20__para_2: rinvio_abrogato, "articolo 22 della legge 24 dicembre 1986, n. 958" -/
theorem v2_098G0004_art_20__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0004#art_27__para_7: rinvio_abrogato, "decreto legislativo 8 agosto 1991, n. 257" -/
theorem v2_098G0004_art_27__para_7_rinvio : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0005#art_8__para_5: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_098G0005_art_8__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0044#art_7__para_4: rinvio_abrogato, "legge 14 febbraio 1963, n. 60" -/
theorem v2_098G0044_art_7__para_4_rinvio : (esitoAl ⟨19770808, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0058#art_3__para_2: rinvio_abrogato, "articolo 16, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_098G0058_art_3__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0058#art_6__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge n. 109 del 1994" -/
theorem v2_098G0058_art_6__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0061#art_2__para_7: rinvio_abrogato, "articolo 11, comma 3, lettera c), della legge 5 agosto 1978, n. 468" -/
theorem v2_098G0061_art_2__para_7_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0066#art_11__para_2: rinvio_abrogato, "articolo 1 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_098G0066_art_11__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0066#art_25__para_1: rinvio_abrogato, "legge 23 ottobre 1960, n. 1369" -/
theorem v2_098G0066_art_25__para_1_rinvio : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0066#art_43__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_098G0066_art_43__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0066#art_7__para_5: rinvio_abrogato, "articolo 1 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_098G0066_art_7__para_5_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0072#art_1__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_098G0072_art_1__para_2_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0080#art_9__para_2: rinvio_abrogato, "articolo 4-bis della legge 5 agosto 1978, n. 468" -/
theorem v2_098G0080_art_9__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0080#art_9__para_3: rinvio_abrogato, "articolo 11-ter della legge 5 agosto 1978, n. 468" -/
theorem v2_098G0080_art_9__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0090#art_22__para_1: rinvio_abrogato, "23 dicembre 1983, n. 904" -/
theorem v2_098G0090_art_22__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0090#art_6__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 23 dicembre 1983, n. 904" -/
theorem v2_098G0090_art_6__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0090#art_6__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 23 dicembre 1983, n. 904" -/
theorem v2_098G0090_art_6__para_3_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0096#art_1__para_1: rinvio_abrogato, "regio decreto 11 giugno 1936, n. 1067" -/
theorem v2_098G0096_art_1__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0098#art_1__para_3: rinvio_abrogato, "articolo 22, comma 11, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0098_art_1__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0103#art_1__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_098G0103_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0110#art_14__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 17 maggio 1978, n. 509" -/
theorem v2_098G0110_art_14__para_1_rinvio : (esitoAl ⟨20010820, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0110#art_2__para_1: rinvio_abrogato, "articolo 9 del decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_098G0110_art_2__para_1_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0110#art_8__para_3: rinvio_abrogato, "articolo 33 del decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_098G0110_art_8__para_3_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0110#art_8__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_098G0110_art_8__para_4_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0110#art_8__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_098G0110_art_8__para_5_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0132#art_4__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_098G0132_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0134#art_8__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 158" -/
theorem v2_098G0134_art_8__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0143#art_4__para_2: rinvio_abrogato, "alla legge 9 febbraio 1963, n. 59, e successive modificazioni" -/
theorem v2_098G0143_art_4__para_2_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0143#art_5__para_3: rinvio_abrogato, "dall'articolo 10 della legge 4 gennaio 1968, n.15, dall'articolo 10-bis della legge 31 mag" -/
theorem v2_098G0143_art_5__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0145#art_2__para_3: rinvio_abrogato, "articolo 8 della legge 11 luglio 1978, n. 382" -/
theorem v2_098G0145_art_2__para_3_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0145#art_4__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 20 marzo 1986, n. 189" -/
theorem v2_098G0145_art_4__para_2_rinvio : (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_112__para_3: rinvio_abrogato, "di cui al decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0159_art_112__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_119__para_1: rinvio_abrogato, "dell'allegato I al decreto legislativo 13 aprile 1999, n. 123" -/
theorem v2_098G0159_art_119__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_124__para_1: rinvio_abrogato, "di cui al decreto legislativo 8 agosto 1991, n. 256, e al decreto legislativo 8 agosto 199" -/
theorem v2_098G0159_art_124__para_1_rinvio : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_140__para_1: rinvio_abrogato, "dal decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_098G0159_art_140__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_142__para_1: rinvio_abrogato, "previsto dall'articolo 11 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_098G0159_art_142__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_156__para_1: rinvio_abrogato, "di cui alla legge 4 novembre 1965, n. 1213" -/
theorem v2_098G0159_art_156__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_157__para_3: rinvio_abrogato, "di cui alla legge 16 febbraio 1942, n. 426" -/
theorem v2_098G0159_art_157__para_3_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_18__para_2: rinvio_abrogato, "attualmente disciplinata dalla legge 25 marzo 1997, n. 68" -/
theorem v2_098G0159_art_18__para_2_rinvio : (esitoAl ⟨20110706, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_22__para_2: rinvio_abrogato, "di cui alla legge 7 novembre 1949, n. 857" -/
theorem v2_098G0159_art_22__para_2_rinvio : (esitoAl ⟨20031110, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_48__para_1: rinvio_abrogato, "come individuati dagli articoli 1 e 2 della legge 21 febbraio 1989, n. 83" -/
theorem v2_098G0159_art_48__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_61__para_3: rinvio_abrogato, "di cui all'articolo 10 della legge 14 febbraio 1963, n. 60" -/
theorem v2_098G0159_art_61__para_3_rinvio : (esitoAl ⟨19770808, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_69__para_1: rinvio_abrogato, "dell'articolo 12 del decreto del Presidente della Repubblica 17 maggio 1988, n. 175" -/
theorem v2_098G0159_art_69__para_1_rinvio : (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1200, 19990817, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0159#art_85__para_1: rinvio_abrogato, "indicati dal decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0159_art_85__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0160#art_6__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_098G0160_art_6__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0162#art_1__para_1: rinvio_abrogato, "articolo 1, comma 1, del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_098G0162_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨100, 20160826, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1500, 0, [(100, 20050307)]⟩]⟩ ⟨0, 1500, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 098G0162#art_3__para_4: rinvio_abrogato, "articolo 9, comma 4, del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_098G0162_art_3__para_4_rinvio : (esitoAl ⟨0, [⟨900, 20091201, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0164#art_21__para_2: rinvio_abrogato, "lettera b) del comma 3 dell'articolo 31 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0164_art_21__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0164#art_57__para_1: rinvio_abrogato, "articolo 57, comma 4, della legge 19 febbraio 1992, n. 142" -/
theorem v2_098G0164_art_57__para_1_rinvio : (esitoAl ⟨0, [⟨5700, 0, [(400, 19971119)]⟩]⟩ ⟨0, 5700, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 098G0171#art_2__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_098G0171_art_2__para_2_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0171#art_2__para_9: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_098G0171_art_2__para_9_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0179#art_1__para_1: rinvio_abrogato, "articolo 1 della legge 31 dicembre 1996, n. 675" -/
theorem v2_098G0179_art_1__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0180#art_4__para_7: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_098G0180_art_4__para_7_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0180#art_6__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_098G0180_art_6__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0180#art_6__para_3: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_098G0180_art_6__para_3_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0184#art_3__para_1: rinvio_abrogato, "articolo 1, comma 5, della legge 10 marzo 1987, n. 100" -/
theorem v2_098G0184_art_3__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0195#art_22__para_3: rinvio_abrogato, "articolo 20, comma 5, della legge 15 marzo 1997, n. 59" -/
theorem v2_098G0195_art_22__para_3_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0196#art_1__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_098G0196_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0197#art_10__para_10: rinvio_abrogato, "articolo 55, quarto comma, del decreto del Presidente della Repubblica 29 settembre 1973, " -/
theorem v2_098G0197_art_10__para_10_rinvio : (esitoAl ⟨0, [⟨5500, 19971218, []⟩]⟩ ⟨0, 5500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0198#art_3__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_098G0198_art_3__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0198#art_4__para_1: rinvio_abrogato, "articolo 10, comma 3, della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0198_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0198#art_5__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_098G0198_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0199#art_1__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_098G0199_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0200#art_19__para_3: rinvio_abrogato, "articolo 4 della legge 27 giugno 1949, n. 329" -/
theorem v2_098G0200_art_19__para_3_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0211#art_11__para_4: rinvio_abrogato, "articolo 7 della legge 4 novembre 1965, n. 1213" -/
theorem v2_098G0211_art_11__para_4_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0211#art_2__para_4: rinvio_abrogato, "articolo 4 della legge 4 novembre 1965, n. 1213" -/
theorem v2_098G0211_art_2__para_4_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0211#art_2__para_5: rinvio_abrogato, "legge 4 novembre 1965, n. 1213" -/
theorem v2_098G0211_art_2__para_5_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0212#art_1__para_1: rinvio_abrogato, "legge 17 febbraio 1982, n. 41" -/
theorem v2_098G0212_art_1__para_1_rinvio : (esitoAl ⟨20040526, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0212#art_1__para_2: rinvio_abrogato, "legge 17 febbraio 1982, n. 41" -/
theorem v2_098G0212_art_1__para_2_rinvio : (esitoAl ⟨20040526, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0221#art_14__para_1: rinvio_abrogato, "legge 22 dicembre 1951, n. 1379" -/
theorem v2_098G0221_art_14__para_1_rinvio : (esitoAl ⟨19981223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0223#art_4__para_3: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_098G0223_art_4__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0226#art_1__para_2: rinvio_abrogato, "legge 7 febbraio 1988, n. 88" -/
theorem v2_098G0226_art_1__para_2_rinvio : (esitoAl ⟨20050527, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0229#art_2__para_4: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_098G0229_art_2__para_4_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0244#art_1__para_1: rinvio_abrogato, "articolo 1, comma 1, della legge 11 luglio 1986, n. 390" -/
theorem v2_098G0244_art_1__para_1_rinvio : (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0252#art_4__para_1: rinvio_abrogato, "articolo 3 del decreto-legge 28 gennaio 1991, n. 27" -/
theorem v2_098G0252_art_4__para_1_rinvio : (esitoAl ⟨19971121, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0252#art_7__para_4: rinvio_abrogato, "decreto-legge 28 gennaio 1991, n. 27" -/
theorem v2_098G0252_art_7__para_4_rinvio : (esitoAl ⟨19971121, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0261#art_21__para_3: rinvio_abrogato, "articolo 21, comma 3, del decreto legislativo 27 gennaio 1992 n. 87" -/
theorem v2_098G0261_art_21__para_3_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0261#art_27__para_2: rinvio_abrogato, "articolo 17, comma 2, lettera g) del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_098G0261_art_27__para_2_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0261#art_27__para_3: rinvio_abrogato, "articolo 18, comma 3 del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_098G0261_art_27__para_3_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0265#art_1__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 20 marzo 1986, n. 189" -/
theorem v2_098G0265_art_1__para_1_rinvio : (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0265#art_5__para_1: rinvio_abrogato, "articolo 22 del decreto del Presidente della Repubblica 20 marzo 1986, n. 189" -/
theorem v2_098G0265_art_5__para_1_rinvio : (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0265#art_6__para_1: rinvio_abrogato, "articolo 8 della legge 11 luglio 1978, n. 382" -/
theorem v2_098G0265_art_6__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0265#art_7__para_1: rinvio_abrogato, "articolo 8 della legge 11 luglio 1978, n. 382" -/
theorem v2_098G0265_art_7__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0265#art_8__para_1: rinvio_abrogato, "articolo 8 della legge 11 luglio 1978, n. 382" -/
theorem v2_098G0265_art_8__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0265#art_9__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 20 marzo 1986, n. 189" -/
theorem v2_098G0265_art_9__para_3_rinvio : (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0282#art_4__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_098G0282_art_4__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0283#art_8__para_3: rinvio_abrogato, "articolo 19, comma 2, del decreto legislativo 17 novembre 1997, n. 398" -/
theorem v2_098G0283_art_8__para_3_rinvio : (esitoAl ⟨0, [⟨1900, 20010213, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0283#art_9__para_1: rinvio_abrogato, "articolo 19, secondo comma, del decreto legislativo 17 novembre 1997, n. 398" -/
theorem v2_098G0283_art_9__para_1_rinvio : (esitoAl ⟨0, [⟨1900, 20010213, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0286#art_6__para_7: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_098G0286_art_6__para_7_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_10__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_10__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_10__para_7: rinvio_abrogato, "articoli 2-bis" -/
theorem v2_098G0299_art_10__para_7_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_11__para_4: rinvio_abrogato, "lettera f) dell'articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_11__para_4_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_12__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_12__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_1__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_1__para_2: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_1__para_2_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_3__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_3__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_4__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_5__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_6__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_6__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_6__para_4: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_6__para_4_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_7__para_2: rinvio_abrogato, "articoli 21, comma 4" -/
theorem v2_098G0299_art_7__para_2_rinvio : (esitoAl ⟨0, [⟨2100, 20001124, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0299#art_7__para_3: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_7__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_8__para_3: rinvio_abrogato, "articolo 10, comma 1, lettere d)" -/
theorem v2_098G0299_art_8__para_3_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0299#art_9__para_1: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_098G0299_art_9__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0312#art_4__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 18 dicembre 1979, n. 696, e all'articolo 65" -/
theorem v2_098G0312_art_4__para_6_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0319#art_5__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_098G0319_art_5__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0324#art_2__para_8: rinvio_abrogato, "articoli 25" -/
theorem v2_098G0324_art_2__para_8_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0327#art_1__para_1: rinvio_abrogato, "articolo 17 della legge 10 febbraio 1992, n. 164" -/
theorem v2_098G0327_art_1__para_1_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0327#art_2__para_1: rinvio_abrogato, "legge 10 febbraio 1992, n. 164" -/
theorem v2_098G0327_art_2__para_1_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0327#art_3__para_2: rinvio_abrogato, "legge n. 164/1992" -/
theorem v2_098G0327_art_3__para_2_rinvio : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0338#art_1__para_2: rinvio_abrogato, "articolo 4 della legge 25 ottobre 1968, n. 1089" -/
theorem v2_098G0338_art_1__para_2_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0338#art_7__para_3: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_098G0338_art_7__para_3_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0338#art_8__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_098G0338_art_8__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0348#art_27-quater__para_3: rinvio_abrogato, "decreto legislativo 25 febbraio 2000, n. 72" -/
theorem v2_098G0348_art_27_quater__para_3_rinvio : (esitoAl ⟨20160717, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0348#art_27__para_1: rinvio_abrogato, "legge 23 ottobre 1960, n. 1369" -/
theorem v2_098G0348_art_27__para_1_rinvio : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0348#art_29-bis__para_2: rinvio_abrogato, "articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_098G0348_art_29_bis__para_2_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0348#art_29__para_1-bis: rinvio_abrogato, "articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_098G0348_art_29__para_1_bis_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0348#art_9__para_1-ter: rinvio_abrogato, "articolo 8, comma 1, del decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_098G0348_art_9__para_1_ter_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0352#art_4__para_1: rinvio_abrogato, "legge 8 luglio 1961, n. 642" -/
theorem v2_098G0352_art_4__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0359#art_1__para_1: rinvio_abrogato, "decreto legislativo 2 maggio 1994, n. 319" -/
theorem v2_098G0359_art_1__para_1_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0361#art_10__para_2: rinvio_abrogato, "legge 4 agosto 1968, n. 15" -/
theorem v2_098G0361_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0361#art_3__para_5: rinvio_abrogato, "articoli 2" -/
theorem v2_098G0361_art_3__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0362#art_1__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_098G0362_art_1__para_2_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0364#art_4__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_098G0364_art_4__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0368#art_5__para_3: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_098G0368_art_5__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0380#art_1__para_9: rinvio_abrogato, "articoli 2" -/
theorem v2_098G0380_art_1__para_9_rinvio : (esitoAl ⟨20000610, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20000610, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0418#art_8__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_098G0418_art_8__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0420#art_2__para_1: rinvio_abrogato, "articolo 16, comma 2, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0420_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0423#art_2__para_1: rinvio_abrogato, "articolo 11, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0423_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0423#art_6__para_1: rinvio_abrogato, "decreto legislativo 24 febbraio 1997, n. 39" -/
theorem v2_098G0423_art_6__para_1_rinvio : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0424#art_1__para_2: rinvio_abrogato, "articolo 148 del decreto legislativo 31 marzo 1998, n. 112" -/
theorem v2_098G0424_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨14800, 20040122, []⟩]⟩ ⟨0, 14800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0424#art_3__para_2: rinvio_abrogato, "articolo 154 del decreto legislativo 31 marzo 1998, n. 112" -/
theorem v2_098G0424_art_3__para_2_rinvio : (esitoAl ⟨0, [⟨15400, 20060324, []⟩]⟩ ⟨0, 15400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0424#art_3__para_3: rinvio_abrogato, "articolo 155 del decreto legislativo 31 marzo 1998, n. 112" -/
theorem v2_098G0424_art_3__para_3_rinvio : (esitoAl ⟨0, [⟨15500, 20060324, []⟩]⟩ ⟨0, 15500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0452#art_1__para_2: rinvio_abrogato, "articoli 16" -/
theorem v2_098G0452_art_1__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0456#art_1__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_098G0456_art_1__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0472#art_1__para_4: rinvio_abrogato, "articoli 25" -/
theorem v2_098G0472_art_1__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0480#art_1__para_7: rinvio_abrogato, "articolo 17, comma 6-bis, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0480_art_1__para_7_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0483#art_10__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_098G0483_art_10__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0483#art_11__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_098G0483_art_11__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0490#art_23__para_2: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_098G0490_art_23__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0502#art_26__para_19: rinvio_abrogato, "articolo 8, comma 4, del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_098G0502_art_26__para_19_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0502#art_26__para_20: rinvio_abrogato, "articolo 3 del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_098G0502_art_26__para_20_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0502#art_29__para_11: rinvio_abrogato, "articolo 7, comma 4, del decreto legislativo 7 agosto 1997, n. 279" -/
theorem v2_098G0502_art_29__para_11_rinvio : (esitoAl ⟨0, [⟨700, 20241230, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 098G0502#art_52__para_1: rinvio_abrogato, "articolo 10, comma 2" -/
theorem v2_098G0502_art_52__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0513#art_3__para_1: rinvio_abrogato, "articolo 12 del decreto legislativo 20 novembre 1990, n. 356" -/
theorem v2_098G0513_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨1200, 19990517, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0001#art_3__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_099G0001_art_3__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0001#art_4__para_1: rinvio_abrogato, "articolo 10, comma 3, della legge 31 maggio 1965, n. 575" -/
theorem v2_099G0001_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0002#art_1__para_1: rinvio_abrogato, "legge 27dicembre 1956, n. 1423" -/
theorem v2_099G0002_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0004#art_3__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_099G0004_art_3__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0004#art_4__para_1: rinvio_abrogato, "articolo 10, comma 3, della legge 31 maggio 1965, n. 575" -/
theorem v2_099G0004_art_4__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0004#art_5__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_099G0004_art_5__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0005#art_1__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_099G0005_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0049#art_2__para_5: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_099G0049_art_2__para_5_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0058#art_11__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 158" -/
theorem v2_099G0058_art_11__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0071#art_2__para_1: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_099G0071_art_2__para_1_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0072#art_1__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 6 settembre 1996, n. 522, articolo 3, comma 1, let" -/
theorem v2_099G0072_art_1__para_2_rinvio : (esitoAl ⟨19991201, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19991201, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0072#art_5__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0072_art_5__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0113#art_21__para_1: rinvio_abrogato, "articolo 3, comma 4, della legge 29 dicembre 1988, n. 555" -/
theorem v2_099G0113_art_21__para_1_rinvio : (esitoAl ⟨19981221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0116#art_2__para_1: rinvio_abrogato, "legge 13 luglio 1965, n. 825" -/
theorem v2_099G0116_art_2__para_1_rinvio : (esitoAl ⟨20100329, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0118#art_15__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 18 dicembre 1979, n. 696" -/
theorem v2_099G0118_art_15__para_2_rinvio : (esitoAl ⟨20030227, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0118#art_15__para_4: rinvio_abrogato, "articoli 25" -/
theorem v2_099G0118_art_15__para_4_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0123#art_10__para_3: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_099G0123_art_10__para_3_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0123#art_11__para_1: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_099G0123_art_11__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0123#art_11__para_6: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_099G0123_art_11__para_6_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0123#art_6__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_099G0123_art_6__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0123#art_8__para_1: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_099G0123_art_8__para_1_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0123#art_8__para_3: rinvio_abrogato, "articoli 7" -/
theorem v2_099G0123_art_8__para_3_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0124#art_1__para_1: rinvio_abrogato, "legge 29 ottobre 1954, n. 1083, e dell'articolo 22, comma 1" -/
theorem v2_099G0124_art_1__para_1_rinvio : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0129#art_10__para_2: rinvio_abrogato, "decreto legislativo del 27 gennaio 1992, n. 88" -/
theorem v2_099G0129_art_10__para_2_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0129#art_9__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 5 giugno 1998, n. 204" -/
theorem v2_099G0129_art_9__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20030604, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0136#art_12__para_1-bis: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_099G0136_art_12__para_1_bis_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0136#art_12__para_9: rinvio_abrogato, "legge 18 maggio 1989, n. 183" -/
theorem v2_099G0136_art_12__para_9_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0137#art_22__para_1: rinvio_abrogato, "articolo 88 del decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_099G0137_art_22__para_1_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0137#art_24__para_2: rinvio_abrogato, "articoli 28" -/
theorem v2_099G0137_art_24__para_2_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0137#art_31__para_5: rinvio_abrogato, "articoli 28" -/
theorem v2_099G0137_art_31__para_5_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0137#art_31__para_7: rinvio_abrogato, "articolo 88 del decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_099G0137_art_31__para_7_rinvio : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0141#art_4__para_1: rinvio_abrogato, "decreto legislativo del 17 marzo 1995, n. 158" -/
theorem v2_099G0141_art_4__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0141#art_5__para_1: rinvio_abrogato, "articoli 13" -/
theorem v2_099G0141_art_5__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0148#art_1__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_099G0148_art_1__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0150#art_2__para_1: rinvio_abrogato, "decreto legislativo 30 dicembre 1997, n. 504" -/
theorem v2_099G0150_art_2__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0150#art_7__para_2: rinvio_abrogato, "articolo 8 del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_099G0150_art_7__para_2_rinvio : (esitoAl ⟨0, [⟨800, 20010820, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0153#art_5__para_2: rinvio_abrogato, "articoli 25" -/
theorem v2_099G0153_art_5__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0171#art_1__para_1: rinvio_abrogato, "articoli 7" -/
theorem v2_099G0171_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0179#art_4__para_2: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_099G0179_art_4__para_2_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0197#art_7__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_099G0197_art_7__para_1_rinvio : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0206#art_4__para_2: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0206_art_4__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0206#art_5__para_4: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0206_art_5__para_4_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0213#art_5__para_3: rinvio_abrogato, "legge 14 febbraio 1963, n. 60" -/
theorem v2_099G0213_art_5__para_3_rinvio : (esitoAl ⟨19770808, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0220#art_71__para_4: rinvio_abrogato, "articoli 8" -/
theorem v2_099G0220_art_71__para_4_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0222#art_13__para_2: rinvio_abrogato, "articolo 10, comma 1, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_099G0222_art_13__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0229#art_4__para_1: rinvio_abrogato, "articolo 4, comma 1, lettera d), della legge 31 dicembre 1996, n. 675" -/
theorem v2_099G0229_art_4__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0229#art_4__para_3: rinvio_abrogato, "legge n. 675 del 1996" -/
theorem v2_099G0229_art_4__para_3_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0235#art_10__para_1: rinvio_abrogato, "articolo 49, commi 13" -/
theorem v2_099G0235_art_10__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0235#art_4__para_2: rinvio_abrogato, "articolo 49, comma 10, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0235_art_4__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0235#art_7__para_1: rinvio_abrogato, "comma 10 dell'articolo 49 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0235_art_7__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0235#art_8__para_1: rinvio_abrogato, "art. 49, comma 8, del decreto legislativo n. 22 del 1997" -/
theorem v2_099G0235_art_8__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0235#art_9__para_1: rinvio_abrogato, "art. 23 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0235_art_9__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0235#art_9__para_2: rinvio_abrogato, "articolo 11, comma 4, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0235_art_9__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0241#art_5__para_4: rinvio_abrogato, "decreto legislativo 11 luglio 1996, n. 445" -/
theorem v2_099G0241_art_5__para_4_rinvio : (esitoAl ⟨20010301, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0243#art_7__para_2: rinvio_abrogato, "decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_099G0243_art_7__para_2_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0265#art_15__para_7: rinvio_abrogato, "articoli 9" -/
theorem v2_099G0265_art_15__para_7_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0265#art_2__para_2: rinvio_abrogato, "articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_099G0265_art_2__para_2_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0265#art_2__para_2-bis: rinvio_abrogato, "articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_099G0265_art_2__para_2_bis_rinvio : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0265#art_49__para_2: rinvio_abrogato, "decreti legislativi 27 gennaio 1992, n. 115, e 2 maggio 1994, n. 319" -/
theorem v2_099G0265_art_49__para_2_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0265#art_49__para_3: rinvio_abrogato, "articolo 12 del decreto legislativo n. 115 del 1992" -/
theorem v2_099G0265_art_49__para_3_rinvio : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0265#art_53__para_6: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_099G0265_art_53__para_6_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0265#art_58__para_6: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_099G0265_art_58__para_6_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0276#art_9__para_2: rinvio_abrogato, "articolo 21 della legge 30 dicembre 1991, n. 413" -/
theorem v2_099G0276_art_9__para_2_rinvio : (esitoAl ⟨0, [⟨2100, 20150924, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0289#art_2__para_1: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0289_art_2__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0289#art_4__para_2: rinvio_abrogato, "articolo 22 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0289_art_4__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0289#art_7__para_1: rinvio_abrogato, "articoli 27" -/
theorem v2_099G0289_art_7__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0289#art_7__para_3: rinvio_abrogato, "articolo 12 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0289_art_7__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0289#art_8__para_5: rinvio_abrogato, "articolo 9 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0289_art_8__para_5_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0289#art_9__para_1: rinvio_abrogato, "articolo 20 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0289_art_9__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0314#art_1__para_8: rinvio_abrogato, "articolo 26 del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_099G0314_art_1__para_8_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0315#art_4__para_2: rinvio_abrogato, "articolo 2 della legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0315_art_4__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0322#art_17__para_1: rinvio_abrogato, "legge 30 dicembre 1971, n. 1204" -/
theorem v2_099G0322_art_17__para_1_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0322#art_40__para_1: rinvio_abrogato, "decreto legislativo 21 aprile 1993, n.124" -/
theorem v2_099G0322_art_40__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0322#art_47__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 20 marzo 1986, n. 189" -/
theorem v2_099G0322_art_47__para_1_rinvio : (esitoAl ⟨20051214, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0322#art_59__para_4: rinvio_abrogato, "articolo 19, quarto comma, della legge 11 luglio 1978, n. 382" -/
theorem v2_099G0322_art_59__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0322#art_60__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 4 novembre 1979, n. 691" -/
theorem v2_099G0322_art_60__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0322#art_67__para_1: rinvio_abrogato, "decreto legislativo, n. 124 del 1993" -/
theorem v2_099G0322_art_67__para_1_rinvio : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0323#art_15__para_4: rinvio_abrogato, "articolo 19, quarto comma, della legge 11 luglio 1978, n. 382" -/
theorem v2_099G0323_art_15__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0323#art_16__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 4 novembre 1979, n. 691" -/
theorem v2_099G0323_art_16__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0329#art_27__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 dicembre 1970, n. 1496" -/
theorem v2_099G0329_art_27__para_2_rinvio : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0333#art_1__para_4: rinvio_abrogato, "articolo 25, comma 7, del decreto legislativo 31 marzo 1998, n. 114" -/
theorem v2_099G0333_art_1__para_4_rinvio : (esitoAl ⟨0, [⟨2500, 0, [(700, 20120622)]⟩]⟩ ⟨0, 2500, 700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 099G0333#art_4__para_5: rinvio_abrogato, "articolo 4, comma 5, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_099G0333_art_4__para_5_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0333#art_7__para_3: rinvio_abrogato, "articolo 9, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_099G0333_art_7__para_3_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0343#art_22__para_2-bis: rinvio_abrogato, "articolo 11, comma 5, della legge 4 febbraio 2005, n. 11" -/
theorem v2_099G0343_art_22__para_2_bis_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0349#art_2__para_1-bis: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_099G0349_art_2__para_1_bis_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0350#art_11__para_6: rinvio_abrogato, "articolo 12 del decreto del Presidente della Repubblica 9 maggio 2001, n. 324" -/
theorem v2_099G0350_art_11__para_6_rinvio : (esitoAl ⟨20110707, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0351#art_3__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica del 24 luglio 1996, n. 459" -/
theorem v2_099G0351_art_3__para_1_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0360#art_11__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_099G0360_art_11__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0360#art_12__para_1: rinvio_abrogato, "articoli 22" -/
theorem v2_099G0360_art_12__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0366#art_10__para_6-quinquies: rinvio_abrogato, "comma 1 dell'articolo 5 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_099G0366_art_10__para_6_quinquies_rinvio : (esitoAl ⟨0, [⟨500, 20091201, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0369#art_2__para_2: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0369_art_2__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0372#art_13__para_2: rinvio_abrogato, "articolo 6, comma 5, del decreto legislativo 3 febbraio 1993, n. 29" -/
theorem v2_099G0372_art_13__para_2_rinvio : (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20030423, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0372#art_39__para_1: rinvio_abrogato, "4 della legge 18 maggio 1989, n. 183" -/
theorem v2_099G0372_art_39__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0372#art_43__para_2-quater: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_099G0372_art_43__para_2_quater_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0374#art_4__para_1: rinvio_abrogato, "articolo 7, commi 1" -/
theorem v2_099G0374_art_4__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0374#art_6__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_099G0374_art_6__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0374#art_6__para_2: rinvio_abrogato, "decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_099G0374_art_6__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0374#art_7__para_1: rinvio_abrogato, "articolo 3, comma 2, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_099G0374_art_7__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0374#art_8__para_1: rinvio_abrogato, "articolo 11, comma 3, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_099G0374_art_8__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0380#art_6__para_2: rinvio_abrogato, "articolo 1 della legge 1 giugno 1939, n. 1089" -/
theorem v2_099G0380_art_6__para_2_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0384#art_1__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0384_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0386#art_2__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica del 21 aprile 1993, n. 246" -/
theorem v2_099G0386_art_2__para_2_rinvio : (esitoAl ⟨20170616, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0395#art_8__para_1: rinvio_abrogato, "articolo 1, comma 8, della legge n. 9/1999" -/
theorem v2_099G0395_art_8__para_1_rinvio : (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0413#art_1__para_1: rinvio_abrogato, "articolo 2 del decreto legislativo 17 marzo 1995, n. 111" -/
theorem v2_099G0413_art_1__para_1_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0413#art_1__para_3: rinvio_abrogato, "articolo 2 del decreto legislativo 17 marzo 1995, n. 111" -/
theorem v2_099G0413_art_1__para_3_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0421#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_099G0421_art_5__para_1_rinvio : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0425#art_6__para_4: rinvio_abrogato, "articolo 20 del decreto legislativo n. 111/1995" -/
theorem v2_099G0425_art_6__para_4_rinvio : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0427#art_1__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0427_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0429#art_3__para_5: rinvio_abrogato, "articolo 24, comma 1, della legge 11 febbraio 1994, n. 109" -/
theorem v2_099G0429_art_3__para_5_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0429#art_7__para_1: rinvio_abrogato, "legge 14 maggio 1981, n. 219" -/
theorem v2_099G0429_art_7__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0430#art_2__para_1: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_099G0430_art_2__para_1_rinvio : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0435#art_1__para_2: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0435_art_1__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0441#art_24__para_5: rinvio_abrogato, "legge 30 dicembre 1971, n. 1204" -/
theorem v2_099G0441_art_24__para_5_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0441#art_40__para_3: rinvio_abrogato, "legge 30 dicembre 1971, n. 1204" -/
theorem v2_099G0441_art_40__para_3_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0451#art_10__para_2: rinvio_abrogato, "articolo 6 del decreto legislativo 30 gennaio 1999, n. 19" -/
theorem v2_099G0451_art_10__para_2_rinvio : (esitoAl ⟨0, [⟨600, 20030604, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0451#art_10__para_3: rinvio_abrogato, "articolo 12 del decreto legislativo 30 gennaio 1999, n. 19" -/
theorem v2_099G0451_art_10__para_3_rinvio : (esitoAl ⟨0, [⟨1200, 20030604, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0451#art_3__para_7: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_099G0451_art_3__para_7_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0451#art_8__para_3: rinvio_abrogato, "articolo 3, comma 2, del decreto legislativo 30 gennaio 1999, n. 19" -/
theorem v2_099G0451_art_8__para_3_rinvio : (esitoAl ⟨0, [⟨300, 20030604, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0453#art_11__para_3: rinvio_abrogato, "articolo 5, comma 3, del decreto legislativo 8 agosto 1991, n. 257" -/
theorem v2_099G0453_art_11__para_3_rinvio : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0501#art_3__para_9: rinvio_abrogato, "articolo 10 del decreto legislativo 20 ottobre 1998, n. 368" -/
theorem v2_099G0501_art_3__para_9_rinvio : (esitoAl ⟨0, [⟨1000, 20060324, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0510#art_1__para_1: rinvio_abrogato, "articolo 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_099G0510_art_1__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0511#art_17__para_1: rinvio_abrogato, "decreto legislativo 13 aprile 1999, n. 123" -/
theorem v2_099G0511_art_17__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0515#art_11__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 5 giugno 1998, n. 204" -/
theorem v2_099G0515_art_11__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20030604, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 099G0516#art_1__para_1: rinvio_abrogato, "regio decreto 24 maggio 1932, n. 624" -/
theorem v2_099G0516_art_1__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0516#art_1__para_2: rinvio_abrogato, "articoli 25" -/
theorem v2_099G0516_art_1__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0516#art_4__para_4: rinvio_abrogato, "articolo 1 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_099G0516_art_4__para_4_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0517#art_10__para_1: rinvio_abrogato, "articoli 4" -/
theorem v2_099G0517_art_10__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0518#art_10__para_1: rinvio_abrogato, "regio decreto 10 maggio 1928, n. 1418" -/
theorem v2_099G0518_art_10__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0518#art_10__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 30 dicembre 1965, n. 1708" -/
theorem v2_099G0518_art_10__para_5_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0518#art_12__para_3: rinvio_abrogato, "articolo 4 del decreto del Presidente della Repubblica 21 dicembre 1996, n. 698" -/
theorem v2_099G0518_art_12__para_3_rinvio : (esitoAl ⟨20110707, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0518#art_14__para_4: rinvio_abrogato, "articolo 1 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_099G0518_art_14__para_4_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0518#art_4__para_5: rinvio_abrogato, "articolo 1 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_099G0518_art_4__para_5_rinvio : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0518#art_8__para_3: rinvio_abrogato, "articoli 25" -/
theorem v2_099G0518_art_8__para_3_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0531#art_1__para_1: rinvio_abrogato, "articolo 46 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0531_art_1__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0534#art_17__para_1: rinvio_abrogato, "art. 3 del decreto del Presidente della Repubblica 25 febbraio 1963, n. 138" -/
theorem v2_099G0534_art_17__para_1_rinvio : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0534#art_1__para_4: rinvio_abrogato, "articolo 17 della legge 24 dicembre 1976, n. 898" -/
theorem v2_099G0534_art_1__para_4_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0538#art_10__para_2: rinvio_abrogato, "articoli 4" -/
theorem v2_099G0538_art_10__para_2_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0540#art_14__para_2: rinvio_abrogato, "articolo 22, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0540_art_14__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0540#art_15__para_1: rinvio_abrogato, "articolo 18, comma 1, lettera n), del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0540_art_15__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0540#art_1__para_2: rinvio_abrogato, "articolo 14, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0540_art_1__para_2_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0540#art_6__para_3: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0540_art_6__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0540#art_8__para_3: rinvio_abrogato, "articolo 17, commi 10" -/
theorem v2_099G0540_art_8__para_3_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0540#art_8__para_4: rinvio_abrogato, "articolo 17, commi 9" -/
theorem v2_099G0540_art_8__para_4_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0540#art_9__para_1: rinvio_abrogato, "articolo 17, comma 13 bis dei decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_099G0540_art_9__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0551#art_24__para_1: rinvio_abrogato, "articolo 21, comma 8, della legge 11 febbraio 1994, n. 109" -/
theorem v2_099G0551_art_24__para_1_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0553#art_1__para_4: rinvio_abrogato, "articolo 1 della legge 31 maggio 1965, n. 575" -/
theorem v2_099G0553_art_1__para_4_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0565#art_1__para_3: rinvio_abrogato, "articolo 5, comma 4, del decreto legislativo 1 dicembre 1997, n. 468" -/
theorem v2_099G0565_art_1__para_3_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0565#art_7__para_5: rinvio_abrogato, "articolo 10, comma 1-ter, della legge 11 febbraio 1994, n. 109" -/
theorem v2_099G0565_art_7__para_5_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0566#art_4__para_1: rinvio_abrogato, "articolo 2 del decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_099G0566_art_4__para_1_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0566#art_6__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_099G0566_art_6__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0566#art_6__para_2: rinvio_abrogato, "articolo 31, comma 2, della legge n. 675 del 1996" -/
theorem v2_099G0566_art_6__para_2_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0566#art_6__para_4: rinvio_abrogato, "legge n. 675 del 1996" -/
theorem v2_099G0566_art_6__para_4_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0566#art_6__para_5: rinvio_abrogato, "articolo 1, comma 2, lettera d), della legge n. 675 del 1996" -/
theorem v2_099G0566_art_6__para_5_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0566#art_7__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 10 novembre 1997, n. 513" -/
theorem v2_099G0566_art_7__para_3_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0566#art_7__para_5: rinvio_abrogato, "articoli 8" -/
theorem v2_099G0566_art_7__para_5_rinvio : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0567#art_26__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 4 aprile 2002, n. 101" -/
theorem v2_099G0567_art_26__para_3_rinvio : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0567#art_59__para_3-bis: rinvio_abrogato, "articolo 2 della legge 5 dicembre 1985, n. 730" -/
theorem v2_099G0567_art_59__para_3_bis_rinvio : (esitoAl ⟨20060220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0567#art_59__para_4: rinvio_abrogato, "articolo 23, comma 1, lettera b), del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_099G0567_art_59__para_4_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0575#art_3__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_099G0575_art_3__para_2_rinvio : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0583#art_36__para_1: rinvio_abrogato, "articolo 8 della legge 31 dicembre 1996, n. 675" -/
theorem v2_099G0583_art_36__para_1_rinvio : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00019#art_11__para_1: rinvio_abrogato, "ai sensi dell'articolo 9, commi 2 e 2-bis, della legge 4 febbraio 2005, n. 11" -/
theorem v2_13G00019_art_11__para_1_rinvio : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00043#art_8__para_3: rinvio_abrogato, "di cui all'articolo 6, comma 3, del testo unico dell'apprendistato, di cui al decreto legi" -/
theorem v2_13G00043_art_8__para_3_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00055#art_6__para_3: rinvio_abrogato, "di cui all'articolo 11, comma 4-ter, del decreto legislativo 19 febbraio 2004, n. 59" -/
theorem v2_13G00055_art_6__para_3_rinvio : (esitoAl ⟨0, [⟨1100, 0, [(403, 20170413)]⟩]⟩ ⟨0, 1100, 403, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 13G00058#art_27__para_2: rinvio_abrogato, "articolo 1123, comma 1, lettera d), del decreto legislativo 15 marzo 2010, n. 66" -/
theorem v2_13G00058_art_27__para_2_rinvio : (esitoAl ⟨0, [⟨112300, 20140128, []⟩]⟩ ⟨0, 112300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00076#art_23__para_1: rinvio_abrogato, "di cui al decreto legislativo ((18 aprile 2016, n. 50, fermo restando quanto previsto dall" -/
theorem v2_13G00076_art_23__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00076#art_7-bis__para_1: rinvio_abrogato, "di cui all'articolo 4, comma 1, lettere d) ed e), del decreto legislativo 30 giugno 2003, " -/
theorem v2_13G00076_art_7_bis__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00076#art_7-bis__para_5: rinvio_abrogato, "articolo 4, comma 1, lettera d), del decreto legislativo n. 196 del 2003" -/
theorem v2_13G00076_art_7_bis__para_5_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00080#art_2__para_4-ter: rinvio_abrogato, "dall'articolo 80, comma 4, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_13G00080_art_2__para_4_ter_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00116#art_31__para_2: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_13G00116_art_31__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00116#art_31__para_3: rinvio_abrogato, "articolo 3, comma 1, lettera b), del decreto del Presidente della Repubblica n. 207 del 20" -/
theorem v2_13G00116_art_31__para_3_rinvio : (esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00116#art_31__para_4: rinvio_abrogato, "articolo 38, comma 1, lettera i), del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_13G00116_art_31__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00116#art_31__para_5: rinvio_abrogato, "articolo 3, comma 1, lettera b), del decreto del Presidente della Repubblica n. 207 del 20" -/
theorem v2_13G00116_art_31__para_5_rinvio : (esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00116#art_31__para_6: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_13G00116_art_31__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00116#art_32__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_13G00116_art_32__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00116#art_42__para_5: rinvio_abrogato, "articolo 3, comma 1, del decreto legislativo 5 aprile 2002, n. 77" -/
theorem v2_13G00116_art_42__para_5_rinvio : (esitoAl ⟨20170306, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00116#art_84__para_1: rinvio_abrogato, "decreto legislativo 8 ottobre 2007, n. 179" -/
theorem v2_13G00116_art_84__para_1_rinvio : (esitoAl ⟨20170803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00135#art_11__para_17: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_13G00135_art_11__para_17_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00138#art_12__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_13G00138_art_12__para_1_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00138#art_28__para_1: rinvio_abrogato, "decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_13G00138_art_28__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00144#art_11__para_1: rinvio_abrogato, "commi 1" -/
theorem v2_13G00144_art_11__para_1_rinvio : (esitoAl ⟨0, [⟨18803, 20200903, []⟩]⟩ ⟨0, 18803, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨18803, 20200903, []⟩]⟩ ⟨0, 18803, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨18803, 20200903, []⟩]⟩ ⟨0, 18803, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00144#art_4__para_1: rinvio_abrogato, "decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_13G00144_art_4__para_1_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00144#art_4__para_10: rinvio_abrogato, "articolo 10, comma 4-ter, del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_13G00144_art_4__para_10_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00144#art_4__para_11: rinvio_abrogato, "articolo 10, comma 4-bis, del decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_13G00144_art_4__para_11_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00152#art_3__para_1: rinvio_abrogato, "articolo 58, comma 2, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_13G00152_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨5800, 20160826, []⟩]⟩ ⟨0, 5800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00191#art_1__para_248: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_13G00191_art_1__para_248_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00192#art_10__para_6: rinvio_abrogato, "regio decreto 6 febbraio 1933, n. 391" -/
theorem v2_13G00192_art_10__para_6_rinvio : (esitoAl ⟨20221005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00005#art_9__para_2: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_14G00005_art_9__para_2_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00009#art_10__para_3: rinvio_abrogato, "articolo 13 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_14G00009_art_10__para_3_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00009#art_12__para_2: rinvio_abrogato, "articolo 31 e seguenti del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_14G00009_art_12__para_2_rinvio : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00009#art_12__para_5: rinvio_abrogato, "articolo 11, comma 1, lettera e) del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_14G00009_art_12__para_5_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00017#art_8__para_1: rinvio_abrogato, "articolo 24, comma 1, lettera a), del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_14G00017_art_8__para_1_rinvio : (esitoAl ⟨0, [⟨2400, 20180810, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00018#art_19__para_1: rinvio_abrogato, "articoli 191" -/
theorem v2_14G00018_art_19__para_1_rinvio : (esitoAl ⟨0, [⟨19100, 20221010, []⟩]⟩ ⟨0, 19100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00018#art_7__para_6: rinvio_abrogato, "articolo 6, comma 1-bis, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_14G00018_art_7__para_6_rinvio : (esitoAl ⟨0, [⟨600, 0, [(102, 20171213)]⟩]⟩ ⟨0, 600, 102, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 14G00019#art_3__para_1: rinvio_abrogato, "articolo 26 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00019_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00019#art_6__para_1: rinvio_abrogato, "articoli 38 e seguenti del decreto legislativo 12 aprile 2006, n.163" -/
theorem v2_14G00019_art_6__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00045#art_1__para_1: rinvio_abrogato, "RD 25 giugno 1865, n. 2358" -/
theorem v2_14G00045_art_1__para_1_rinvio : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00050#art_2__para_1: rinvio_abrogato, "decreto legislativo 25 febbraio 2000, n. 72" -/
theorem v2_14G00050_art_2__para_1_rinvio : (esitoAl ⟨20160717, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00057#art_6__para_19: rinvio_abrogato, "ai sensi dell'articolo 10, commi 3, 4 e 5, del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_14G00057_art_6__para_19_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00057#art_8__para_1: rinvio_abrogato, "di cui all'articolo 58-quater del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_14G00057_art_8__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00058#art_29__para_1: rinvio_abrogato, "decreto legislativo 18 febbraio 2005, n. 59" -/
theorem v2_14G00058_art_29__para_1_rinvio : (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00064#art_1__para_1: rinvio_abrogato, "180-bis" -/
theorem v2_14G00064_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00064#art_27__para_1: rinvio_abrogato, "articolo 180-bis, comma 2, del decreto legislativo 3 aprile 2006, n. 152" -/
theorem v2_14G00064_art_27__para_1_rinvio : (esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00064#art_7__para_1: rinvio_abrogato, "articolo 180-bis, comma 2, del decreto legislativo 3 aprile 2006, n. 152" -/
theorem v2_14G00064_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00068#art_1__para_1: rinvio_abrogato, "articolo 7, comma 1, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_14G00068_art_1__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00068#art_3__para_3: rinvio_abrogato, "articolo 4, comma 2, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_14G00068_art_3__para_3_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00079#art_10__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00079_art_10__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00079#art_9__para_2: rinvio_abrogato, "articolo 33 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00079_art_9__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00113#art_15__para_1: rinvio_abrogato, "articolo 4-ter, comma 2 del decreto legislativo 19 agosto 2005, n. 192" -/
theorem v2_14G00113_art_15__para_1_rinvio : (esitoAl ⟨0, [⟨403, 0, [(200, 20200610)]⟩]⟩ ⟨0, 403, 200, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨403, 0, [(200, 20200610)]⟩]⟩ ⟨0, 403, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 14G00113#art_2__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_14G00113_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00113#art_2__para_2: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_14G00113_art_2__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00113#art_5__para_12: rinvio_abrogato, "articolo 4-ter, comma 2 del decreto legislativo 19 agosto 2005, n. 192" -/
theorem v2_14G00113_art_5__para_12_rinvio : (esitoAl ⟨0, [⟨403, 0, [(200, 20200610)]⟩]⟩ ⟨0, 403, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 14G00113#art_6__para_3: rinvio_abrogato, "articolo 28 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00113_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00124#art_2__para_2: rinvio_abrogato, "articolo 26 del decreto legislativo 9 novembre 2007, n. 206" -/
theorem v2_14G00124_art_2__para_2_rinvio : (esitoAl ⟨0, [⟨2600, 20160128, []⟩]⟩ ⟨0, 2600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00130#art_17__para_6: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00130_art_17__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00130#art_28__para_2: rinvio_abrogato, "articolo 9, commi 1" -/
theorem v2_14G00130_art_28__para_2_rinvio : (esitoAl ⟨20170306, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20170306, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00131#art_15__para_5: rinvio_abrogato, "decreto legislativo 8 luglio 2003, n. 188" -/
theorem v2_14G00131_art_15__para_5_rinvio : (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00138#art_2__para_1: rinvio_abrogato, "art. 128 del decreto legislativo n. 163 del 2006" -/
theorem v2_14G00138_art_2__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00147#art_19__para_2: rinvio_abrogato, "articolo 13 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_14G00147_art_19__para_2_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00149#art_13__para_3: rinvio_abrogato, "articolo 157 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00149_art_13__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00149#art_2__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00149_art_2__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00149#art_33__para_6: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00149_art_33__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00149#art_5__para_3: rinvio_abrogato, "decreto legislativo n.163 del 2006" -/
theorem v2_14G00149_art_5__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00149#art_7__para_1: rinvio_abrogato, "articoli 143" -/
theorem v2_14G00149_art_7__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00149#art_9__para_1: rinvio_abrogato, "articolo 57, comma 2, lettera c)" -/
theorem v2_14G00149_art_9__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00149#art_9__para_2: rinvio_abrogato, "commi 10" -/
theorem v2_14G00149_art_9__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00166#art_2__para_1: rinvio_abrogato, "articolo 79, comma 5-bis, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00166_art_2__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00166#art_3__para_1: rinvio_abrogato, "articolo 79, comma 5-bis, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00166_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00174#art_20__para_1: rinvio_abrogato, "articolo 90 del codice dei contratti pubblici" -/
theorem v2_14G00174_art_20__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00174#art_21__para_1: rinvio_abrogato, "articolo 49 del codice dei contratti pubblici" -/
theorem v2_14G00174_art_21__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00174#art_24__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00174_art_24__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00174#art_24__para_2: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00174_art_24__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00184#art_7__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_14G00184_art_7__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00184#art_9__para_1: rinvio_abrogato, "articolo 10, comma 3, della legge 31 maggio 1965, n. 575" -/
theorem v2_14G00184_art_9__para_1_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00190#art_35__para_1: rinvio_abrogato, "decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_14G00190_art_35__para_1_rinvio : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00194#art_1__para_2: rinvio_abrogato, "Codice dei contratti pubblici" -/
theorem v2_14G00194_art_1__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00194#art_2__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_14G00194_art_2__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00196#art_1__para_7: rinvio_abrogato, "articolo 70 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_14G00196_art_1__para_7_rinvio : (esitoAl ⟨0, [⟨7000, 20150615, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00201#art_1__para_1: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_14G00201_art_1__para_1_rinvio : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00203#art_1__para_54: rinvio_abrogato, "articolo 70 del decreto legislativo 10 settembre 2003, n. 276" -/
theorem v2_14G00203_art_1__para_54_rinvio : (esitoAl ⟨0, [⟨7000, 20150615, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 14G00204#art_2__para_31: rinvio_abrogato, "articolo 36 del regio decreto 18 novembre 1923, n. 2440" -/
theorem v2_14G00204_art_2__para_31_rinvio : (esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00001#art_17__para_1: rinvio_abrogato, "articolo 176 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_15G00001_art_17__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00002#art_6__para_1: rinvio_abrogato, "articolo 7 del decreto legislativo n. 196 del 2003" -/
theorem v2_15G00002_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00020#art_15__para_4: rinvio_abrogato, "articolo 7 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_15G00020_art_15__para_4_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00020#art_15__para_5: rinvio_abrogato, "articolo 3 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_15G00020_art_15__para_5_rinvio : (esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00029#art_11__para_1: rinvio_abrogato, "articoli 20" -/
theorem v2_15G00029_art_11__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00029#art_11__para_2: rinvio_abrogato, "articolo 8 del decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_15G00029_art_11__para_2_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00029#art_3__para_5: rinvio_abrogato, "decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_15G00029_art_3__para_5_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00029#art_4__para_4: rinvio_abrogato, "articoli 5" -/
theorem v2_15G00029_art_4__para_4_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00029#art_5__para_6: rinvio_abrogato, "articolo 8 del decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_15G00029_art_5__para_6_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00029#art_6__para_7: rinvio_abrogato, "articolo 19, commi 4" -/
theorem v2_15G00029_art_6__para_7_rinvio : (esitoAl ⟨0, [⟨1900, 20170217, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1900, 20170217, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00036#art_15__para_10: rinvio_abrogato, "articolo 1, comma 2, lettera c), del decreto legislativo n. 181 del 2000" -/
theorem v2_15G00036_art_15__para_10_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00036#art_15__para_2: rinvio_abrogato, "articolo 1, comma 2, lettera c), del decreto legislativo n. 181 del 2000" -/
theorem v2_15G00036_art_15__para_2_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00036#art_3__para_1: rinvio_abrogato, "articolo 1, comma 2, lettera c), del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_15G00036_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00036#art_7__para_1: rinvio_abrogato, "articolo 1, comma 2, lettera g), del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_15G00036_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00037#art_3__para_2: rinvio_abrogato, "articolo 4, comma 1, lettera c), del decreto legislativo 21 aprile 2000, n. 181" -/
theorem v2_15G00037_art_3__para_2_rinvio : (esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00038#art_7__para_2: rinvio_abrogato, "articoli 72 e seguenti del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_15G00038_art_7__para_2_rinvio : (esitoAl ⟨0, [⟨7200, 20160826, []⟩]⟩ ⟨0, 7200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00038#art_7__para_5: rinvio_abrogato, "articolo 31 e seguenti del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_15G00038_art_7__para_5_rinvio : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00046#art_12__para_4: rinvio_abrogato, "articolo 6 del decreto del Presidente della Repubblica 5 ottobre 2010, n. 207" -/
theorem v2_15G00046_art_12__para_4_rinvio : (esitoAl ⟨0, [⟨600, 20160418, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00066#art_4__para_1: rinvio_abrogato, "decreto legislativo 20 dicembre 1993, n. 536" -/
theorem v2_15G00066_art_4__para_1_rinvio : (esitoAl ⟨20051221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051221, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00083#art_8__para_1: rinvio_abrogato, "articoli 17 e seguenti del codice dei contratti pubblici" -/
theorem v2_15G00083_art_8__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00085#art_12__para_3: rinvio_abrogato, "articolo 4 del regio decreto-legge 14 dicembre 1933, n. 1733" -/
theorem v2_15G00085_art_12__para_3_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00093#art_11__para_7: rinvio_abrogato, "articolo 135, comma 1, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_15G00093_art_11__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00096#art_10__para_1: rinvio_abrogato, "articolo 47, comma 1, del decreto legislativo n. 163 del 2006" -/
theorem v2_15G00096_art_10__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00098#art_16__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_15G00098_art_16__para_1_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00116#art_1__para_2: rinvio_abrogato, "articolo 68, comma 3, lettera a), del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_15G00116_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨6800, 0, [(300, 20171213)]⟩]⟩ ⟨0, 6800, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 15G00116#art_1__para_3: rinvio_abrogato, "articolo 11, comma 1, lettera b), del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_15G00116_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00116#art_2__para_2: rinvio_abrogato, "articolo 52, comma 6, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_15G00116_art_2__para_2_rinvio : (esitoAl ⟨0, [⟨5200, 0, [(600, 20171213)]⟩]⟩ ⟨0, 5200, 600, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 15G00116#art_2__para_3: rinvio_abrogato, "articolo 68, comma 3, lettera b), del decreto legislativo n. 82 del 2005" -/
theorem v2_15G00116_art_2__para_3_rinvio : (esitoAl ⟨0, [⟨6800, 0, [(300, 20171213)]⟩]⟩ ⟨0, 6800, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 15G00118#art_8__para_2: rinvio_abrogato, "articolo 7 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_15G00118_art_8__para_2_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00122#art_1__para_137: rinvio_abrogato, "articolo 68, comma 3, del codice dell'amministrazione digitale" -/
theorem v2_15G00122_art_1__para_137_rinvio : (esitoAl ⟨0, [⟨6800, 0, [(300, 20171213)]⟩]⟩ ⟨0, 6800, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_11: rinvio_abrogato, "articolo 36 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_11_rinvio : (esitoAl ⟨0, [⟨3600, 20200609, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_12: rinvio_abrogato, "articolo 38 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_12_rinvio : (esitoAl ⟨0, [⟨3800, 20200609, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_13: rinvio_abrogato, "comma 2 dell'articolo 41 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_13_rinvio : (esitoAl ⟨0, [⟨4100, 20200609, []⟩]⟩ ⟨0, 4100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_3: rinvio_abrogato, "articolo 5 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨500, 20200609, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_4: rinvio_abrogato, "articolo 7 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_4_rinvio : (esitoAl ⟨0, [⟨700, 20200609, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_5: rinvio_abrogato, "articolo 8 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_5_rinvio : (esitoAl ⟨0, [⟨800, 20200609, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_7: rinvio_abrogato, "articolo 24 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_7_rinvio : (esitoAl ⟨0, [⟨2400, 20200609, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_8: rinvio_abrogato, "articolo 25 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_8_rinvio : (esitoAl ⟨0, [⟨2500, 20200609, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00125#art_1__para_9: rinvio_abrogato, "articolo 26 del decreto legislativo 13 marzo 2013, n. 30" -/
theorem v2_15G00125_art_1__para_9_rinvio : (esitoAl ⟨0, [⟨2600, 20200609, []⟩]⟩ ⟨0, 2600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00126#art_1__para_8: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_15G00126_art_1__para_8_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00128#art_16__para_3: rinvio_abrogato, "Codice dei contratti pubblici" -/
theorem v2_15G00128_art_16__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00129#art_4__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_15G00129_art_4__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00129#art_6__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_15G00129_art_6__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00138#art_20__para_2: rinvio_abrogato, "articolo 20, comma 3, della legge 15 marzo 1997, n. 59" -/
theorem v2_15G00138_art_20__para_2_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00138#art_8__para_1: rinvio_abrogato, "articolo 34 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_15G00138_art_8__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00141#art_1__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 6 ottobre 1999, n. 407" -/
theorem v2_15G00141_art_1__para_2_rinvio : (esitoAl ⟨20171220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160519, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00147#art_1__para_10: rinvio_abrogato, "articolo 2 del decreto legislativo 8 ottobre 2007, n. 179" -/
theorem v2_15G00147_art_1__para_10_rinvio : (esitoAl ⟨20170803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00154#art_9__para_1: rinvio_abrogato, "articolo 5 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_15G00154_art_9__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00154#art_9__para_2: rinvio_abrogato, "articolo 5, comma 1, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_15G00154_art_9__para_2_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00154#art_9__para_3: rinvio_abrogato, "articolo 2, comma 3, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_15G00154_art_9__para_3_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00158#art_25__para_1: rinvio_abrogato, "articolo 19, commi 4" -/
theorem v2_15G00158_art_25__para_1_rinvio : (esitoAl ⟨0, [⟨1900, 20170217, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1900, 20170217, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1900, 20170217, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00158#art_27__para_1: rinvio_abrogato, "articolo 19 del decreto legislativo 1° settembre 2011, n. 150" -/
theorem v2_15G00158_art_27__para_1_rinvio : (esitoAl ⟨0, [⟨1900, 20170217, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00159#art_19__para_11: rinvio_abrogato, "articolo 50-bis, comma 3, lettera a), del codice dell'amministrazione digitale" -/
theorem v2_15G00159_art_19__para_11_rinvio : (esitoAl ⟨0, [⟨5002, 20160826, []⟩]⟩ ⟨0, 5002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00160#art_44__para_11: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_15G00160_art_44__para_11_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00192#art_15__para_1: rinvio_abrogato, "articolo 28 del Codice in materia di protezione dei dati personali" -/
theorem v2_15G00192_art_15__para_1_rinvio : (esitoAl ⟨0, [⟨2800, 20180810, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00192#art_17__para_1: rinvio_abrogato, "articoli 39" -/
theorem v2_15G00192_art_17__para_1_rinvio : (esitoAl ⟨0, [⟨3900, 20180810, []⟩]⟩ ⟨0, 3900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00192#art_18__para_1: rinvio_abrogato, "articolo 28 del Codice in materia di protezione dei dati personali" -/
theorem v2_15G00192_art_18__para_1_rinvio : (esitoAl ⟨0, [⟨2800, 20180810, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00192#art_20__para_1: rinvio_abrogato, "articoli 20" -/
theorem v2_15G00192_art_20__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00192#art_6__para_1: rinvio_abrogato, "articolo 13 del Codice in materia di protezione dei dati personali" -/
theorem v2_15G00192_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00192#art_6__para_2: rinvio_abrogato, "articolo 13 del Codice in materia di protezione dei dati personali" -/
theorem v2_15G00192_art_6__para_2_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨7600, 20180810, []⟩]⟩ ⟨0, 7600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4000, 20180810, []⟩]⟩ ⟨0, 4000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00192#art_8__para_1: rinvio_abrogato, "articolo 7 del Codice in materia di protezione dei dati personali" -/
theorem v2_15G00192_art_8__para_1_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00192#art_9__para_2: rinvio_abrogato, "articolo 84 del Codice in materia di protezione dei dati personali" -/
theorem v2_15G00192_art_9__para_2_rinvio : (esitoAl ⟨0, [⟨8400, 20180810, []⟩]⟩ ⟨0, 8400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 15G00196#art_2__para_8: rinvio_abrogato, "15" -/
theorem v2_15G00196_art_2__para_8_rinvio : (esitoAl ⟨20231030, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 15G00210#art_11__para_1: rinvio_abrogato, "decreto legislativo 29 ottobre 2009, n. 149" -/
theorem v2_15G00210_art_11__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00006#art_15__para_1: rinvio_abrogato, "articolo 3, comma 4-bis, del decreto-legge 1° luglio 2009, n. 78" -/
theorem v2_16G00006_art_15__para_1_rinvio : (esitoAl ⟨0, [⟨300, 0, [(402, 20110303)]⟩]⟩ ⟨0, 300, 402, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 16G00006#art_31__para_1: rinvio_abrogato, "articolo 17 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_16G00006_art_31__para_1_rinvio : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00006#art_66__para_1: rinvio_abrogato, "comma 1 dell'articolo 180-bis del decreto legislativo 3 aprile 2006, n. 152" -/
theorem v2_16G00006_art_66__para_1_rinvio : (esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00007#art_1__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_16G00007_art_1__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00007#art_2__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_16G00007_art_2__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00007#art_3__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_16G00007_art_3__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00009#art_16__para_1: rinvio_abrogato, "articolo 1, comma 5, del decreto legislativo 15 dicembre 2014, n. 188" -/
theorem v2_16G00009_art_16__para_1_rinvio : (esitoAl ⟨0, [⟨100, 0, [(500, 20210927)]⟩]⟩ ⟨0, 100, 500, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 16G00009#art_17__para_2: rinvio_abrogato, "articolo 1, comma 5, del decreto legislativo 15 dicembre 2014, n. 188" -/
theorem v2_16G00009_art_17__para_2_rinvio : (esitoAl ⟨0, [⟨100, 0, [(500, 20210927)]⟩]⟩ ⟨0, 100, 500, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 16G00041#art_7__para_2-ter: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00041_art_7__para_2_ter_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00078#art_9__para_1: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_16G00078_art_9__para_1_rinvio : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00084#art_22__para_1: rinvio_abrogato, "210" -/
theorem v2_16G00084_art_22__para_1_rinvio : (esitoAl ⟨0, [⟨21000, 20101203, []⟩]⟩ ⟨0, 21000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨21000, 20101203, []⟩]⟩ ⟨0, 21000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00091#art_33__para_2: rinvio_abrogato, "articoli 150" -/
theorem v2_16G00091_art_33__para_2_rinvio : (esitoAl ⟨0, [⟨15000, 20180810, []⟩]⟩ ⟨0, 15000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00091#art_3__para_5: rinvio_abrogato, "articolo 50-bis del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_16G00091_art_3__para_5_rinvio : (esitoAl ⟨0, [⟨5002, 20160826, []⟩]⟩ ⟨0, 5002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00091#art_3__para_7: rinvio_abrogato, "articolo 28 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_16G00091_art_3__para_7_rinvio : (esitoAl ⟨0, [⟨2800, 20180810, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00091#art_8__para_1: rinvio_abrogato, "articolo 28 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_16G00091_art_8__para_1_rinvio : (esitoAl ⟨0, [⟨2800, 20180810, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00101#art_5__para_7: rinvio_abrogato, "articolo 13, comma 1, del decreto legislativo 18 dicembre 1997, n. 47" -/
theorem v2_16G00101_art_5__para_7_rinvio : (esitoAl ⟨20060406, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00108#art_31__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00108_art_31__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00108#art_32__para_1: rinvio_abrogato, "articolo 21 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00108_art_32__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00108#art_6__para_2: rinvio_abrogato, "articolo 162, comma 2-bis, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_16G00108_art_6__para_2_rinvio : (esitoAl ⟨0, [⟨16200, 20180810, []⟩]⟩ ⟨0, 16200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00108#art_7__para_1: rinvio_abrogato, "articolo 4, comma 1, lettere d)" -/
theorem v2_16G00108_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00116#art_9__para_2: rinvio_abrogato, "articolo 1 della legge 8 luglio 1961, n. 642" -/
theorem v2_16G00116_art_9__para_2_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00126#art_22__para_8: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00126_art_22__para_8_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00134#art_18__para_1: rinvio_abrogato, "articoli 14" -/
theorem v2_16G00134_art_18__para_1_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00134#art_36__para_2: rinvio_abrogato, "articolo 2, commi 5-bis" -/
theorem v2_16G00134_art_36__para_2_rinvio : (esitoAl ⟨20170803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20170803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00134#art_5__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00134_art_5__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00150#art_4__para_1: rinvio_abrogato, "articolo 180-bis, comma 1, lettera b) del decreto legislativo 3 aprile 2006, n. 152" -/
theorem v2_16G00150_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00150#art_5__para_2: rinvio_abrogato, "articolo 180-bis, comma 1, lettera b), del decreto legislativo 3 aprile 2006, n. 152" -/
theorem v2_16G00150_art_5__para_2_rinvio : (esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00151#art_21__para_1: rinvio_abrogato, "articolo 7, comma 2, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_16G00151_art_21__para_1_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2400, 20180810, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00153#art_12__para_1: rinvio_abrogato, "articolo 17 del decreto legislativo n. 102 del 2014" -/
theorem v2_16G00153_art_12__para_1_rinvio : (esitoAl ⟨0, [⟨1700, 20200714, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00165#art_7__para_2: rinvio_abrogato, "decreto legislativo 6 febbraio 2007, n. 52" -/
theorem v2_16G00165_art_7__para_2_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00169#art_12__para_1: rinvio_abrogato, "articolo 20, comma 1, lettere a)" -/
theorem v2_16G00169_art_12__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00169#art_2__para_2: rinvio_abrogato, "articolo 17 del decreto legislativo 8 aprile 2010, n. 61" -/
theorem v2_16G00169_art_2__para_2_rinvio : (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00175#art_1__para_1: rinvio_abrogato, "articoli 73" -/
theorem v2_16G00175_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨7300, 20180810, []⟩]⟩ ⟨0, 7300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨8600, 20180810, []⟩]⟩ ⟨0, 8600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨9500, 20180810, []⟩]⟩ ⟨0, 9500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00179#art_9__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_16G00179_art_9__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00181#art_15__para_2: rinvio_abrogato, "articolo 7 del codice in materia di protezione dei dati personali" -/
theorem v2_16G00181_art_15__para_2_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00188#art_17__para_6: rinvio_abrogato, "decreto legislativo n. 50 del 2016" -/
theorem v2_16G00188_art_17__para_6_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00188#art_2__para_1: rinvio_abrogato, "articolo 5, comma 5, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00188_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00188#art_4__para_2: rinvio_abrogato, "articolo 193 del decreto legislativo n. 50 del 2016" -/
theorem v2_16G00188_art_4__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00188#art_7__para_5: rinvio_abrogato, "articolo 5, comma 9, del decreto legislativo n. 50 del 2016" -/
theorem v2_16G00188_art_7__para_5_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00192#art_36__para_1: rinvio_abrogato, "articolo 29 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_16G00192_art_36__para_1_rinvio : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00192#art_49__para_1: rinvio_abrogato, "articolo 63 del decreto legislativo n. 82 del 2005" -/
theorem v2_16G00192_art_49__para_1_rinvio : (esitoAl ⟨0, [⟨6300, 20171213, []⟩]⟩ ⟨0, 6300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00192#art_55__para_1: rinvio_abrogato, "articolo 70 del decreto legislativo n. 82 del 2005" -/
theorem v2_16G00192_art_55__para_1_rinvio : (esitoAl ⟨0, [⟨7000, 20171213, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_1__para_4: rinvio_abrogato, "articolo 4 del decreto legislativo n. 196 del 2003" -/
theorem v2_16G00196_art_1__para_4_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_2__para_6: rinvio_abrogato, "articoli 3" -/
theorem v2_16G00196_art_2__para_6_rinvio : (esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_4__para_2: rinvio_abrogato, "articoli 72 e seguenti del decreto legislativo, n. 82 del 2005" -/
theorem v2_16G00196_art_4__para_2_rinvio : (esitoAl ⟨0, [⟨7200, 20160826, []⟩]⟩ ⟨0, 7200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_5__para_2: rinvio_abrogato, "articolo 79 del decreto legislativo n. 82 del 2005" -/
theorem v2_16G00196_art_5__para_2_rinvio : (esitoAl ⟨0, [⟨7900, 20160826, []⟩]⟩ ⟨0, 7900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_6__para_2: rinvio_abrogato, "articolo 30 del decreto legislativo n. 196 del 2003" -/
theorem v2_16G00196_art_6__para_2_rinvio : (esitoAl ⟨0, [⟨3000, 20180810, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_6__para_3: rinvio_abrogato, "articoli 67" -/
theorem v2_16G00196_art_6__para_3_rinvio : (esitoAl ⟨0, [⟨6700, 20180810, []⟩]⟩ ⟨0, 6700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨8500, 20180810, []⟩]⟩ ⟨0, 8500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨11200, 20180810, []⟩]⟩ ⟨0, 11200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨11200, 20180810, []⟩]⟩ ⟨0, 11200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_6__para_5: rinvio_abrogato, "articoli 20" -/
theorem v2_16G00196_art_6__para_5_rinvio : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_7__para_1: rinvio_abrogato, "articoli 31" -/
theorem v2_16G00196_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3300, 20180810, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3400, 20180810, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_7__para_11: rinvio_abrogato, "articolo 58, comma 2, del Codice dell'amministrazione digitale" -/
theorem v2_16G00196_art_7__para_11_rinvio : (esitoAl ⟨0, [⟨5800, 20160826, []⟩]⟩ ⟨0, 5800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_7__para_5: rinvio_abrogato, "commi 6" -/
theorem v2_16G00196_art_7__para_5_rinvio : (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00196#art_7__para_7: rinvio_abrogato, "articolo 34 del decreto legislativo n. 196 del 2003" -/
theorem v2_16G00196_art_7__para_7_rinvio : (esitoAl ⟨0, [⟨3400, 20180810, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00205#art_30__para_14: rinvio_abrogato, "decreto legislativo n. 50 del 2016" -/
theorem v2_16G00205_art_30__para_14_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00205#art_30__para_3: rinvio_abrogato, "articolo 203 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00205_art_30__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00205#art_30__para_4: rinvio_abrogato, "decreto legislativo n. 50 del 2016" -/
theorem v2_16G00205_art_30__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00205#art_36__para_1: rinvio_abrogato, "articolo 162 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00205_art_36__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00205#art_6__para_14: rinvio_abrogato, "articolo 1, comma 2, del codice dei contratti pubblici" -/
theorem v2_16G00205_art_6__para_14_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00205#art_8__para_5: rinvio_abrogato, "articolo 84 del codice dei contratti pubblici" -/
theorem v2_16G00205_art_8__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00206#art_1__para_2: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00206_art_1__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00233#art_2__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_16G00233_art_2__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00234#art_1__para_2: rinvio_abrogato, "decreto legislativo 8 ottobre 2007, n. 179" -/
theorem v2_16G00234_art_1__para_2_rinvio : (esitoAl ⟨20170803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00234#art_1__para_4: rinvio_abrogato, "decreto legislativo 8 ottobre 2007, n. 179" -/
theorem v2_16G00234_art_1__para_4_rinvio : (esitoAl ⟨20170803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00235#art_10__para_4: rinvio_abrogato, "decreto legislativo 18 aprile 2016 n. 50" -/
theorem v2_16G00235_art_10__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00236#art_1__para_1: rinvio_abrogato, "articolo 2, comma 4, del decreto legislativo 30 luglio 1999, n. 286" -/
theorem v2_16G00236_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨200, 0, [(400, 20110630)]⟩]⟩ ⟨0, 200, 400, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨20241105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00242#art_1__para_49: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_16G00242_art_1__para_49_rinvio : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00255#art_2__para_1: rinvio_abrogato, "art. 9, comma 6 del decreto del Presidente della Repubblica 14 maggio 2007, n. 90" -/
theorem v2_16G00255_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨900, 20170616, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 16G00259#art_2__para_8: rinvio_abrogato, "articolo 134 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_16G00259_art_2__para_8_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 16G00261#art_3__para_1: rinvio_abrogato, "articolo 83 del codice dei contratti pubblici" -/
theorem v2_16G00261_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00016#art_5__para_1: rinvio_abrogato, "articolo 28 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_17G00016_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨2800, 20180810, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00016#art_6__para_4: rinvio_abrogato, "articolo 34 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_17G00016_art_6__para_4_rinvio : (esitoAl ⟨0, [⟨3400, 20180810, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00024#art_1__para_1: rinvio_abrogato, "articolo 13, comma 1, del decreto legislativo del 30 giugno 2003, n. 196" -/
theorem v2_17G00024_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00024#art_1__para_2: rinvio_abrogato, "articolo 13 del decreto legislativo n. 196 del 2003" -/
theorem v2_17G00024_art_1__para_2_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00036#art_2__para_6: rinvio_abrogato, "articolo 23, comma 8, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00036_art_2__para_6_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00036#art_4__para_6: rinvio_abrogato, "articolo 23, comma 8, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00036_art_4__para_6_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00062#art_9__para_4: rinvio_abrogato, "articolo 7 del codice in materia di protezione dei dati personali" -/
theorem v2_17G00062_art_9__para_4_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00063#art_61__para_8: rinvio_abrogato, "artt. 37" -/
theorem v2_17G00063_art_61__para_8_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00064#art_14__para_1: rinvio_abrogato, "articolo 33, comma 5, del decreto legislativo 3 marzo 2011, n. 28" -/
theorem v2_17G00064_art_14__para_1_rinvio : (esitoAl ⟨0, [⟨3300, 0, [(500, 20211108)]⟩]⟩ ⟨0, 3300, 500, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 17G00064#art_4__para_1: rinvio_abrogato, "articolo 7-bis, del decreto legislativo 21 marzo 2005, n. 66" -/
theorem v2_17G00064_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨702, 20260109, []⟩]⟩ ⟨0, 702, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00064#art_5__para_1: rinvio_abrogato, "articolo 7-ter, del decreto legislativo 21 marzo 2005, n. 66" -/
theorem v2_17G00064_art_5__para_1_rinvio : (esitoAl ⟨0, [⟨703, 20260109, []⟩]⟩ ⟨0, 703, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00064#art_6__para_1: rinvio_abrogato, "articolo 7-quater del decreto legislativo 21 marzo 2005, n. 66" -/
theorem v2_17G00064_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨704, 20260109, []⟩]⟩ ⟨0, 704, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00064#art_7__para_1: rinvio_abrogato, "articolo 7-quinquies del decreto legislativo 21 marzo 2005, n. 66" -/
theorem v2_17G00064_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨705, 20260109, []⟩]⟩ ⟨0, 705, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00078#art_129__para_1: rinvio_abrogato, "articolo 217, comma 1, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_129__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_19__para_1: rinvio_abrogato, "articolo 29 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_19__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_20__para_1: rinvio_abrogato, "articolo 30 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_20__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_21__para_1: rinvio_abrogato, "articolo 31 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_21__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_22__para_1: rinvio_abrogato, "articolo 32 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_22__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_23__para_1: rinvio_abrogato, "articolo 34 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_23__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_24__para_1: rinvio_abrogato, "articolo 35 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_24__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_25__para_1: rinvio_abrogato, "articolo 36 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_25__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_26__para_1: rinvio_abrogato, "articolo 37 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_26__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_27__para_1: rinvio_abrogato, "articolo 38 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_27__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_28__para_1: rinvio_abrogato, "articolo 41 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_28__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_93__para_1: rinvio_abrogato, "articolo 152 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_93__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_95__para_1: rinvio_abrogato, "articolo 154 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_95__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_96__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_96__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_97__para_1: rinvio_abrogato, "articolo 157 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_97__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_98__para_1: rinvio_abrogato, "articolo 159 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_98__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_99__para_1: rinvio_abrogato, "articolo 163 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_99__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00078#art_9__para_1: rinvio_abrogato, "articolo 17 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00078_art_9__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00085#art_1__para_3: rinvio_abrogato, "articoli 14" -/
theorem v2_17G00085_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1500, 20240325, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00085#art_6__para_1: rinvio_abrogato, "articolo 68, comma 3, lettera a), del codice dell'amministrazione digitale" -/
theorem v2_17G00085_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨6800, 0, [(300, 20171213)]⟩]⟩ ⟨0, 6800, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 17G00086#art_5__para_1: rinvio_abrogato, "legge 24 dicembre 1986, n. 958" -/
theorem v2_17G00086_art_5__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00087#art_29__para_1: rinvio_abrogato, "articolo 3, comma 2 del decreto legislativo 5 ottobre 2000, n. 298" -/
theorem v2_17G00087_art_29__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00096#art_12__para_3: rinvio_abrogato, "articolo 48 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00096_art_12__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00100#art_2__para_1: rinvio_abrogato, "articolo 210 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00100_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00103#art_13-ter__para_17: rinvio_abrogato, "articolo 222, comma 1, del decreto legislativo 13 ottobre 2005, n. 217" -/
theorem v2_17G00103_art_13_ter__para_17_rinvio : (esitoAl ⟨0, [⟨22200, 20230422, []⟩]⟩ ⟨0, 22200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00103#art_17-bis__para_2: rinvio_abrogato, "posizioni organizzative di cui agli articoli 199 e 223 del decreto legislativo 13 ottobre " -/
theorem v2_17G00103_art_17_bis__para_2_rinvio : (esitoAl ⟨0, [⟨22300, 20230422, []⟩]⟩ ⟨0, 22300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨22300, 20230422, []⟩]⟩ ⟨0, 22300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00103#art_7__para_2: rinvio_abrogato, "fatte salve le procedure previste dal decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00103_art_7__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00103#art_8__para_1: rinvio_abrogato, "articolo 13, comma 4, del decreto legislativo 5 aprile 2002, n. 77" -/
theorem v2_17G00103_art_8__para_1_rinvio : (esitoAl ⟨20170306, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00104#art_8__para_13: rinvio_abrogato, "articolo 29 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_17G00104_art_8__para_13_rinvio : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00141#art_3__para_3: rinvio_abrogato, "articolo 33 del decreto legislativo 8 ottobre 2010, n. 191" -/
theorem v2_17G00141_art_3__para_3_rinvio : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00141#art_5__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00141_art_5__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00141#art_5__para_4: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00141_art_5__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00142#art_1__para_6: rinvio_abrogato, "articolo 7, comma 2, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_17G00142_art_1__para_6_rinvio : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00142#art_2__para_4: rinvio_abrogato, "articolo 25, comma 1, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_17G00142_art_2__para_4_rinvio : (esitoAl ⟨0, [⟨2500, 20180810, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2500, 20180810, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_1: rinvio_abrogato, "articolo 4, comma 2, del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_10: rinvio_abrogato, "articolo 56 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_10_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_11: rinvio_abrogato, "articolo 57 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_11_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_4: rinvio_abrogato, "articolo 36 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_4_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_5: rinvio_abrogato, "articolo 37 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_5_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_6: rinvio_abrogato, "articolo 46 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_6_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_7: rinvio_abrogato, "articolo 47 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_7_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_8: rinvio_abrogato, "articolo 49 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_8_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00151#art_1__para_9: rinvio_abrogato, "articolo 50 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_17G00151_art_1__para_9_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00164#art_4__para_1: rinvio_abrogato, "articolo 13 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_17G00164_art_4__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00164#art_7__para_1: rinvio_abrogato, "articolo 13 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_17G00164_art_7__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 17G00171#art_11__para_3: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00171_art_11__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00171#art_15__para_3: rinvio_abrogato, "articolo 201 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_17G00171_art_15__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00176#art_10__para_1: rinvio_abrogato, "articolo 213 del codice dei contratti pubblici" -/
theorem v2_17G00176_art_10__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00176#art_29__para_5: rinvio_abrogato, "decreto del Presidente della Repubblica 15 dicembre 2011, n. 235, e dell'articolo 1, comma" -/
theorem v2_17G00176_art_29__para_5_rinvio : (esitoAl ⟨20180809, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00180#art_27__para_2: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_17G00180_art_27__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00217#art_10__para_2: rinvio_abrogato, "degli articoli 34 e 35 del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_17G00217_art_10__para_2_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00223#art_7__para_1: rinvio_abrogato, "articolo 6 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_17G00223_art_7__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 17G00223#art_9__para_3: rinvio_abrogato, "articolo 6 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_17G00223_art_9__para_3_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00001#art_3__para_1: rinvio_abrogato, "articolo 19 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_18G00001_art_3__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00001#art_4__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_18G00001_art_4__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00001#art_6__para_1: rinvio_abrogato, "articolo 80 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_18G00001_art_6__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00003#art_53__para_1: rinvio_abrogato, "articolo 213 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_18G00003_art_53__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00011#art_46-bis__para_1: rinvio_abrogato, "articolo 140-bis del codice dei contratti pubblici" -/
theorem v2_18G00011_art_46_bis__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00012#art_15__para_2: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_18G00012_art_15__para_2_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00012#art_15__para_3: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_18G00012_art_15__para_3_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00012#art_15__para_5: rinvio_abrogato, "articolo 55 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_18G00012_art_15__para_5_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00012#art_17__para_1: rinvio_abrogato, "articolo 40 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_18G00012_art_17__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00012#art_2__para_1: rinvio_abrogato, "decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_18G00012_art_2__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00012#art_4__para_1: rinvio_abrogato, "decreto legislativo 25 febbraio 2000, n. 80" -/
theorem v2_18G00012_art_4__para_1_rinvio : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00013#art_11__para_3: rinvio_abrogato, "lettera a) del comma 3 dell'articolo 68 del codice dell'amministrazione digitale" -/
theorem v2_18G00013_art_11__para_3_rinvio : (esitoAl ⟨0, [⟨6800, 0, [(300, 20171213)]⟩]⟩ ⟨0, 6800, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 18G00021#art_1__para_1: rinvio_abrogato, "articolo 4 del codice in materia di protezione dei dati personali" -/
theorem v2_18G00021_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00021#art_1__para_10: rinvio_abrogato, "decreto del Presidente della Repubblica n. 178 del 2010" -/
theorem v2_18G00021_art_1__para_10_rinvio : (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00021#art_1__para_13: rinvio_abrogato, "decreto del Presidente della Repubblica n. 178 del 2010" -/
theorem v2_18G00021_art_1__para_13_rinvio : (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00021#art_1__para_14: rinvio_abrogato, "decreto del Presidente della Repubblica n. 178 del 2010" -/
theorem v2_18G00021_art_1__para_14_rinvio : (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00021#art_1__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica n. 178 del 2010" -/
theorem v2_18G00021_art_1__para_2_rinvio : (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00021#art_1__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica n. 178 del 2010" -/
theorem v2_18G00021_art_1__para_3_rinvio : (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00021#art_1__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica n. 178 del 2010" -/
theorem v2_18G00021_art_1__para_4_rinvio : (esitoAl ⟨20220127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00060#art_10__para_3: rinvio_abrogato, "articolo 80 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_18G00060_art_10__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00101#art_2__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_18G00101_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00118#art_8__para_1: rinvio_abrogato, "decreto legislativo 6 aprile 2006, n. 193" -/
theorem v2_18G00118_art_8__para_1_rinvio : (esitoAl ⟨20231207, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00118#art_8__para_2: rinvio_abrogato, "decreto legislativo 3 marzo 1993, n. 90" -/
theorem v2_18G00118_art_8__para_2_rinvio : (esitoAl ⟨20231123, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00125#art_1__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_18G00125_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00129#art_11__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_18G00129_art_11__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00129#art_3__para_2: rinvio_abrogato, "articolo 32 della legge 11 febbraio 1994, n. 109" -/
theorem v2_18G00129_art_3__para_2_rinvio : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00135#art_1__para_1: rinvio_abrogato, "articolo 4, comma 2, del decreto del Presidente della Repubblica 7 settembre 2001, n. 398" -/
theorem v2_18G00135_art_1__para_1_rinvio : (esitoAl ⟨20190611, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00137#art_13__para_3: rinvio_abrogato, "articoli 3" -/
theorem v2_18G00137_art_13__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00137#art_26__para_7: rinvio_abrogato, "articolo 24 del decreto legislativo n. 50 del 2016" -/
theorem v2_18G00137_art_26__para_7_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00137#art_30__para_6: rinvio_abrogato, "articolo 35 del decreto legislativo n. 50 del 2016" -/
theorem v2_18G00137_art_30__para_6_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00152#art_10__para_1: rinvio_abrogato, "decreto legislativo 8 maggio 2001, n. 215" -/
theorem v2_18G00152_art_10__para_1_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 18G00166#art_1__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_18G00166_art_1__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00007#art_211__para_8: rinvio_abrogato, "articolo 110, comma 3, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00007_art_211__para_8_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00040#art_10__para_10: rinvio_abrogato, "articolo 1, comma 2, del codice dei contratti pubblici" -/
theorem v2_19G00040_art_10__para_10_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00040#art_13__para_3: rinvio_abrogato, "articolo 63, comma 1, del codice dei contratti pubblici" -/
theorem v2_19G00040_art_13__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00040#art_13__para_7: rinvio_abrogato, "articolo 24 del decreto legislativo n. 50 del 2016" -/
theorem v2_19G00040_art_13__para_7_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00040#art_14__para_1: rinvio_abrogato, "articolo 35 del codice dei contratti pubblici" -/
theorem v2_19G00040_art_14__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00040#art_17__para_1: rinvio_abrogato, "articolo 46 del codice dei contratti pubblici" -/
theorem v2_19G00040_art_17__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00040#art_17__para_6: rinvio_abrogato, "articolo 23, comma 11, del codice dei contratti pubblici" -/
theorem v2_19G00040_art_17__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00040#art_2__para_4: rinvio_abrogato, "articolo 110, comma 3, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00040_art_2__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00041#art_6__para_1: rinvio_abrogato, "articolo 35 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00041_art_6__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00041#art_6__para_2: rinvio_abrogato, "articolo 35 del decreto legislativo n. 50 del 2016" -/
theorem v2_19G00041_art_6__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00058#art_3__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00058_art_3__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00058#art_4__para_2: rinvio_abrogato, "art. 68 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00058_art_4__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00067#art_3__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_19G00067_art_3__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00084#art_4__para_1: rinvio_abrogato, "articolo 35 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00084_art_4__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00085#art_7__para_5: rinvio_abrogato, "articolo 203, comma 1, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00085_art_7__para_5_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00107#art_4__para_1: rinvio_abrogato, "legge 15 ottobre 1990, n. 295" -/
theorem v2_19G00107_art_4__para_1_rinvio : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00110#art_4__para_1: rinvio_abrogato, "decreto legislativo n. 65 del 2018" -/
theorem v2_19G00110_art_4__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00111#art_1__para_8: rinvio_abrogato, "articoli 12" -/
theorem v2_19G00111_art_1__para_8_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00127#art_2__para_1: rinvio_abrogato, "articolo 5, comma 6, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00127_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00132#art_4__para_1: rinvio_abrogato, "articolo 63 del decreto legislativo 16 aprile 2016, n. 50" -/
theorem v2_19G00132_art_4__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00134#art_30__para_1: rinvio_abrogato, "articolo 80, comma 4, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00134_art_30__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00134#art_35__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00134_art_35__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00134#art_36__para_1: rinvio_abrogato, "articolo 6, commi da 13" -/
theorem v2_19G00134_art_36__para_1_rinvio : (esitoAl ⟨0, [⟨600, 0, [(1300, 20120622)]⟩]⟩ ⟨0, 600, 1300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 19G00149#art_4__para_7: rinvio_abrogato, "articolo 214 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00149_art_4__para_7_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00165#art_1__para_259: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00165_art_1__para_259_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00165#art_1__para_626: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00165_art_1__para_626_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00165#art_1__para_78: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00165_art_1__para_78_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00171#art_13__para_4: rinvio_abrogato, "articolo 208 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00171_art_13__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00171#art_19__para_1: rinvio_abrogato, "2199 del codice dell'ordinamento militare" -/
theorem v2_19G00171_art_19__para_1_rinvio : (esitoAl ⟨0, [⟨219900, 20220805, []⟩]⟩ ⟨0, 219900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 19G00171#art_1__para_9-bis: rinvio_abrogato, "articolo 177, comma 2, del codice dei contratti pubblici" -/
theorem v2_19G00171_art_1__para_9_bis_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00171#art_26__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_19G00171_art_26__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 19G00171#art_35__para_1: rinvio_abrogato, "articolo 176, comma 4, lettera a) del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_19G00171_art_35__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00014#art_10__para_2: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00014_art_10__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00032#art_3__para_1: rinvio_abrogato, "articolo 5, comma 5, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00032_art_3__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00032#art_7__para_1: rinvio_abrogato, "articolo 21 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00032_art_7__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00034#art_120__para_3: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00034_art_120__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00043#art_10__para_1: rinvio_abrogato, "3" -/
theorem v2_20G00043_art_10__para_1_rinvio : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00043#art_42-bis__para_3: rinvio_abrogato, "articoli 30, comma 1" -/
theorem v2_20G00043_art_42_bis__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00048#art_1__para_13: rinvio_abrogato, "articoli 36" -/
theorem v2_20G00048_art_1__para_13_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00052#art_103__para_23: rinvio_abrogato, "articolo 63, comma 2, lettera c), del decreto legislativo 18 aprile 2016 n. 50" -/
theorem v2_20G00052_art_103__para_23_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00052#art_119__para_7: rinvio_abrogato, "articolo 11, comma 4, del decreto legislativo 3 marzo 2011, n. 28" -/
theorem v2_20G00052_art_119__para_7_rinvio : (esitoAl ⟨0, [⟨1100, 20211108, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 20G00052#art_207__para_2: rinvio_abrogato, "articolo 35, comma 18 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00052_art_207__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00066#art_6__para_1: rinvio_abrogato, "articoli 14" -/
theorem v2_20G00066_art_6__para_1_rinvio : (esitoAl ⟨0, [⟨1400, 20110331, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 20G00096#art_1__para_4: rinvio_abrogato, "articolo 93 del decreto legislativo n. 50 del 2016" -/
theorem v2_20G00096_art_1__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_20__para_9: rinvio_abrogato, "223 del decreto legislativo 13 ottobre 2005, n. 217" -/
theorem v2_20G00096_art_20__para_9_rinvio : (esitoAl ⟨0, [⟨22300, 20230422, []⟩]⟩ ⟨0, 22300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 20G00096#art_2__para_2: rinvio_abrogato, "articolo 35 del decreto legislativo 18 aprile 2016 n. 50" -/
theorem v2_20G00096_art_2__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_2__para_3: rinvio_abrogato, "articolo 35 del decreto legislativo 18 aprile 2016 n. 50" -/
theorem v2_20G00096_art_2__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_2__para_4: rinvio_abrogato, "articoli 30" -/
theorem v2_20G00096_art_2__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_2__para_6: rinvio_abrogato, "articolo 29, comma 1, del decreto legislativo n. 50 del 2016" -/
theorem v2_20G00096_art_2__para_6_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_32__para_1: rinvio_abrogato, "articolo 12, comma 6, del decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_20G00096_art_32__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_4__para_1: rinvio_abrogato, "articolo 32, comma 8, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00096_art_4__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_50__para_1: rinvio_abrogato, "articolo 23, commi 5" -/
theorem v2_20G00096_art_50__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_58__para_1: rinvio_abrogato, "articolo 35 del decreto legislativo 3 marzo 2011, n. 28" -/
theorem v2_20G00096_art_58__para_1_rinvio : (esitoAl ⟨0, [⟨3500, 20211108, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 20G00096#art_5__para_4: rinvio_abrogato, "articolo 108, commi 3" -/
theorem v2_20G00096_art_5__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_60__para_4: rinvio_abrogato, "articolo 25 del Codice dei contratti pubblici" -/
theorem v2_20G00096_art_60__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00096#art_8__para_11: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00096_art_8__para_11_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00121#art_160__para_4: rinvio_abrogato, "Le stazioni appaltanti di cui al decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00121_art_160__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00166#art_21__para_4: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00166_art_21__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00171#art_3__para_1: rinvio_abrogato, "articolo 35 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_20G00171_art_3__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00199#art_6__para_1: rinvio_abrogato, "decreto legislativo 11 aprile 2011, n. 61" -/
theorem v2_20G00199_art_6__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 20G00202#art_11__para_5: rinvio_abrogato, "regio decreto 6 febbraio 1933, n. 391" -/
theorem v2_20G00202_art_11__para_5_rinvio : (esitoAl ⟨20221005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00012#art_3__para_1: rinvio_abrogato, "articolo 50, comma 2, del decreto legislativo 5 aprile 2006, n. 160" -/
theorem v2_21G00012_art_3__para_1_rinvio : (esitoAl ⟨0, [⟨5000, 0, [(200, 20240328)]⟩]⟩ ⟨0, 5000, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 21G00020#art_1__para_3: rinvio_abrogato, "articolo 6, commi 2-ter" -/
theorem v2_21G00020_art_1__para_3_rinvio : (esitoAl ⟨0, [⟨600, 0, [(203, 20230310)]⟩]⟩ ⟨0, 600, 203, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨600, 0, [(204, 20230310)]⟩]⟩ ⟨0, 600, 204, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 21G00033#art_3__para_1: rinvio_abrogato, "articolo 80, comma 4, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00033_art_3__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00033#art_3__para_3: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00033_art_3__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00035#art_6__para_13: rinvio_abrogato, "articoli 9" -/
theorem v2_21G00035_art_6__para_13_rinvio : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00054#art_1__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_21G00054_art_1__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00054#art_2__para_1: rinvio_abrogato, "articoli 44-bis" -/
theorem v2_21G00054_art_2__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00054#art_3__para_1: rinvio_abrogato, "decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_21G00054_art_3__para_1_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00060#art_15__para_6: rinvio_abrogato, "articolo 7 del decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_21G00060_art_15__para_6_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00060#art_1__para_1: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_21G00060_art_1__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00061#art_1__para_1: rinvio_abrogato, "articolo 80, comma 4, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00061_art_1__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_10__para_1: rinvio_abrogato, "articolo 38 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00087_art_10__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_10__para_3: rinvio_abrogato, "articolo 192, comma 2, del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_10__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_10__para_6: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00087_art_10__para_6_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_23__para_1: rinvio_abrogato, "articolo 23 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00087_art_23__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_44__para_2: rinvio_abrogato, "articolo 25 del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_44__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_44__para_4: rinvio_abrogato, "articolo 27, comma 3, del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_44__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_44__para_7: rinvio_abrogato, "articolo 27 del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_44__para_7_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_46__para_1: rinvio_abrogato, "articolo 22, comma 2, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00087_art_46__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_47__para_5: rinvio_abrogato, "articolo 7 del decreto legislativo 30 dicembre 2016, n. 254" -/
theorem v2_21G00087_art_47__para_5_rinvio : (esitoAl ⟨20240906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_47__para_9: rinvio_abrogato, "articolo 29 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00087_art_47__para_9_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_48__para_3: rinvio_abrogato, "articolo 63 del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_48__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_48__para_5: rinvio_abrogato, "decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_48__para_5_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_48__para_6: rinvio_abrogato, "articolo 23, comma 1, lettera h), del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_48__para_6_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_48__para_7: rinvio_abrogato, "articolo 215 del decreto legislativo n. 50 del 2016, il parere" -/
theorem v2_21G00087_art_48__para_7_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_49__para_2: rinvio_abrogato, "articolo 105 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00087_art_49__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_49__para_3: rinvio_abrogato, "articolo 81 del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_49__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_50__para_3: rinvio_abrogato, "articolo 32, comma 12, del decreto legislativo 18 aprile 2016 n. 50" -/
theorem v2_21G00087_art_50__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_50__para_4: rinvio_abrogato, "articolo 113-bis del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_50__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_51__para_1: rinvio_abrogato, "articolo 30 del codice dei contratti pubblici" -/
theorem v2_21G00087_art_51__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_53__para_1: rinvio_abrogato, "articolo 35 del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00087_art_53__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_53__para_2: rinvio_abrogato, "articolo 32, commi 9" -/
theorem v2_21G00087_art_53__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00087#art_59__para_1: rinvio_abrogato, "articoli 5" -/
theorem v2_21G00087_art_59__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00089#art_1__para_1: rinvio_abrogato, "decreto legislativo n. 65 del 2018" -/
theorem v2_21G00089_art_1__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00089#art_3__para_4: rinvio_abrogato, "decreto legislativo n. 65 del 2018" -/
theorem v2_21G00089_art_3__para_4_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00089#art_3__para_6: rinvio_abrogato, "articoli 12" -/
theorem v2_21G00089_art_3__para_6_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00089#art_4__para_1: rinvio_abrogato, "decreto legislativo n. 65 del 2018" -/
theorem v2_21G00089_art_4__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00098#art_11__para_4: rinvio_abrogato, "articolo 162 del codice dei contratti pubblici" -/
theorem v2_21G00098_art_11__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00132#art_1__para_1: rinvio_abrogato, "articolo 113, comma 2, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00132_art_1__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00132#art_1__para_2: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00132_art_1__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00133#art_9__para_1: rinvio_abrogato, "articolo 23, commi 5" -/
theorem v2_21G00133_art_9__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00133#art_9__para_3: rinvio_abrogato, "articolo 215 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00133_art_9__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00133#art_9__para_4: rinvio_abrogato, "articolo 27 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00133_art_9__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00137#art_10__para_1: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_21G00137_art_10__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00137#art_11__para_1: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_21G00137_art_11__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00137#art_13-bis__para_1: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_21G00137_art_13_bis__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00137#art_7__para_1: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_21G00137_art_7__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00159#art_1__para_1: rinvio_abrogato, "articolo 3, comma 1, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00159_art_1__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00165#art_4__para_2: rinvio_abrogato, "articolo 80, comma 1, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00165_art_4__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00166#art_24__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00166_art_24__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00166#art_41__para_1: rinvio_abrogato, "decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_21G00166_art_41__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00166#art_48__para_1: rinvio_abrogato, "articolo 76, comma 6, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00166_art_48__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00166#art_6__para_1: rinvio_abrogato, "articolo 23, comma 5, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00166_art_6__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00166#art_7__para_1: rinvio_abrogato, "articolo 38, comma 1, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00166_art_7__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_1__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00169_art_1__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_1__para_2: rinvio_abrogato, "articolo 113, comma 3, del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_1__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_3__para_1: rinvio_abrogato, "articolo 35, comma 1, lettera a) del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_3__para_5: rinvio_abrogato, "articolo 113, comma 4, del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_3__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_4__para_2: rinvio_abrogato, "articolo 31 del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_4__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_5__para_10: rinvio_abrogato, "articolo 28 del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_5__para_10_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_5__para_8: rinvio_abrogato, "articolo 113, comma 5, del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_5__para_8_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_6__para_10: rinvio_abrogato, "articolo 113, comma 2 del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_6__para_10_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_7__para_1: rinvio_abrogato, "Codice dei contratti pubblici" -/
theorem v2_21G00169_art_7__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00169#art_8__para_1: rinvio_abrogato, "articolo 106 del Codice dei contratti pubblici" -/
theorem v2_21G00169_art_8__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00197#art_2__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_21G00197_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00197#art_3__para_1: rinvio_abrogato, "articolo 3, comma 1, lettera a), del decreto legislativo n. 50 del 2016" -/
theorem v2_21G00197_art_3__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00213#art_1__para_4: rinvio_abrogato, "articoli 3" -/
theorem v2_21G00213_art_1__para_4_rinvio : (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00227#art_12__para_1: rinvio_abrogato, "articolo 106 del codice dei contratti pubblici" -/
theorem v2_21G00227_art_12__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00227#art_5__para_1: rinvio_abrogato, "articolo 31 del codice dei contratti pubblici" -/
theorem v2_21G00227_art_5__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00227#art_6__para_3: rinvio_abrogato, "articolo 102 del codice dei contratti pubblici" -/
theorem v2_21G00227_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00227#art_7__para_5: rinvio_abrogato, "articolo 113, comma 5, del codice dei contratti pubblici" -/
theorem v2_21G00227_art_7__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00231#art_65__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_21G00231_art_65__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00247#art_101__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 21 settembre 1994, n. 613" -/
theorem v2_21G00247_art_101__para_4_rinvio : (esitoAl ⟨20010208, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00255#art_1__para_27: rinvio_abrogato, "articoli 2 del decreto legislativo 1° dicembre 1997, n. 468" -/
theorem v2_21G00255_art_1__para_27_rinvio : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 21G00256#art_20__para_32: rinvio_abrogato, "articolo 113 del codice dei contratti pubblici" -/
theorem v2_21G00256_art_20__para_32_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00004#art_10__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_22G00004_art_10__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00004#art_10__para_2: rinvio_abrogato, "articolo 46, comma 1, lettera d-bis), del codice dei contratti pubblici" -/
theorem v2_22G00004_art_10__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00033#art_4__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_22G00033_art_4__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00059#art_49__para_7: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00059_art_49__para_7_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00059#art_5__para_10: rinvio_abrogato, "articolo 32, comma 8, del decreto legislativo n. 50 del 2016" -/
theorem v2_22G00059_art_5__para_10_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00059#art_5__para_11: rinvio_abrogato, "articolo 63 del decreto legislativo n. 50 del 2016" -/
theorem v2_22G00059_art_5__para_11_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00059#art_5__para_4: rinvio_abrogato, "articolo 25 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00059_art_5__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00059#art_5__para_9: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_22G00059_art_5__para_9_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00076#art_2__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00076_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00082#art_1__para_3: rinvio_abrogato, "articolo 35 del codice dei contratti pubblici" -/
theorem v2_22G00082_art_1__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00082#art_1__para_4: rinvio_abrogato, "articolo 35 del codice dei contratti pubblici" -/
theorem v2_22G00082_art_1__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00082#art_5__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_22G00082_art_5__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00086#art_45__para_1: rinvio_abrogato, "articoli 32" -/
theorem v2_22G00086_art_45__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00089#art_22__para_1: rinvio_abrogato, "articoli 68" -/
theorem v2_22G00089_art_22__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00099#art_1__para_1: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_22G00099_art_1__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00099#art_9__para_1: rinvio_abrogato, "articolo 80, comma 1, del codice dei contratti pubblici" -/
theorem v2_22G00099_art_9__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00110#art_14__para_2: rinvio_abrogato, "decreto legislativo n. 50 del 2016" -/
theorem v2_22G00110_art_14__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00110#art_6__para_2: rinvio_abrogato, "articolo 89 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00110_art_6__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00114#art_2__para_2: rinvio_abrogato, "legge 30 dicembre 1971, n. 1204, art. 31, comma 3" -/
theorem v2_22G00114_art_2__para_2_rinvio : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00126#art_27__para_1: rinvio_abrogato, "articolo 20, comma 3, della legge 15 marzo 1997, n. 59" -/
theorem v2_22G00126_art_27__para_1_rinvio : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 22G00126#art_6__para_3: rinvio_abrogato, "articolo 80, comma 5, lettera c-bis), del codice dei contratti pubblici" -/
theorem v2_22G00126_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00126#art_7__para_1: rinvio_abrogato, "articolo 183 del codice dei contratti pubblici" -/
theorem v2_22G00126_art_7__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00126#art_8__para_2: rinvio_abrogato, "articolo 35 del codice dei contratti pubblici" -/
theorem v2_22G00126_art_8__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00136#art_17__para_2: rinvio_abrogato, "articolo 85, comma 3, del decreto legislativo 6 aprile 2006, n. 193" -/
theorem v2_22G00136_art_17__para_2_rinvio : (esitoAl ⟨20231207, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00154#art_24__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00154_art_24__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00154#art_32__para_1: rinvio_abrogato, "articolo 54 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00154_art_32__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00154#art_37__para_1: rinvio_abrogato, "decreto legislativo 30 dicembre 2016, n. 254" -/
theorem v2_22G00154_art_37__para_1_rinvio : (esitoAl ⟨20240906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00159#art_64__para_2: rinvio_abrogato, "articoli 140 e seguenti del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00159_art_64__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00171#art_9__para_4: rinvio_abrogato, "articolo 2-octies, comma 2, del decreto legislativo n. 196 del 2003" -/
theorem v2_22G00171_art_9__para_4_rinvio : (esitoAl ⟨0, [⟨208, 0, [(200, 20251202)]⟩]⟩ ⟨0, 208, 200, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 22G00173#art_1__para_1: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00173_art_1__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00195#art_12__para_1: rinvio_abrogato, "articolo 113 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00195_art_12__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00201#art_1__para_4: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00201_art_1__para_4_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00201#art_2__para_2: rinvio_abrogato, "articolo 212 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00201_art_2__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00214#art_2__para_3: rinvio_abrogato, "articolo 183, comma 9, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_22G00214_art_2__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00214#art_3__para_2: rinvio_abrogato, "articolo 80 del decreto legislativo n. 50 del 2016" -/
theorem v2_22G00214_art_3__para_2_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 22G00214#art_3__para_3: rinvio_abrogato, "articolo 83, commi 1" -/
theorem v2_22G00214_art_3__para_3_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00002#art_4__para_9: rinvio_abrogato, "articolo 23, comma 8, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_23G00002_art_4__para_9_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00004#art_1__para_1: rinvio_abrogato, "articolo 13 della legge 28 aprile 2022, n. 46" -/
theorem v2_23G00004_art_1__para_1_rinvio : (esitoAl ⟨0, [⟨1300, 20231124, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 20231124, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 0, [(300, 20231124)]⟩]⟩ ⟨0, 1600, 300, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 0, [(300, 20231124)]⟩]⟩ ⟨0, 1600, 300, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 23G00027#art_1__para_1: rinvio_abrogato, "articolo 7 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_23G00027_art_1__para_1_rinvio : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00032#art_2__para_1: rinvio_abrogato, "articolo 3, comma 1, lettera d), del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_23G00032_art_2__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00044#art_201__para_4: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_23G00044_art_201__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00044#art_209__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_23G00044_art_209__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00105#art_1__para_1: rinvio_abrogato, "decreto-legge 29 maggio 2023, n. 57" -/
theorem v2_23G00105_art_1__para_1_rinvio : (esitoAl ⟨20230703, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_1__para_1: rinvio_abrogato, "articolo 113, comma 2, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_23G00125_art_1__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_1__para_2: rinvio_abrogato, "articolo 113, comma 2, del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_1__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_1__para_5: rinvio_abrogato, "Codice dei contratti pubblici" -/
theorem v2_23G00125_art_1__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_2__para_2: rinvio_abrogato, "articolo 106 del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_2__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_2__para_3: rinvio_abrogato, "articolo 106 del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_2__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_2__para_5: rinvio_abrogato, "articolo 113, comma 4, del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_2__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_3__para_1: rinvio_abrogato, "articolo 113, comma 2, del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_3__para_2: rinvio_abrogato, "articolo 113, comma 2, del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_3__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_4__para_2: rinvio_abrogato, "articolo 31 del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_4__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_4__para_9: rinvio_abrogato, "articolo 42 del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_4__para_9_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_5__para_3: rinvio_abrogato, "articolo 102 del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_5__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_6__para_2: rinvio_abrogato, "Codice dei contratti pubblici" -/
theorem v2_23G00125_art_6__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00125#art_8__para_1: rinvio_abrogato, "articolo 113, comma 3, del Codice dei contratti pubblici" -/
theorem v2_23G00125_art_8__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00126#art_2__para_1: rinvio_abrogato, "articoli 4" -/
theorem v2_23G00126_art_2__para_1_rinvio : (esitoAl ⟨20140314, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00158#art_9__para_6: rinvio_abrogato, "articolo 45, commi 3-bis" -/
theorem v2_23G00158_art_9__para_6_rinvio : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00183#art_4__para_2: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_23G00183_art_4__para_2_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00192#art_7__para_3: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_23G00192_art_7__para_3_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00192#art_7__para_4: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_23G00192_art_7__para_4_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00196#art_2__para_1: rinvio_abrogato, "articolo 268, lettere e)" -/
theorem v2_23G00196_art_2__para_1_rinvio : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00221#art_16__para_1: rinvio_abrogato, "articolo 57, comma 2, del codice dei contratti pubblici" -/
theorem v2_23G00221_art_16__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00221#art_16__para_2: rinvio_abrogato, "articolo 108, comma 4, del codice dei contratti pubblici" -/
theorem v2_23G00221_art_16__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00223#art_20__para_29: rinvio_abrogato, "articolo 113 del codice dei contratti pubblici" -/
theorem v2_23G00223_art_20__para_29_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 23G00225#art_27__para_4: rinvio_abrogato, "articoli 14, comma 3" -/
theorem v2_23G00225_art_27__para_4_rinvio : (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 24G00031#art_6__para_1: rinvio_abrogato, "articolo 10, comma 1, lettere d)" -/
theorem v2_24G00031_art_6__para_1_rinvio : (esitoAl ⟨20231122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20231122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00035#art_12__para_8: rinvio_abrogato, "decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_24G00035_art_12__para_8_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00108#art_14__para_2: rinvio_abrogato, "articoli 107, comma 2" -/
theorem v2_24G00108_art_14__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00136#art_10__para_12-bis: rinvio_abrogato, "decreto-legge 4 febbraio 2010, n. 4" -/
theorem v2_24G00136_art_10__para_12_bis_rinvio : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00151#art_5__para_4: rinvio_abrogato, "articolo 109 del decreto legislativo 31 marzo 2023, n. 36" -/
theorem v2_24G00151_art_5__para_4_rinvio : (esitoAl ⟨0, [⟨10900, 20241231, []⟩]⟩ ⟨0, 10900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 24G00215#art_12__para_7: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_24G00215_art_12__para_7_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_12__para_9: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_24G00215_art_12__para_9_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_15__para_1: rinvio_abrogato, "articolo 186, commi 2" -/
theorem v2_24G00215_art_15__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_1__para_3: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_24G00215_art_1__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_3__para_1: rinvio_abrogato, "articolo 182 del codice dei contratti pubblici" -/
theorem v2_24G00215_art_3__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_3__para_2: rinvio_abrogato, "articolo 186, comma 7, del codice dei contratti pubblici" -/
theorem v2_24G00215_art_3__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_3__para_3: rinvio_abrogato, "articolo 193 del codice dei contratti pubblici" -/
theorem v2_24G00215_art_3__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_4__para_1: rinvio_abrogato, "codice dei contratti pubblici" -/
theorem v2_24G00215_art_4__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_4__para_2: rinvio_abrogato, "articolo 41, comma 6, lettera a), del codice dei contratti pubblici" -/
theorem v2_24G00215_art_4__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_5__para_1: rinvio_abrogato, "articolo 7, comma 2, del codice dei contratti pubblici" -/
theorem v2_24G00215_art_5__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_5__para_9: rinvio_abrogato, "articoli 189" -/
theorem v2_24G00215_art_5__para_9_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_6__para_1: rinvio_abrogato, "articolo 41, comma 6, lettere b)" -/
theorem v2_24G00215_art_6__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_6__para_3: rinvio_abrogato, "articolo 177 del codice dei contratti pubblici" -/
theorem v2_24G00215_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_7__para_3: rinvio_abrogato, "articolo 60 del codice dei contratti pubblici" -/
theorem v2_24G00215_art_7__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_9__para_5: rinvio_abrogato, "articoli 189" -/
theorem v2_24G00215_art_9__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00215#art_9__para_6: rinvio_abrogato, "articolo 192, comma 3, del codice dei contratti pubblici" -/
theorem v2_24G00215_art_9__para_6_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00229#art_1__para_532: rinvio_abrogato, "decreto legislativo n. 50 del 2016" -/
theorem v2_24G00229_art_1__para_532_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 24G00229#art_20__para_29: rinvio_abrogato, "articolo 113 del codice dei contratti pubblici" -/
theorem v2_24G00229_art_20__para_29_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00092#art_7__para_1: rinvio_abrogato, "articolo 3-quinquies del decreto-legge 29 maggio 2023, n. 57" -/
theorem v2_25G00092_art_7__para_1_rinvio : (esitoAl ⟨20230703, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00136#art_14__para_1: rinvio_abrogato, "articolo 113 comma 2 del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_25G00136_art_14__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00136#art_1__para_1: rinvio_abrogato, "articolo 113, comma 3, del decreto legislativo 18 aprile 2016 n. 50" -/
theorem v2_25G00136_art_1__para_1_rinvio : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00136#art_2__para_2: rinvio_abrogato, "articolo 113, comma 2, del Codice dei contratti pubblici" -/
theorem v2_25G00136_art_2__para_2_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00136#art_3__para_3: rinvio_abrogato, "articolo 113, comma 3, del Codice dei contratti pubblici" -/
theorem v2_25G00136_art_3__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00136#art_5__para_1: rinvio_abrogato, "articolo 31 del codice dei contratti pubblici" -/
theorem v2_25G00136_art_5__para_1_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00136#art_6__para_3: rinvio_abrogato, "articolo 102 del codice dei contratti pubblici" -/
theorem v2_25G00136_art_6__para_3_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00136#art_7__para_5: rinvio_abrogato, "articolo 113, comma 5, del codice dei contratti pubblici" -/
theorem v2_25G00136_art_7__para_5_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00212#art_20__para_26: rinvio_abrogato, "articolo 113 del codice dei contratti pubblici" -/
theorem v2_25G00212_art_20__para_26_rinvio : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 25G00213#art_1__para_14-bis: rinvio_abrogato, "legge 7 agosto 1990, n. 230" -/
theorem v2_25G00213_art_1__para_14_bis_rinvio : (esitoAl ⟨20181230, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 26G00025#art_3__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 31 gennaio 1958, n. 136" -/
theorem v2_26G00025_art_3__para_1_rinvio : (esitoAl ⟨19890530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19890530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19890530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19890530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 26G00088#art_4__para_1: rinvio_abrogato, "articolo 162 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_26G00088_art_4__para_1_rinvio : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 26G00106#art_7__para_5: rinvio_abrogato, "articolo 3, comma 7, al codice delle pari opportunita' tra uomo e donna" -/
theorem v2_26G00106_art_7__para_5_rinvio : (esitoAl ⟨0, [⟨300, 20070514, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 26G00160#art_5__para_1: rinvio_abrogato, "art. 4 della legge 17 febbraio 1982, n. 41" -/
theorem v2_26G00160_art_5__para_1_rinvio : (esitoAl ⟨20040526, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050210, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050210, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 26G00206#art_2__para_1: rinvio_abrogato, "articolo 25, comma 1, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_26G00206_art_2__para_1_rinvio : (esitoAl ⟨0, [⟨2500, 20180810, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2500, 20180810, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 26G00207#art_1__para_1: rinvio_abrogato, "decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_26G00207_art_1__para_1_rinvio : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

end Dvns.RepertiV2
