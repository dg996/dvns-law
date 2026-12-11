import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.RepertiV2
open Dvns Dvns.Testo

/-- 000G0001#art_4__para_6: rinvio_abrogato, "a norma dell'articolo 20 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0001_art_4__para_6 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0001#art_5__para_1: rinvio_abrogato, "articoli 172 e seguenti del decreto del Presidente della Repubblica 29 dicembre 1973, n. 1" -/
theorem v2_000G0001_art_5__para_1 : (esitoAl ⟨0, [⟨17200, 20100315, []⟩]⟩ ⟨0, 17200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0002#art_4__para_3: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575, e successive modificazioni" -/
theorem v2_000G0002_art_4__para_3 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0002#art_4__para_4: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575, e successive modificazioni" -/
theorem v2_000G0002_art_4__para_4 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0002#art_6__para_1: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575, e successive modificazioni" -/
theorem v2_000G0002_art_6__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0010#art_15__para_1: rinvio_abrogato, "legge 30 dicembre 1971, n. 1204" -/
theorem v2_000G0010_art_15__para_1 : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0021#art_1__para_1: rinvio_abrogato, "articolo 7 della legge 4 novembre 1965, n. 1213" -/
theorem v2_000G0021_art_1__para_1 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0021#art_2__para_1: rinvio_abrogato, "articolo 48 della legge 4 novembre 1965, n. 1213" -/
theorem v2_000G0021_art_2__para_1 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0030#art_10__para_1: rinvio_abrogato, "articolo 12 del regio decreto 10 settembre 1923, n. 1955" -/
theorem v2_000G0030_art_10__para_1 : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0048#art_16__para_1: rinvio_abrogato, "articoli 22 e 24 della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0048_art_16__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0079#art_8__para_1: rinvio_abrogato, "Ai sensi dell'articolo 8 della legge 11 ottobre 1986, n. 713" -/
theorem v2_000G0079_art_8__para_1 : (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0079#art_8__para_2: rinvio_abrogato, "di cui al comma 15 del citato articolo 8 della legge n. 713 del 1986" -/
theorem v2_000G0079_art_8__para_2 : (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0092#art_7__para_1: rinvio_abrogato, "articolo 7, comma 1, della legge 30 dicembre 1971, n. 1204" -/
theorem v2_000G0092_art_7__para_1 : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0092#art_7__para_2: rinvio_abrogato, "di cui al decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_000G0092_art_7__para_2 : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0099#art_1__para_16: rinvio_abrogato, "ai sensi dell'articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0099_art_1__para_16 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0102#art_1__para_2: rinvio_abrogato, "se risultano conformi a quanto disposto dal decreto legislativo 12 dicembre 1996, n. 615" -/
theorem v2_000G0102_art_1__para_2 : (esitoAl ⟨20071106, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0102#art_2__para_4: rinvio_abrogato, "all'articolo 12 del decreto legislativo 12 novembre 1996, n. 614" -/
theorem v2_000G0102_art_2__para_4 : (esitoAl ⟨20010509, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0108#art_5__para_1: rinvio_abrogato, "ne e' tale da distinguerlo" -/
theorem v2_000G0108_art_5__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0124#art_6__para_1: rinvio_abrogato, "riconosciute ai fini della legge 30 luglio 1998, n. 281" -/
theorem v2_000G0124_art_6__para_1 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0134#art_3__para_1: rinvio_abrogato, "ai sensi dell'articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0134_art_3__para_1 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0142#art_9__para_1: rinvio_abrogato, "dal soggetto gestore del fondo di cui all'articolo 2 della legge 14 agosto 1971, n. 819" -/
theorem v2_000G0142_art_9__para_1 : (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20040122, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0151#art_2__para_1: rinvio_abrogato, "ai sensi della legge 24 dicembre 1986, n. 958" -/
theorem v2_000G0151_art_2__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0166#art_3__para_1: rinvio_abrogato, "articolo 19, commi 4 e seguenti, della legge 11 luglio 1978, n. 382" -/
theorem v2_000G0166_art_3__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0166#art_4__para_1: rinvio_abrogato, "articolo 19, commi 4 e seguenti, della legge 11 luglio 1978, n. 382" -/
theorem v2_000G0166_art_4__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_12__para_7: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15, e successive modifiche e integ" -/
theorem v2_000G0175_art_12__para_7 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_14__para_1: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0175_art_14__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_6__para_3: rinvio_abrogato, "resa ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0175_art_6__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_6__para_4: rinvio_abrogato, "della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0175_art_6__para_4 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_7__para_3: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15, e successive modifiche e integ" -/
theorem v2_000G0175_art_7__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0175#art_8__para_9: rinvio_abrogato, "ai sensi dell'articolo 4 della legge 4 gennaio 1968, n. 15, e successive modifiche e integ" -/
theorem v2_000G0175_art_8__para_9 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0179#art_4__para_2: rinvio_abrogato, "a norma della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0179_art_4__para_2 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0179#art_7__para_1: rinvio_abrogato, "della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0179_art_7__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0183#art_15__para_1: rinvio_abrogato, "nel rispetto delle disposizioni del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_000G0183_art_15__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_1__para_1: rinvio_abrogato, "recate dal decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_000G0199_art_1__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_2__para_1: rinvio_abrogato, "di cui al decreto legislativo 30 dicembre 1992, n. 536" -/
theorem v2_000G0199_art_2__para_1 : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0199#art_5__para_1: rinvio_abrogato, "articolo 6, comma 1, del decreto legislativo 30 dicembre 1992, n. 536" -/
theorem v2_000G0199_art_5__para_1 : (esitoAl ⟨20050819, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0200#art_1__para_1: rinvio_abrogato, "della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0200_art_1__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0217#art_9__para_1: rinvio_abrogato, "decreto legislativo3 agosto 1998" -/
theorem v2_000G0217_art_9__para_1 : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0227#art_1__para_4: rinvio_abrogato, "art. 1 della legge 11 luglio 1986, n. 390" -/
theorem v2_000G0227_art_1__para_4 : (esitoAl ⟨20050913, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0229#art_3__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 agosto 1982, n. 736" -/
theorem v2_000G0229_art_3__para_1 : (esitoAl ⟨20070202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0229#art_3__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 23 agosto 1982, n. 857" -/
theorem v2_000G0229_art_3__para_2 : (esitoAl ⟨20070202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0235#art_2__para_1: rinvio_abrogato, "non possono svolgersi in deroga alla legge 23 ottobre 1960, n. 1369" -/
theorem v2_000G0235_art_2__para_1 : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0235#art_3__para_1: rinvio_abrogato, "anche in deroga all'articolo 1 della legge 23 ottobre 1960, n. 1369" -/
theorem v2_000G0235_art_3__para_1 : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0237#art_7__para_1: rinvio_abrogato, "incarichi dingenziali" -/
theorem v2_000G0237_art_7__para_1 : (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20010330, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0246#art_16__para_2: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0246_art_16__para_2 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0246#art_16__para_3: rinvio_abrogato, "articolo 8 della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0246_art_16__para_3 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0246#art_18__para_1: rinvio_abrogato, "articolo 22 della legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0246_art_18__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 000G0365#art_13__para_2: rinvio_abrogato, "articolo 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0365_art_13__para_2 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0365#art_15__para_4: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0365_art_15__para_4 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 000G0369#art_20__para_8: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0369_art_20__para_8 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 000G0384#art_102__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_000G0384_art_102__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0384#art_44__para_1: rinvio_abrogato, "articolo 3 della legge 24 marzo 1942, n. 315" -/
theorem v2_000G0384_art_44__para_1 : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 000G0392#art_14__para_2: rinvio_abrogato, "articolo 3, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_000G0392_art_14__para_2 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0392#art_19__para_1: rinvio_abrogato, "dell'articolo 12 del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_000G0392_art_19__para_1 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0392#art_1__para_2: rinvio_abrogato, "articolo 20 della legge 15 marzo 1997, n. 59" -/
theorem v2_000G0392_art_1__para_2 : (esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 000G0392#art_21__para_3: rinvio_abrogato, "articoli da 37-bis a 38 della legge 11 febbraio 1994, n. 109" -/
theorem v2_000G0392_art_21__para_3 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0401#art_2__para_1: rinvio_abrogato, "articolo 10 del decreto-legge 23 dicembre 1976, n. 857" -/
theorem v2_000G0401_art_2__para_1 : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0401#art_7__para_1: rinvio_abrogato, "articolo 11 del decreto-legge 23 dicembre 1976, n. 857" -/
theorem v2_000G0401_art_7__para_1 : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0408#art_2__para_1: rinvio_abrogato, "articolo 4 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_000G0408_art_2__para_1 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0433#art_4__para_1: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15, e del decreto del Presidente della Repubblica " -/
theorem v2_000G0433_art_4__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0433#art_7__para_3: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15" -/
theorem v2_000G0433_art_7__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 000G0434#art_2__para_2: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_000G0434_art_2__para_2 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0002#art_1__para_1: rinvio_abrogato, "articolo 1 della legge 4 novembre 1965, n. 1213" -/
theorem v2_001G0002_art_1__para_1 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0004#art_3__para_1: rinvio_abrogato, "decreto legislativo 8 agosto 1991, n. 256" -/
theorem v2_001G0004_art_3__para_1 : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0017#art_1__para_2: rinvio_abrogato, "articolo 4, comma 11, della legge 4 novembre 1965, n. 1213" -/
theorem v2_001G0017_art_1__para_2 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0017#art_2__para_2: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15, e del decreto del Presidente della Repubblica " -/
theorem v2_001G0017_art_2__para_2 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0017#art_3__para_2: rinvio_abrogato, "resa ai sensi e per gli effetti della legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0017_art_3__para_2 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0084#art_8__para_5: rinvio_abrogato, "articolo 3 della legge 24 dicembre 1976, n. 898" -/
theorem v2_001G0084_art_8__para_5 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_12__para_1: rinvio_abrogato, "ai sensi della legge 31 maggio 1965, n. 575" -/
theorem v2_001G0088_art_12__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_19__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 29 aprile 1976, n. 431" -/
theorem v2_001G0088_art_19__para_1 : (esitoAl ⟨20000630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_24__para_1: rinvio_abrogato, "previste dalla legge 31 maggio 1965, n. 575" -/
theorem v2_001G0088_art_24__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0088#art_3__para_1: rinvio_abrogato, "dell'articolo 36 del regio decreto 17 agosto 1907, n. 642" -/
theorem v2_001G0088_art_3__para_1 : (esitoAl ⟨20100702, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100702, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0091#art_6__para_1: rinvio_abrogato, "articolo 19, comma 1, del decreto del Presidente della Repubblica 20 ottobre 1998, n. 428" -/
theorem v2_001G0091_art_6__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0091#art_7__para_2: rinvio_abrogato, "articolo 19, comma 1, del decreto del Presidente della Repubblica 20 ottobre 1998, n. 428" -/
theorem v2_001G0091_art_7__para_2 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0093#art_16__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0093_art_16__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0104#art_5__para_2: rinvio_abrogato, "decreto del Presidente della Repubblica 30 novembre 1979, n. 718" -/
theorem v2_001G0104_art_5__para_2 : (esitoAl ⟨20020904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0111#art_4__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0111_art_4__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0113#art_21__para_7: rinvio_abrogato, "legge 14 ottobre 1964, n. 1068" -/
theorem v2_001G0113_art_21__para_7 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0115#art_17__para_1: rinvio_abrogato, "legge 30 luglio 1990, n. 217" -/
theorem v2_001G0115_art_17__para_1 : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20250324, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0115#art_18__para_1: rinvio_abrogato, "articolo 1, comma 5, della legge 30 luglio 1990, n. 217" -/
theorem v2_001G0115_art_18__para_1 : (esitoAl ⟨20020530, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0116#art_5__para_12: rinvio_abrogato, "decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_001G0116_art_5__para_12 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0138#art_3__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0138_art_3__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_10__para_5: rinvio_abrogato, "Osservatorio nazionale sui rifiuti di cui all'articolo 26 del citato decreto legislativo n" -/
theorem v2_001G0148_art_10__para_5 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_18__para_1: rinvio_abrogato, "ai sensi della legge 4 gennaio 1968, n. 15, e successive modificazioni" -/
theorem v2_001G0148_art_18__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_18__para_2: rinvio_abrogato, "b) decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_18__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_7__para_2: rinvio_abrogato, "dall'articolo 26 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_7__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0148#art_7__para_3: rinvio_abrogato, "semplificazioni procedurali di attuazione del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0148_art_7__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0164#art_2__para_4: rinvio_abrogato, "a norma della legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0164_art_2__para_4 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0170#art_7__para_6: rinvio_abrogato, "articolo 10 della legge 30 dicembre 1971, n. 1204" -/
theorem v2_001G0170_art_7__para_6 : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 001G0315#art_1__para_6: rinvio_abrogato, "legge 28 settembre 1939, n. 1822" -/
theorem v2_001G0315_art_1__para_6 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_12__para_1: rinvio_abrogato, "articolo 4, comma 6, della legge 11 febbraio 1994, n. 109" -/
theorem v2_001G0325_art_12__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_24__para_1: rinvio_abrogato, "legge 5 agosto 1978, n. 468" -/
theorem v2_001G0325_art_24__para_1 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_3__para_2: rinvio_abrogato, "articolo 5, comma 7, della legge 11 febbraio 1994, n. 109" -/
theorem v2_001G0325_art_3__para_2 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0325#art_8__para_4: rinvio_abrogato, "articolo 6 della legge 5 agosto 1978, n. 468" -/
theorem v2_001G0325_art_8__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0332#art_1__para_1: rinvio_abrogato, "articolo 5 della legge 30 luglio 1998, n. 281" -/
theorem v2_001G0332_art_1__para_1 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0332#art_2__para_1: rinvio_abrogato, "articolo 1 della legge n. 281/1998" -/
theorem v2_001G0332_art_2__para_1 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0332#art_6__para_4: rinvio_abrogato, "articolo 5 della legge n. 281/1998" -/
theorem v2_001G0332_art_6__para_4 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0333#art_2__para_1: rinvio_abrogato, "articolo 7 della legge 30 luglio 1998, n. 281" -/
theorem v2_001G0333_art_2__para_1 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0335#art_23__para_1: rinvio_abrogato, "articolo 22 della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0335_art_23__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0335#art_9__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0335_art_9__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0337#art_3__para_1: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0337_art_3__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0337#art_3__para_6: rinvio_abrogato, "articolo 15, commi 1 e 2, della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0337_art_3__para_6 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0337#art_4__para_1: rinvio_abrogato, "articoli 2 e 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0337_art_4__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0343#art_13__para_1: rinvio_abrogato, "con le procedure di cui al comma 2" -/
theorem v2_001G0343_art_13__para_1 : (esitoAl ⟨0, [⟨1300, 20060424, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0349#art_3__para_1: rinvio_abrogato, "legge n. 675/1996" -/
theorem v2_001G0349_art_3__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0353#art_3__para_3: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_001G0353_art_3__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_1__para_1: rinvio_abrogato, "articolo 8 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_001G0360_art_1__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_1__para_5: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_1__para_5 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_2__para_1: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_2__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0360#art_6__para_1: rinvio_abrogato, "decreto legislativo n. 230/1995" -/
theorem v2_001G0360_art_6__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0392#art_4__para_3: rinvio_abrogato, "Comitato dei Ministri di cui all'articolo 4 della legge 18 maggio 1989, n. 183" -/
theorem v2_001G0392_art_4__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0411#art_11__para_5: rinvio_abrogato, "in conformita' agli articoli 15 e 27 della legge 31 dicembre 1996, n. 675" -/
theorem v2_001G0411_art_11__para_5 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0411#art_1__para_1: rinvio_abrogato, "a norma dell'articolo 6 del decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_001G0411_art_1__para_1 : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 20050907, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 001G0429#art_7__para_1: rinvio_abrogato, "articolo 47 del decreto del Presidente della Repubblica 21 dicembre 1999, n. 554" -/
theorem v2_001G0429_art_7__para_1 : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0429#art_82__para_9: rinvio_abrogato, "decreto del Presidente della Repubblica n. 384 del 1978" -/
theorem v2_001G0429_art_82__para_9 : (esitoAl ⟨19960724, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0438#art_4__para_5: rinvio_abrogato, "individuate ai sensi del decreto legislativo 17 agosto 1999, n. 334" -/
theorem v2_001G0438_art_4__para_5 : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0438#art_6__para_1: rinvio_abrogato, "indicati nell'articolo 1 del decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_001G0438_art_6__para_1 : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0447#art_10__para_4: rinvio_abrogato, "iscritti al registro dei revisori contabili di cui all'articolo 1 del decreto legislativo " -/
theorem v2_001G0447_art_10__para_4 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_1__para_1: rinvio_abrogato, "le procedure individuate sulla base del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_1__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_2__para_3: rinvio_abrogato, "ed in particolare dal decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_2__para_3 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0462#art_4__para_1: rinvio_abrogato, "sulla base degli articoli 13 e 14 del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_001G0462_art_4__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0468#art_5__para_1: rinvio_abrogato, "enti creditizi e finanziari di cui al decreto legislativo 27 gennaio 1992, n. 87" -/
theorem v2_001G0468_art_5__para_1 : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0474#art_3__para_1: rinvio_abrogato, "ai fini di cui all'articolo 224 del decreto del Presidente della Repubblica 21 dicembre 19" -/
theorem v2_001G0474_art_3__para_1 : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0489#art_2__para_2: rinvio_abrogato, "articolo 11 del decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_001G0489_art_2__para_2 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0506#art_3__para_1: rinvio_abrogato, "articolo 18, comma 1, lettera n) del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0506_art_3__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0506#art_5__para_2: rinvio_abrogato, "articolo 17, comma 6-bis, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_001G0506_art_5__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0518#art_1__para_1: rinvio_abrogato, "Ferme restando le definizioni previste nell'articolo 1 del decreto legislativo 28 luglio 2" -/
theorem v2_001G0518_art_1__para_1 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 001G0518#art_3__para_1: rinvio_abrogato, "di cui all'articolo 4 della legge 30 luglio 1998, n. 281" -/
theorem v2_001G0518_art_3__para_1 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0021#art_7__para_1: rinvio_abrogato, "dell'articolo 116 della legge 10 aprile 1954, n. 113, e dell'articolo 1 della legge 27 feb" -/
theorem v2_002G0021_art_7__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0028#art_4__para_2: rinvio_abrogato, "articolo 7, comma 2, punto 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0028_art_4__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0080#art_1__para_1: rinvio_abrogato, "articolo 70 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_002G0080_art_1__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0080#art_2__para_1: rinvio_abrogato, "articolo 83, comma 5 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_002G0080_art_2__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0084#art_2__para_7: rinvio_abrogato, "articolo 1, comma 4, della legge del 20 gennaio 1999, n. 9" -/
theorem v2_002G0084_art_2__para_7 : (esitoAl ⟨20030328, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0084#art_2__para_8: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_002G0084_art_2__para_8 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0090#art_1__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 103" -/
theorem v2_002G0090_art_1__para_1 : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0099#art_1__para_8: rinvio_abrogato, "ai sensi della legge 16 marzo 1988, n. 88" -/
theorem v2_002G0099_art_1__para_8 : (esitoAl ⟨20050527, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0099#art_2__para_1: rinvio_abrogato, "si applica il disposto dell'articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n" -/
theorem v2_002G0099_art_2__para_1 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0130#art_1__para_6: rinvio_abrogato, "di cui all'articolo 67 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_002G0130_art_1__para_6 : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0134#art_1__para_1: rinvio_abrogato, "autorizzate ai sensi della legge 30 ottobre 1940, n. 1636" -/
theorem v2_002G0134_art_1__para_1 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0144#art_2__para_1: rinvio_abrogato, "ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0144_art_2__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0170#art_10__para_5: rinvio_abrogato, "si provvede ai sensi dell'articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. " -/
theorem v2_002G0170_art_10__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0170#art_2__para_3: rinvio_abrogato, "di cui all'articolo 46, comma 1, del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_002G0170_art_2__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_19__para_2: rinvio_abrogato, "programmazione triennale di cui all'articolo 14 della legge 11 febbraio 1994, n. 109" -/
theorem v2_002G0205_art_19__para_2 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_1__para_2: rinvio_abrogato, "articolo 5 della legge 30 luglio 1998, n. 281" -/
theorem v2_002G0205_art_1__para_2 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_37__para_4: rinvio_abrogato, "si applicano le disposizioni di cui al decreto legislativo 17 marzo 1995, n. 158" -/
theorem v2_002G0205_art_37__para_4 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_39__para_5: rinvio_abrogato, "articolo 7, comma 2, lettera f), del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_002G0205_art_39__para_5 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_3__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica 19 settembre 1997, n. 318" -/
theorem v2_002G0205_art_3__para_3 : (esitoAl ⟨20030801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_7__para_4: rinvio_abrogato, "regolamento di cui al decreto del Presidente della Repubblica 21 dicembre 1999, n. 554" -/
theorem v2_002G0205_art_7__para_4 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0205#art_7__para_5: rinvio_abrogato, "articolo 6, comma 1, della legge 11 febbraio 1994, n. 109" -/
theorem v2_002G0205_art_7__para_5 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 002G0278#art_9__para_4: rinvio_abrogato, "legge 31 dicembre 1996, n. 675" -/
theorem v2_002G0278_art_9__para_4 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0302#art_10__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera c), della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0302_art_10__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0320#art_27__para_6: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0320_art_27__para_6 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 002G0326#art_26__para_2: rinvio_abrogato, "di cui all'articolo 7 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_002G0326_art_26__para_2 : (esitoAl ⟨0, [⟨700, 20091201, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 002G0326#art_32__para_2: rinvio_abrogato, "di cui all'articolo 25 della legge 5 agosto 1978, n. 468" -/
theorem v2_002G0326_art_32__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0008#art_2__para_4: rinvio_abrogato, "decreto del Presidente della Repubblica 17 agosto 1999, n. 334" -/
theorem v2_003G0008_art_2__para_4 : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_1__para_1: rinvio_abrogato, "ai sensi dell'articolo 22 della legge 31 dicembre 1996, n. 675" -/
theorem v2_003G0027_art_1__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_3__para_1: rinvio_abrogato, "legge n. 675 del 1996 e del decreto legislativo n. 135 del 1999" -/
theorem v2_003G0027_art_3__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_5__para_1: rinvio_abrogato, "alle norme di cui alla legge n. 675 del 1996" -/
theorem v2_003G0027_art_5__para_1 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_5__para_2: rinvio_abrogato, "articolo 5 della legge n. 675 del 1996" -/
theorem v2_003G0027_art_5__para_2 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_5__para_4: rinvio_abrogato, "articolo 23, comma 4, della legge n. 675 del 1996" -/
theorem v2_003G0027_art_5__para_4 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_6__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica n. 513 del 1997" -/
theorem v2_003G0027_art_6__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0027#art_6__para_6: rinvio_abrogato, "articolo 3, commi 4 e 5, del decreto legislativo n. 135 del 1999" -/
theorem v2_003G0027_art_6__para_6 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0030#art_1__para_2: rinvio_abrogato, "della legge 31 dicembre 1996, n. 675, e successive modificazioni" -/
theorem v2_003G0030_art_1__para_2 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0032#art_1__para_5: rinvio_abrogato, "articolo 2, commi 3, 4 e 5, del decreto legislativo 20 agosto 2002, n. 190" -/
theorem v2_003G0032_art_1__para_5 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0069#art_11__para_1: rinvio_abrogato, "articolo 30, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0069_art_11__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0069#art_12__para_1: rinvio_abrogato, "articolo 30, commi 3 e 4, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0069_art_12__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0069#art_3__para_1: rinvio_abrogato, "articolo 2, comma 2, lettera a), della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0069_art_3__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0092#art_1__para_2: rinvio_abrogato, "dall'articolo 1 del decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_003G0092_art_1__para_2 : (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0092#art_2__para_1: rinvio_abrogato, "articolo 2, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0092_art_2__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0111#art_1__para_1: rinvio_abrogato, "ai sensi dell'articolo 7, comma 2, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0111_art_1__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050419, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050419, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050419, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0121#art_32__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0121_art_32__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0126#art_4__para_6: rinvio_abrogato, "ai sensi del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0126_art_4__para_6 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0129#art_1__para_1: rinvio_abrogato, "dell'articolo 18 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0129_art_1__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0129#art_3__para_1: rinvio_abrogato, "comma 4 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0129_art_3__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0131#art_1__para_1: rinvio_abrogato, "articolo 18 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0131_art_1__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0131#art_1__para_2: rinvio_abrogato, "articolo 18, comma 1, della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0131_art_1__para_2 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0131#art_6__para_5: rinvio_abrogato, "comma 4 della legge n. 109/1994" -/
theorem v2_003G0131_art_6__para_5 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0148#art_10__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 17 maggio 2001, n. 287" -/
theorem v2_003G0148_art_10__para_6 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0148#art_2__para_5: rinvio_abrogato, "articolo 3, comma 4, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0148_art_2__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0148#art_7__para_2: rinvio_abrogato, "articolo 3, comma 4, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0148_art_7__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0153#art_4__para_5: rinvio_abrogato, "agli articoli 25 e 30 della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0153_art_4__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0171#art_12__para_1: rinvio_abrogato, "regio decreto 11 luglio 1941, n. 1161" -/
theorem v2_003G0171_art_12__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0198#art_3__para_2: rinvio_abrogato, "decreto legislativo 3 agosto 1998, n. 314" -/
theorem v2_003G0198_art_3__para_2 : (esitoAl ⟨20110614, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0199#art_3__para_1: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_003G0199_art_3__para_1 : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0199#art_3__para_3: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_003G0199_art_3__para_3 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0203#art_4__para_1: rinvio_abrogato, "zuccheri disciplinati dalla legge 31 marzo 1980, n. 139" -/
theorem v2_003G0203_art_4__para_1 : (esitoAl ⟨20040220, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0203#art_5__para_1: rinvio_abrogato, "e' disciplinata dal decreto legislativo 27 gennaio 1992, n. 109" -/
theorem v2_003G0203_art_5__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0212#art_6__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0212_art_6__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0216#art_1__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_003G0216_art_1__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_10__para_3: rinvio_abrogato, "articolo 9, commi 1 e 2, del decreto legislativo 31 marzo 1998, n. 123" -/
theorem v2_003G0221_art_10__para_3 : (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20251127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_14__para_1: rinvio_abrogato, "decreto legislativo 24 febbraio 1997, n. 89" -/
theorem v2_003G0221_art_14__para_1 : (esitoAl ⟨20030409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0221#art_3__para_1: rinvio_abrogato, "regio decreto 11 luglio 1941, n. 1161, e alla legge 24 ottobre 1977, n. 801" -/
theorem v2_003G0221_art_3__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20070803, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0227#art_13__para_8: rinvio_abrogato, "articoli 55 e 55-bis del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0227_art_13__para_8 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0228#art_4__para_2: rinvio_abrogato, "articolo 26 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_003G0228_art_4__para_2 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0229#art_9__para_7: rinvio_abrogato, "decreto legislativo 3 marzo 1993, n. 92" -/
theorem v2_003G0229_art_9__para_7 : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0232#art_12__para_2: rinvio_abrogato, "regio decreto del 17 gennaio 1926, n. 177" -/
theorem v2_003G0232_art_12__para_2 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0245#art_1__para_6: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n.468" -/
theorem v2_003G0245_art_1__para_6 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0250#art_10__para_7: rinvio_abrogato, "decreto legislativo 19 novembre 1998, n. 432" -/
theorem v2_003G0250_art_10__para_7 : (esitoAl ⟨20081119, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0250#art_13__para_4: rinvio_abrogato, "decreto legislativo 4 agosto 1999, n. 336" -/
theorem v2_003G0250_art_13__para_4 : (esitoAl ⟨20060316, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_2__para_2: rinvio_abrogato, "articolo 32 del regio decreto 20 settembre 1934, n. 2011" -/
theorem v2_003G0254_art_2__para_2 : (esitoAl ⟨20250407, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_7__para_1: rinvio_abrogato, "legge 23 ottobre 1960, n. 1369" -/
theorem v2_003G0254_art_7__para_1 : (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0254#art_9__para_1: rinvio_abrogato, "decreto legislativo 19 settembre 1994, n. 626 e successive modificazioni" -/
theorem v2_003G0254_art_9__para_1 : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030910, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0282#art_10__para_1: rinvio_abrogato, "decreto legislativo 5 febbraio 1997, n. 22, con le modalita'" -/
theorem v2_003G0282_art_10__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 003G0287#art_2__para_2: rinvio_abrogato, "le disposizioni della legge n. 575 del 1965" -/
theorem v2_003G0287_art_2__para_2 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0287#art_6__para_3: rinvio_abrogato, "articolo 2-undecies, comma 2, lettera a) della legge n. 575 del 1965" -/
theorem v2_003G0287_art_6__para_3 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0311#art_1__para_1: rinvio_abrogato, "per decreto legislativo, il decreto legislativo 25 gennaio 1992, n. 74" -/
theorem v2_003G0311_art_1__para_1 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0312#art_1__para_3: rinvio_abrogato, "dell'articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0312_art_1__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0356#art_3__para_2: rinvio_abrogato, "ai sensi degli articoli 2 e 3 del decreto legislativo 30 gennaio 1999, n. 36" -/
theorem v2_003G0356_art_3__para_2 : (esitoAl ⟨20030903, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030903, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0363#art_2__para_1: rinvio_abrogato, "all'articolo 5 della legge 3 giugno 1981, n. 308" -/
theorem v2_003G0363_art_2__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0363#art_4__para_3: rinvio_abrogato, "dell'articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0363_art_4__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0371#art_1__para_2: rinvio_abrogato, "programmazione triennale di cui all'articolo 14 della legge 11 febbraio 1994, n. 109" -/
theorem v2_003G0371_art_1__para_2 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0393#art_7__para_5: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0393_art_7__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 003G0393#art_7__para_6: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_003G0393_art_7__para_6 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0014#art_3__para_4: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0014_art_3__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0039#art_4__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0039_art_4__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0066#art_142__para_1: rinvio_abrogato, "articolo 2, commi 2 e 6, del decreto legislativo 18 maggio 2001, n. 227" -/
theorem v2_004G0066_art_142__para_1 : (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20180403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0066#art_183__para_5: rinvio_abrogato, "articolo 13 della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0066_art_183__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0069#art_1__para_1: rinvio_abrogato, "articolo 4, comma 2, del decreto del Presidente della Repubblica 11 maggio 1999, n. 267" -/
theorem v2_004G0069_art_1__para_1 : (esitoAl ⟨20071219, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0070#art_11__para_4: rinvio_abrogato, "ai sensi dell'articolo 4, comma 1, lettera f), del codice in materia di protezione dei dat" -/
theorem v2_004G0070_art_11__para_4 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0070#art_34__para_1: rinvio_abrogato, "ai sensi dell'articolo 59 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 2" -/
theorem v2_004G0070_art_34__para_1 : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0077#art_46__para_2: rinvio_abrogato, "articolo 1 del regio decreto 30 dicembre 1923, n. 3278" -/
theorem v2_004G0077_art_46__para_2 : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0082#art_2__para_1: rinvio_abrogato, "si applica il decreto legislativo 27 gennaio 1992, n. 109, e successive modificazioni" -/
theorem v2_004G0082_art_2__para_1 : (esitoAl ⟨20171215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0097#art_2__para_5: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0097_art_2__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0103#art_1__para_5: rinvio_abrogato, "fatto salvo quanto previsto agli articoli 14, 15, 16 e 17 del decreto legislativo 9 aprile" -/
theorem v2_004G0103_art_1__para_5 : (esitoAl ⟨0, [⟨1400, 20240325, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1500, 20240325, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1700, 20240325, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0124#art_1__para_1: rinvio_abrogato, "di cui all'articolo 10 del decreto legislativo 12 febbraio 1993, n. 39" -/
theorem v2_004G0124_art_1__para_1 : (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0124#art_5__para_1: rinvio_abrogato, "lettera i) del comma 1 dell'articolo 4 del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_004G0124_art_5__para_1 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0127#art_7__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0127_art_7__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_13__para_2: rinvio_abrogato, "decreto legislativo 23 febbraio 2002, n. 10" -/
theorem v2_004G0131_art_13__para_2 : (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_10-bis: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_004G0131_art_14__para_10_bis : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_13-quinquies: rinvio_abrogato, "decreto legislativo 6 settembre 2001, n. 368" -/
theorem v2_004G0131_art_14__para_13_quinquies : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0131#art_14__para_9: rinvio_abrogato, "articolo 3, comma 4, del decreto del Presidente della Repubblica 28 marzo 2000, n. 450" -/
theorem v2_004G0131_art_14__para_9 : (esitoAl ⟨20050323, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0135#art_17__para_5-bis: rinvio_abrogato, "articolo 7, secondo comma, numero 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0135_art_17__para_5_bis : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0137#art_4__para_1: rinvio_abrogato, "articolo 20 del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_004G0137_art_4__para_1 : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0142#art_11__para_1: rinvio_abrogato, "8 luglio 1998, n. 277, e 16 marzo 1999, n. 146" -/
theorem v2_004G0142_art_11__para_1 : (esitoAl ⟨20030708, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0224#art_10__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0224_art_10__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0234#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_004G0234_art_5__para_1 : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0240#art_16__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0240_art_16__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0251#art_3__para_1: rinvio_abrogato, "legge 31 maggio 1965, n. 575" -/
theorem v2_004G0251_art_3__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0267#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera g), della legge 3 maggio 2004, n. 112" -/
theorem v2_004G0267_art_1__para_1 : (esitoAl ⟨0, [⟨200, 20050731, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0269#art_5__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0269_art_5__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0271#art_4__para_3: rinvio_abrogato, "articolo 30, commi 4 e 5, del decreto legislativo 28 febbraio 2001, n. 83" -/
theorem v2_004G0271_art_4__para_3 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0271#art_4__para_4: rinvio_abrogato, "articolo 35, commi 2 e 3, del decreto legislativo 12 maggio 1995, n. 198" -/
theorem v2_004G0271_art_4__para_4 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0271#art_6__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0271_art_6__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0272#art_1__para_33: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0272_art_1__para_33 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0272#art_1__para_43: rinvio_abrogato, "articolo 11, comma 3, della legge 5 agosto 1978, n. 468" -/
theorem v2_004G0272_art_1__para_43 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0275#art_2__para_6: rinvio_abrogato, "del decreto del Presidente della Repubblica 28 luglio 1999, n. 318" -/
theorem v2_004G0275_art_2__para_6 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0281#art_15__para_1: rinvio_abrogato, "ai sensi dell'articolo 10 del decreto del Presidente della Repubblica 28 dicembre 2000, n." -/
theorem v2_004G0281_art_15__para_1 : (esitoAl ⟨0, [⟨1000, 20050307, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20050307, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0300#art_2__para_1: rinvio_abrogato, "ai sensi dell'articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 2" -/
theorem v2_004G0300_art_2__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 004G0321#art_1__para_6: rinvio_abrogato, "ai sensi dell'articolo 2 del decreto del Presidente della Repubblica 31 gennaio 1996, n. 1" -/
theorem v2_004G0321_art_1__para_6 : (esitoAl ⟨0, [⟨200, 20110623, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 004G0348#art_2__para_7: rinvio_abrogato, "articoli 7, 8, 9 e 9-bis" -/
theorem v2_004G0348_art_2__para_7 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0017#art_12__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica 27 aprile 1955, n. 547" -/
theorem v2_005G0017_art_12__para_6 : (esitoAl ⟨20080409, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0017#art_6__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica del 20 ottobre 1998, n. 403" -/
theorem v2_005G0017_art_6__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0097#art_9__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo n. 39 del 1993" -/
theorem v2_005G0097_art_9__para_1 : (esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0100#art_5__para_2: rinvio_abrogato, "con il contratto di apprendistato di cui all'articolo 48 del decreto legislativo 10 settem" -/
theorem v2_005G0100_art_5__para_2 : (esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0104#art_13-bis__para_1: rinvio_abrogato, "articolo 12, comma 6, del decreto legislativo 18 maggio 2018, n. 65" -/
theorem v2_005G0104_art_13_bis__para_1 : (esitoAl ⟨20240904, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0104#art_46__para_1: rinvio_abrogato, "di cui all'articolo 4, comma 1, lettere d) ed e), del decreto legislativo 30 giugno 2003, " -/
theorem v2_005G0104_art_46__para_1 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0104#art_64__para_2-quinquies: rinvio_abrogato, "ai sensi dell'articolo 17 del decreto legislativo 9 aprile 2003, n. 70" -/
theorem v2_005G0104_art_64__para_2_quinquies : (esitoAl ⟨0, [⟨1700, 20240325, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 005G0115#art_1__para_2: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0115_art_1__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0125#art_5__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0125_art_5__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0143#art_7__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0143_art_7__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0155#art_28__para_6: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_005G0155_art_28__para_6 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0176#art_14__para_6: rinvio_abrogato, "ai sensi dell'articolo 2 della legge 31 maggio 1965, n. 575" -/
theorem v2_005G0176_art_14__para_6 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0180#art_5__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0180_art_5__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0186#art_2__para_5: rinvio_abrogato, "legge 11 ottobre 1986, n. 713" -/
theorem v2_005G0186_art_2__para_5 : (esitoAl ⟨20151204, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0186#art_3__para_1: rinvio_abrogato, "legge 19 gennaio 1955, n. 25" -/
theorem v2_005G0186_art_3__para_1 : (esitoAl ⟨20110914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0187#art_7__para_6: rinvio_abrogato, "legge 30 luglio 1998, n. 281" -/
theorem v2_005G0187_art_7__para_6 : (esitoAl ⟨20050906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0207#art_4__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0207_art_4__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0212#art_13__para_1: rinvio_abrogato, "si applicano le disposizioni contenute nel decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_005G0212_art_13__para_1 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0212#art_2__para_1: rinvio_abrogato, "ai sensi dell'articolo 3, commi da 2 a 7, del decreto legislativo 2 aprile 2002, n. 74" -/
theorem v2_005G0212_art_2__para_1 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0238#art_26__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0238_art_26__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0240#art_2__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0240_art_2__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0248#art_5__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0248_art_5__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0252#art_1__para_3: rinvio_abrogato, "articolo 5, comma 1, della legge 11 marzo 1926, n. 416" -/
theorem v2_005G0252_art_1__para_3 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0274#art_9__para_1: rinvio_abrogato, "articolo 10 del decreto legislativo n. 358 del 1992" -/
theorem v2_005G0274_art_9__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_57__para_1: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0279_art_57__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_57__para_2: rinvio_abrogato, "articolo 19, comma 3, della legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0279_art_57__para_2 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_58__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 157" -/
theorem v2_005G0279_art_58__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 005G0279#art_59__para_1: rinvio_abrogato, "articolo 7 della legge 11 febbraio 1994, n. 109" -/
theorem v2_005G0279_art_59__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 005G0301#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_005G0301_art_3__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0007#art_6__para_1: rinvio_abrogato, "articolo 1 della legge 15 ottobre 1990, n. 295" -/
theorem v2_006G0007_art_6__para_1 : (esitoAl ⟨20240503, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0016#art_3__para_13: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0016_art_3__para_13 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0092#art_1__para_10: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0092_art_1__para_10 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0097#art_4__para_5: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0097_art_4__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0113#art_2__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0113_art_2__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0117#art_10__para_1: rinvio_abrogato, "legge 9 febbraio 1963, n. 59" -/
theorem v2_006G0117_art_10__para_1 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0117#art_16__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0117_art_16__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0117#art_6__para_1: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423" -/
theorem v2_006G0117_art_6__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0122#art_1__para_5: rinvio_abrogato, "articolo 11, comma 3, lettera f), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0122_art_1__para_5 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0138#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0138_art_3__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 006G0179#art_7__para_3: rinvio_abrogato, "ai sensi dell'articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_006G0179_art_7__para_3 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0182#art_4__para_2: rinvio_abrogato, "articolo 51, comma 4, della legge 7 dicembre 1997, n. 449" -/
theorem v2_006G0182_art_4__para_2 : (esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0182#art_5__para_1: rinvio_abrogato, "articolo 51, comma 4, della legge n. 449 del 1997" -/
theorem v2_006G0182_art_5__para_1 : (esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 006G0190#art_4__para_2: rinvio_abrogato, "legge 27 dicembre 1956, n. 1423, o della legge 31 maggio 1965, n. 575" -/
theorem v2_006G0190_art_4__para_2 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0202#art_1__para_1: rinvio_abrogato, "articolo 33 del decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_006G0202_art_1__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20140304, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100629, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0205#art_2__para_6: rinvio_abrogato, "articolo 4, lettera d) e lettera e) del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_006G0205_art_2__para_6 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_3__para_1: rinvio_abrogato, "articoli 3 e 11 del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_3__para_1 : (esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_5__para_1: rinvio_abrogato, "articoli 7, 8, 9 e 10 del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_5__para_1 : (esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨800, 20180810, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨900, 20180810, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 20180810, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0205#art_7__para_1: rinvio_abrogato, "articolo 4, comma 1, lettera a) del decreto legislativo n. 196 del 2003" -/
theorem v2_006G0205_art_7__para_1 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0209#art_7__para_3: rinvio_abrogato, "articoli 28, 29 e 30 della legge 10 febbraio 1992, n. 164" -/
theorem v2_006G0209_art_7__para_3 : (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100408, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161212, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0218#art_1__para_1: rinvio_abrogato, "articolo 11, comma 1, del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_006G0218_art_1__para_1 : (esitoAl ⟨0, [⟨1100, 20160826, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 006G0218#art_2__para_1: rinvio_abrogato, "articolo 1 del decreto legislativo 24 luglio 1992, n. 358" -/
theorem v2_006G0218_art_2__para_1 : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 006G0223#art_10__para_4: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_006G0223_art_10__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 007G0003#art_1__para_1: rinvio_abrogato, "articoli 20, comma 2, e 21, comma 2, del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_007G0003_art_1__para_1 : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0010#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0010_art_3__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0016#art_13__para_6: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0016_art_13__para_6 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0018#art_6__para_1: rinvio_abrogato, "Le misure di prevenzione di cui alle leggi 27 dicembre 1956, n. 1423, e 31 maggio 1965, n." -/
theorem v2_007G0018_art_6__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0022#art_3__para_7: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0022_art_3__para_7 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0024#art_9__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0024_art_9__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 007G0130#art_6__para_7: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0130_art_6__para_7 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0139#art_29__para_4: rinvio_abrogato, "articolo 17 del codice dei contratti pubblici relativi a lavori, servizi e forniture, di c" -/
theorem v2_007G0139_art_29__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0139#art_9__para_9: rinvio_abrogato, "articolo 17, comma 3, del codice dei contratti pubblici relativi a lavori, servizi e forni" -/
theorem v2_007G0139_art_9__para_9 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0170#art_10__para_3: rinvio_abrogato, "decreto del Presidente della Repubblica del 10 novembre 1997, n. 513" -/
theorem v2_007G0170_art_10__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0170#art_3__para_5: rinvio_abrogato, "ai sensi dell'articolo 90 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_007G0170_art_3__para_5 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0173#art_1__para_2: rinvio_abrogato, "in conformita' all'articolo 5, comma 5, della legge 29 marzo 2001, n. 135" -/
theorem v2_007G0173_art_1__para_2 : (esitoAl ⟨20110523, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0174#art_34__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0174_art_34__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0183#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0183_art_3__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0185#art_1__para_1: rinvio_abrogato, "in attuazione degli articoli 20, comma 2, e 21, comma 2, del decreto legislativo 30 giugno" -/
theorem v2_007G0185_art_1__para_1 : (esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2100, 20180810, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0201#art_1__para_3: rinvio_abrogato, "ai sensi dell'articolo 14, comma 2, del decreto legislativo 25 luglio 2005, n. 151" -/
theorem v2_007G0201_art_1__para_3 : (esitoAl ⟨0, [⟨1400, 20140314, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 0, [(600, 20140314)]⟩]⟩ ⟨0, 1300, 600, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 0, [(700, 20140314)]⟩]⟩ ⟨0, 1300, 700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0201#art_1__para_4: rinvio_abrogato, "di cui agli articoli 10, comma 1, 11, comma 1 e 12, comma 4, del decreto legislativo 25 lu" -/
theorem v2_007G0201_art_1__para_4 : (esitoAl ⟨0, [⟨1000, 0, [(100, 20140314)]⟩]⟩ ⟨0, 1000, 100, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1000, 0, [(100, 20140314)]⟩]⟩ ⟨0, 1000, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0201#art_3__para_4: rinvio_abrogato, "ai sensi degli articoli 10, comma 1, e 20, comma 4, del decreto legislativo 25 luglio 2005" -/
theorem v2_007G0201_art_3__para_4 : (esitoAl ⟨0, [⟨1000, 0, [(100, 20140314)]⟩]⟩ ⟨0, 1000, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0201#art_5__para_1: rinvio_abrogato, "del decreto legislativo n. 151, del 2005" -/
theorem v2_007G0201_art_5__para_1 : (esitoAl ⟨0, [⟨1900, 20140314, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 007G0201#art_6__para_1: rinvio_abrogato, "i dati previsti ai commi 6 e 7 dell'articolo 13 del decreto legislativo 25 luglio 2005, n." -/
theorem v2_007G0201_art_6__para_1 : (esitoAl ⟨0, [⟨1300, 0, [(600, 20140314)]⟩]⟩ ⟨0, 1300, 600, 20261208⟩ = .commaGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1300, 0, [(700, 20140314)]⟩]⟩ ⟨0, 1300, 700, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 007G0224#art_59__para_1: rinvio_abrogato, "articolo 2, comma 4, della legge 29 marzo 2001 n. 135" -/
theorem v2_007G0224_art_59__para_1 : (esitoAl ⟨20110523, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0231#art_3__para_1: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0231_art_3__para_1 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0259#art_28__para_2: rinvio_abrogato, "ai sensi dell'articolo 8 del decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_007G0259_art_28__para_2 : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0259#art_28__para_3: rinvio_abrogato, "nell'ambito delle convenzioni di cui all'articolo 8 del decreto legislativo 30 maggio 2005" -/
theorem v2_007G0259_art_28__para_3 : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0259#art_29__para_2: rinvio_abrogato, "all'articolo 5 del decreto legislativo 30 maggio 2005, n. 140" -/
theorem v2_007G0259_art_29__para_2 : (esitoAl ⟨20150818, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0266#art_1__para_34: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0266_art_1__para_34 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0266#art_1__para_90: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0266_art_1__para_90 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 007G0267#art_10__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_007G0267_art_10__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0008#art_27__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_008G0008_art_27__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0012#art_15__para_1: rinvio_abrogato, "articolo 5 della legge 10 dicembre 1973, n. 804" -/
theorem v2_008G0012_art_15__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0012#art_8__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 18 luglio 1986, n. 545" -/
theorem v2_008G0012_art_8__para_1 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0019#art_2__para_1: rinvio_abrogato, "commi 13, 14 e 15 dell'articolo 43 del decreto legislativo 3" -/
theorem v2_008G0019_art_2__para_1 : (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0032#art_2__para_1: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_008G0032_art_2__para_1 : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_3__para_1: rinvio_abrogato, "del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_3__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_3__para_3: rinvio_abrogato, "articolo 6, comma 9, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_3__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_4__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 25 gennaio 2000, n. 34" -/
theorem v2_008G0040_art_4__para_1 : (esitoAl ⟨19940211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19940211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19940211, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_4__para_3: rinvio_abrogato, "articolo 6, comma 11, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_4__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_5__para_2: rinvio_abrogato, "articolo 6, comma 7, lettera m), del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0040_art_5__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0040#art_5__para_4: rinvio_abrogato, "articolo 10, comma 5, del decreto del Presidente della Repubblica 25 gennaio 2000, n. 34" -/
theorem v2_008G0040_art_5__para_4 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20101005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0044#art_39__para_8: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0044_art_39__para_8 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0056#art_1__para_1: rinvio_abrogato, "articolo 1 della legge 27 dicembre 1956, n. 1423" -/
theorem v2_008G0056_art_1__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0056#art_2__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0056_art_2__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0057#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 2, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0057_art_1__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0057#art_1__para_5: rinvio_abrogato, "articolo 11-bis della legge 4 febbraio 2005, n. 11" -/
theorem v2_008G0057_art_1__para_5 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0057#art_1__para_6: rinvio_abrogato, "articolo 11, comma 8, della legge 4 febbraio 2005, n. 11" -/
theorem v2_008G0057_art_1__para_6 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 008G0135#art_39__para_11: rinvio_abrogato, "trovano applicazione gli articoli 14, 33, 34, 35, 36, 37, 38, 39, 40 del decreto legislati" -/
theorem v2_008G0135_art_39__para_11 : (esitoAl ⟨0, [⟨3300, 20150615, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3400, 20150615, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3500, 20150615, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3600, 20150615, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3700, 20150615, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3800, 20150615, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3900, 20150615, []⟩]⟩ ⟨0, 3900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4000, 20150615, []⟩]⟩ ⟨0, 4000, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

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

/-- 008G0169#art_2__para_2: rinvio_abrogato, "misure di prevenzione di cui alla legge 31 maggio 1965, n. 575" -/
theorem v2_008G0169_art_2__para_2 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0169#art_3__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0169_art_3__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0179#art_5__para_2: rinvio_abrogato, "articolo 7, secondo comma, numero 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0179_art_5__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0182#art_1__para_1: rinvio_abrogato, "ai sensi dell'articolo 49 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 2" -/
theorem v2_008G0182_art_1__para_1 : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0185#art_1__para_4: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_008G0185_art_1__para_4 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_10: rinvio_abrogato, "articolo 142, comma 4, del citato decreto legislativo n. 163 del 2006" -/
theorem v2_008G0189_art_1__para_10 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_6: rinvio_abrogato, "articolo 133, comma 1-bis, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0189_art_1__para_6 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0189#art_1__para_8: rinvio_abrogato, "articolo 133, comma 7, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0189_art_1__para_8 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 008G0201#art_8__para_3: rinvio_abrogato, "di quelle di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_008G0201_art_8__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0012#art_8__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0012_art_8__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0019#art_13__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0019_art_13__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0028#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0028_art_3__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0043#art_1__para_3: rinvio_abrogato, "articolo 4, comma 9, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0043_art_1__para_3 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0043#art_9__para_4: rinvio_abrogato, "articolo 4, comma 6, lettera e), del decreto legislativo n. 162 del 2007" -/
theorem v2_009G0043_art_9__para_4 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0044#art_1__para_1: rinvio_abrogato, "«decreto legislativo»: decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0044_art_1__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0047#art_3__para_3: rinvio_abrogato, "articolo 7, secondo comma, numero 2), della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0047_art_3__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0047#art_4__para_1: rinvio_abrogato, "articolo 2-undecies della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0047_art_4__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0056#art_1__para_2: rinvio_abrogato, "articolo 13 della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0056_art_1__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 009G0117#art_1__para_18: rinvio_abrogato, "legge 6 febbraio 1992, n. 180" -/
theorem v2_009G0117_art_1__para_18 : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_1__para_24: rinvio_abrogato, "le disposizioni di cui alla legge 6 febbraio 1992, n. 180" -/
theorem v2_009G0117_art_1__para_24 : (esitoAl ⟨19670105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_3: rinvio_abrogato, "legge 8 luglio 1961, n. 642" -/
theorem v2_009G0117_art_3__para_3 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_6: rinvio_abrogato, "decreti legislativi 30 dicembre 1997, n. 490, e 5 ottobre 2000, n. 298" -/
theorem v2_009G0117_art_3__para_6 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0117#art_3__para_7: rinvio_abrogato, "articolo 25 del decreto legislativo 8 maggio 2001, n. 215" -/
theorem v2_009G0117_art_3__para_7 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0145#art_2__para_2: rinvio_abrogato, "articolo 26 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_009G0145_art_2__para_2 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0145#art_4__para_2: rinvio_abrogato, "di cui all'articolo 8 del decreto legislativo 4 aprile 2006, n. 216" -/
theorem v2_009G0145_art_4__para_2 : (esitoAl ⟨20130313, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0161#art_4__para_2: rinvio_abrogato, "dall'articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_009G0161_art_4__para_2 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0165#art_2__para_1: rinvio_abrogato, "dall'articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_009G0165_art_2__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0176#art_4__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0176_art_4__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0177#art_3__para_2: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0177_art_3__para_2 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0192#art_1__para_3: rinvio_abrogato, "articolo 11-ter, comma 7, della legge 5 agosto 1978, n. 468" -/
theorem v2_009G0192_art_1__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 009G0201#art_2__para_5: rinvio_abrogato, "di cui agli articoli 5, 8 e 15 della legge 4 febbraio 2005, n. 11" -/
theorem v2_009G0201_art_2__para_5 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0030#art_17__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0030_art_17__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0031#art_16__para_1: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0031_art_16__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0031#art_1__para_2: rinvio_abrogato, "legge 27 dicembre 1973, n. 942" -/
theorem v2_010G0031_art_1__para_2 : (esitoAl ⟨19920430, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0043#art_13__para_2: rinvio_abrogato, "articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0043_art_13__para_2 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0046#art_1__para_2: rinvio_abrogato, "articolo 15, comma 6, del decreto del Presidente della Repubblica 26 novembre 2007, n. 233" -/
theorem v2_010G0046_art_1__para_2 : (esitoAl ⟨20140829, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0048#art_2__para_1: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0048_art_2__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0048#art_34-bis__para_4: rinvio_abrogato, "si applicano le disposizioni del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0048_art_34_bis__para_4 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0049#art_8__para_6: rinvio_abrogato, "dell'articolo 21 del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0049_art_8__para_6 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0062#art_5__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37" -/
theorem v2_010G0062_art_5__para_1 : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1060__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_1060__para_2 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1062__para_2: rinvio_abrogato, "decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_010G0091_art_1062__para_2 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0091#art_1063__para_2: rinvio_abrogato, "legge 11 marzo 1926, n. 416" -/
theorem v2_010G0091_art_1063__para_2 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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
theorem v2_010G0145_art_41__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20240926, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0156#art_27__para_1: rinvio_abrogato, "registro dei revisori contabili di cui al decreto legislativo 27 gennaio 1992, n. 88" -/
theorem v2_010G0156_art_27__para_1 : (esitoAl ⟨20100127, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0168#art_29__para_4: rinvio_abrogato, "articoli 31 e seguenti del decreto legislativo 30 giugno 2003, n. 196" -/
theorem v2_010G0168_art_29__para_4 : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 010G0184#art_3__para_6: rinvio_abrogato, "articolo 5 del decreto legislativo 12 aprile 2006, n.163" -/
theorem v2_010G0184_art_3__para_6 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0189#art_6__para_1: rinvio_abrogato, "le disposizioni di cui al decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0189_art_6__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0189#art_6__para_2: rinvio_abrogato, "L'articolo 32, comma 3, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0189_art_6__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0196#art_2__para_1: rinvio_abrogato, "articolo 10, comma 5-bis.2, della legge 31 maggio 1965, n. 575" -/
theorem v2_010G0196_art_2__para_1 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0198#art_10__para_1: rinvio_abrogato, "articolo 16, comma 3, della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0198_art_10__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0198#art_9__para_4: rinvio_abrogato, "articoli 1, 2 e 3 del decreto legislativo 19 novembre 2008, n. 194" -/
theorem v2_010G0198_art_9__para_4 : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0208#art_14__para_1: rinvio_abrogato, "articolo 52 del decreto legislativo 19 agosto 2005, n. 214" -/
theorem v2_010G0208_art_14__para_1 : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0211#art_6__para_3: rinvio_abrogato, "articolo 118, comma 11, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0211_art_6__para_3 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0216#art_4__para_1: rinvio_abrogato, "decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_010G0216_art_4__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0222#art_1__para_2: rinvio_abrogato, "articolo 57 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_010G0222_art_1__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0233#art_1__para_2: rinvio_abrogato, "ai sensi dell'articolo 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_010G0233_art_1__para_2 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 010G0239#art_10__para_7: rinvio_abrogato, "regio decreto 6 febbraio 1933, n. 391" -/
theorem v2_010G0239_art_10__para_7 : (esitoAl ⟨20221005, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_12__para_3: rinvio_abrogato, "art. 13 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_12__para_3 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_1__para_2: rinvio_abrogato, "art. 13 della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0013_art_1__para_2 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_23__para_1: rinvio_abrogato, "in conformita' all'art. 13 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_23__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_3__para_1: rinvio_abrogato, "di cui al capo II del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_3__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20150715, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0013#art_6__para_2: rinvio_abrogato, "conformemente all'art. 17, comma 6, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_011G0013_art_6__para_2 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0055#art_19__para_1: rinvio_abrogato, "articolo 11, comma 5, della legge 4 febbraio 2005, n. 11" -/
theorem v2_011G0055_art_19__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0074#art_2__para_5: rinvio_abrogato, "articoli 70, 71, 72 e 79 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0074_art_2__para_5 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0074#art_2__para_7: rinvio_abrogato, "articoli 26 e 27 del codice dei contratti pubblici, di cui al decreto legislativo 12 april" -/
theorem v2_011G0074_art_2__para_7 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0082#art_2__para_2: rinvio_abrogato, "articolo 1, comma 1, della legge 21 dicembre 2001, n. 443" -/
theorem v2_011G0082_art_2__para_2 : (esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 011G0083#art_2__para_11: rinvio_abrogato, "articolo 56 del decreto del Presidente della Repubblica 5 gennaio 1967, n. 200" -/
theorem v2_011G0083_art_2__para_11 : (esitoAl ⟨20110203, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0107#art_1__para_1: rinvio_abrogato, "articolo 2, comma 1, lettera q), del decreto legislativo 31 luglio 2005, n. 177" -/
theorem v2_011G0107_art_1__para_1 : (esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20211108, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_11__para_10: rinvio_abrogato, "ai sensi dell'articolo 3, comma 34, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_11__para_10 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_11__para_7: rinvio_abrogato, "articolo 7, comma 8, del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_11__para_7 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_12__para_2: rinvio_abrogato, "dagli articoli 127 e 128 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_12__para_2 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_14__para_28: rinvio_abrogato, "ai sensi del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_14__para_28 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_14__para_9: rinvio_abrogato, "ai sensi del decreto legislativo 22 gennaio 2004, n. 28" -/
theorem v2_011G0146_art_14__para_9 : (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20161114, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_17__para_1: rinvio_abrogato, "di cui all'articolo 7 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_011G0146_art_17__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_24__para_25: rinvio_abrogato, "articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_011G0146_art_24__para_25 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0146#art_24__para_28: rinvio_abrogato, "situazioni ostative previste dall'articolo 10 della legge 31 maggio 1965, n. 575" -/
theorem v2_011G0146_art_24__para_28 : (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0185#art_4__para_15: rinvio_abrogato, "le disposizioni di cui al decreto legislativo 12 aprile 2006, n. 163, e successive modific" -/
theorem v2_011G0185_art_4__para_15 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0185#art_4__para_16: rinvio_abrogato, "L'articolo 32, comma 3, del decreto legislativo 12 aprile 2006, n. 163, e successive modif" -/
theorem v2_011G0185_art_4__para_16 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 011G0212#art_3__para_1: rinvio_abrogato, "articoli 11, comma 1, lettera d), e 22, comma 3, del decreto legislativo 30 giugno 2003, n" -/
theorem v2_011G0212_art_3__para_1 : (esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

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
theorem v2_011G0247_art_10__para_1 : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20241105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 011G0247#art_10__para_9: rinvio_abrogato, "risultanti dell'applicazione degli studi medesimi" -/
theorem v2_011G0247_art_10__para_9 : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨20241105, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0005#art_20__para_1: rinvio_abrogato, "articolo 4, comma 8, del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_012G0005_art_20__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0005#art_21__para_1: rinvio_abrogato, "articolo 26 del decreto legislativo 10 agosto 2007, n. 162" -/
theorem v2_012G0005_art_21__para_1 : (esitoAl ⟨20190514, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0009#art_43__para_1: rinvio_abrogato, "previste dall'articolo 153 del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0009_art_43__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0019#art_61__para_1: rinvio_abrogato, "articolo 199-bis del decreto legislativo 12 aprile 2006, n. 163" -/
theorem v2_012G0019_art_61__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0046#art_6__para_1: rinvio_abrogato, "trova applicazione il decreto legislativo 25 febbraio 2000, n. 61" -/
theorem v2_012G0046_art_6__para_1 : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0052#art_5__para_3: rinvio_abrogato, "all'articolo 58 del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_012G0052_art_5__para_3 : (esitoAl ⟨0, [⟨5800, 20160826, []⟩]⟩ ⟨0, 5800, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0052#art_8__para_5: rinvio_abrogato, "dall'articolo 31 e seguenti del decreto legislativo 30 giugno 2003, n. 196 e relativo alle" -/
theorem v2_012G0052_art_8__para_5 : (esitoAl ⟨0, [⟨3100, 20180810, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0066#art_3__para_1: rinvio_abrogato, "ai sensi dell'articolo 11, comma 5, della legge 4 febbraio 2005, n. 11" -/
theorem v2_012G0066_art_3__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0074#art_8__para_1: rinvio_abrogato, "ai sensi dell'articolo 7, comma 8, lettere a) e b), del decreto legislativo 12 aprile 2006" -/
theorem v2_012G0074_art_8__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_85__para_6: rinvio_abrogato, "decreto legislativo del 17 agosto 1999, n. 334, e successive modificazioni" -/
theorem v2_012G0084_art_85__para_6 : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_86__para_1: rinvio_abrogato, "decreto del Presidente della Repubblica 12 gennaio 1998, n. 37, e successive modificazioni" -/
theorem v2_012G0084_art_86__para_1 : (esitoAl ⟨20110801, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0084#art_86__para_2: rinvio_abrogato, "a norma del decreto legislativo del 17 agosto 1999, n. 334, e successive modificazioni" -/
theorem v2_012G0084_art_86__para_2 : (esitoAl ⟨20150626, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 012G0115#art_2__para_14: rinvio_abrogato, "stato di disoccupazione di cui all'articolo 1, comma 2, lettera c), del decreto legislativ" -/
theorem v2_012G0115_art_2__para_14 : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_2__para_32: rinvio_abrogato, "ai sensi dell'articolo 2, comma 1, lettera m), del testo unico dell'apprendistato, di cui " -/
theorem v2_012G0115_art_2__para_32 : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 012G0115#art_2__para_4: rinvio_abrogato, "siano in stato di disoccupazione ai sensi dell'articolo 1, comma 2, lettera c), del decret" -/
theorem v2_012G0115_art_2__para_4 : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_38: rinvio_abrogato, "la dichiarazione di cui all'articolo 2, comma 1, del decreto legislativo 21 aprile 2000, n" -/
theorem v2_012G0115_art_4__para_38 : (esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_41: rinvio_abrogato, "servizi competenti di cui all'articolo 1, comma 2, lettera g), del decreto legislativo 21 " -/
theorem v2_012G0115_art_4__para_41 : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 012G0115#art_4__para_44: rinvio_abrogato, "servizi competenti di cui all'articolo 1, comma 2, lettera g), del decreto legislativo 21 " -/
theorem v2_012G0115_art_4__para_44 : (esitoAl ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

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

/-- 084U0019#art_2__para_2: rinvio_abrogato, "ai sensi della legge 1 giugno 1939, n. 1089" -/
theorem v2_084U0019_art_2__para_2 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 084U0019#art_5__para_3: rinvio_abrogato, "vincolati ai sensi della legge 1 giugno 1939, n. 1089" -/
theorem v2_084U0019_art_5__para_3 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 084U0528#art_3__para_4: rinvio_abrogato, "articolo 26 della legge 4 gennaio 1968, n. 15" -/
theorem v2_084U0528_art_3__para_4 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 084U0853#art_4__para_10: rinvio_abrogato, "ai sensi della legge 30 dicembre 1971, n. 1204" -/
theorem v2_084U0853_art_4__para_10 : (esitoAl ⟨20010326, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 085U0023#art_5__para_3: rinvio_abrogato, "il comitato di cui all'articolo 6 della legge 10 ottobre 1975, n. 517" -/
theorem v2_085U0023_art_5__para_3 : (esitoAl ⟨20001215, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 085U0372#art_5__para_6: rinvio_abrogato, "si applicano le norme stabilite dalla legge 25 giugno 1865, numero 2359" -/
theorem v2_085U0372_art_5__para_6 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 085U0372#art_5__para_8: rinvio_abrogato, "Competente per l'opposizione prevista dall'articolo 51 della legge 25 giugno 1865, n. 2359" -/
theorem v2_085U0372_art_5__para_8 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_45__para_4: rinvio_abrogato, "ai sensi del decreto legislativo 21 aprile 1993, n. 124" -/
theorem v2_086U0917_art_45__para_4 : (esitoAl ⟨20051205, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 086U0917#art_96__para_11: rinvio_abrogato, "della Parte V del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_086U0917_art_96__para_11 : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087G0626#art_52__para_1: rinvio_abrogato, "di cui all'art. 51 del decreto del Presidente della Repubblica 23 novembre 1967, n. 1318" -/
theorem v2_087G0626_art_52__para_1 : (esitoAl ⟨19991029, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_1__para_2: rinvio_abrogato, "ai sensi dell'art. 3 della legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_1__para_2 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_1__para_3: rinvio_abrogato, "dalla legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_1__para_3 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_3__para_6: rinvio_abrogato, "di cui all'art. 3, comma 1, della legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_3__para_6 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 087U0012#art_4__para_1: rinvio_abrogato, "di cui agli articoli 4 e 6 della legge 1 marzo 1986, n. 64" -/
theorem v2_087U0012_art_4__para_1 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0398#art_6-bis__para_8: rinvio_abrogato, "articolo 13 della legge 31 dicembre 1996, n. 675" -/
theorem v2_089G0398_art_6_bis__para_8 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 089G0398#art_7__para_2: rinvio_abrogato, "articoli 22 e 24 della legge 31 dicembre 1996, n. 675" -/
theorem v2_089G0398_art_7__para_2 : (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20030630, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0409#art_19__para_8: rinvio_abrogato, "pubblici ufficiali di cui alla legge 4 gennaio 1968, n. 15" -/
theorem v2_091G0409_art_19__para_8 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 091G0460#art_27__para_2: rinvio_abrogato, "imposta unica sui giuochi di cui alla legge 22 dicembre 1951, n. 1379" -/
theorem v2_091G0460_art_27__para_2 : (esitoAl ⟨19981223, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0551#art_34__para_3: rinvio_abrogato, "articolo 11, comma 3, lettera d), della legge 5 agosto 1978, n. 468" -/
theorem v2_092G0551_art_34__para_3 : (esitoAl ⟨20091231, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 092G0551#art_8__para_1: rinvio_abrogato, "legge 4 gennaio 1968, n. 15" -/
theorem v2_092G0551_art_8__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 093G0006#art_36__para_2: rinvio_abrogato, "art. 49 del decreto del Presidente della Repubblica 27 marzo 1992, n. 287" -/
theorem v2_093G0006_art_36__para_2 : (esitoAl ⟨0, [⟨4900, 20010326, []⟩]⟩ ⟨0, 4900, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 093G0074#art_1__para_4: rinvio_abrogato, "n. 177, lettera b), della tariffa" -/
theorem v2_093G0074_art_1__para_4 : (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20050907, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0164#art_9__para_1: rinvio_abrogato, "decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_094G0164_art_9__para_1 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 094G0291#art_390__para_3: rinvio_abrogato, "Ai sensi del decreto legislativo 27 gennaio 1992, n. 115" -/
theorem v2_094G0291_art_390__para_3 : (esitoAl ⟨20071109, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_40__para_2: rinvio_abrogato, "legge 10 marzo 1987, n. 100" -/
theorem v2_095G0426_art_40__para_2 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_44__para_3: rinvio_abrogato, "decreto legislativo 12 maggio 1995, n. 196" -/
theorem v2_095G0426_art_44__para_3 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_58__para_5: rinvio_abrogato, "art. 12 del decreto del Presidente della Repubblica 4 novembre 1979, n. 691" -/
theorem v2_095G0426_art_58__para_5 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0426#art_7__para_2: rinvio_abrogato, "legge 10 marzo 1987, n. 100" -/
theorem v2_095G0426_art_7__para_2 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0451#art_3__para_1: rinvio_abrogato, "art. 4 della legge 4 gennaio 1968, n. 15" -/
theorem v2_095G0451_art_3__para_1 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_10-bis__para_6: rinvio_abrogato, "acquisiti di tabacchi lavorati" -/
theorem v2_095G0523_art_10_bis__para_6 : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_39-terdecies__para_1: rinvio_abrogato, "articolo 6, comma 3, del decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_095G0523_art_39_terdecies__para_1 : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 095G0523#art_39-terdecies__para_4: rinvio_abrogato, "decreto legislativo 24 giugno 2003, n. 184" -/
theorem v2_095G0523_art_39_terdecies__para_4 : (esitoAl ⟨20160112, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0644#art_28__para_6: rinvio_abrogato, "decreto del Presidente della Repubblica del 18 aprile 1994, n. 526" -/
theorem v2_096G0644_art_28__para_6 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_1__para_117: rinvio_abrogato, "articolo 3, comma 1, del decreto-legge 25 luglio 1992, n. 349" -/
theorem v2_096G0686_art_1__para_117 : (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20100315, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_1__para_244: rinvio_abrogato, "legge 19 ottobre 1956, n. 1224" -/
theorem v2_096G0686_art_1__para_244 : (esitoAl ⟨20101213, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 096G0686#art_1__para_257: rinvio_abrogato, "legge 2 aprile 1968, n. 482" -/
theorem v2_096G0686_art_1__para_257 : (esitoAl ⟨19990312, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_1: rinvio_abrogato, "cose d'interesse artistico e storico di cui alla legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0489_art_10__para_1 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_4: rinvio_abrogato, "cose d'interesse artistico e storico di cui alla legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0489_art_10__para_4 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_10__para_6: rinvio_abrogato, "compenso massimo previsto dal decreto del Presidente della Repubblica 10 ottobre 1994, n. " -/
theorem v2_097G0489_art_10__para_6 : (esitoAl ⟨20100902, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 097G0489#art_28__para_2: rinvio_abrogato, "ai sensi dell'articolo 54, primo e secondo comma, del decreto del Presidente della Repubbl" -/
theorem v2_097G0489_art_28__para_2 : (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨5400, 19971218, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 097G0490#art_1__para_1: rinvio_abrogato, "immobili oggetto di vincolo ai sensi della legge 1 giugno 1939, n. 1089" -/
theorem v2_097G0490_art_1__para_1 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0143#art_4__para_2: rinvio_abrogato, "alla legge 9 febbraio 1963, n. 59, e successive modificazioni" -/
theorem v2_098G0143_art_4__para_2 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0143#art_5__para_3: rinvio_abrogato, "dall'articolo 10 della legge 4 gennaio 1968, n.15, dall'articolo 10-bis della legge 31 mag" -/
theorem v2_098G0143_art_5__para_3 : (esitoAl ⟨20001228, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20110906, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_112__para_3: rinvio_abrogato, "di cui al decreto legislativo 5 febbraio 1997, n. 22" -/
theorem v2_098G0159_art_112__para_3 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_119__para_1: rinvio_abrogato, "dell'allegato I al decreto legislativo 13 aprile 1999, n. 123" -/
theorem v2_098G0159_art_119__para_1 : (esitoAl ⟨20210202, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_124__para_1: rinvio_abrogato, "di cui al decreto legislativo 8 agosto 1991, n. 256, e al decreto legislativo 8 agosto 199" -/
theorem v2_098G0159_art_124__para_1 : (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨19990817, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_140__para_1: rinvio_abrogato, "dal decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_098G0159_art_140__para_1 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_142__para_1: rinvio_abrogato, "previsto dall'articolo 11 del decreto legislativo 23 dicembre 1997, n. 469" -/
theorem v2_098G0159_art_142__para_1 : (esitoAl ⟨20150914, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_156__para_1: rinvio_abrogato, "di cui alla legge 4 novembre 1965, n. 1213" -/
theorem v2_098G0159_art_156__para_1 : (esitoAl ⟨20080625, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_157__para_3: rinvio_abrogato, "di cui alla legge 16 febbraio 1942, n. 426" -/
theorem v2_098G0159_art_157__para_3 : (esitoAl ⟨20081222, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_18__para_2: rinvio_abrogato, "attualmente disciplinata dalla legge 25 marzo 1997, n. 68" -/
theorem v2_098G0159_art_18__para_2 : (esitoAl ⟨20110706, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_22__para_2: rinvio_abrogato, "di cui alla legge 7 novembre 1949, n. 857" -/
theorem v2_098G0159_art_22__para_2 : (esitoAl ⟨20031110, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_48__para_1: rinvio_abrogato, "come individuati dagli articoli 1 e 2 della legge 21 febbraio 1989, n. 83" -/
theorem v2_098G0159_art_48__para_1 : (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20120622, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 098G0159#art_61__para_3: rinvio_abrogato, "di cui all'articolo 10 della legge 14 febbraio 1963, n. 60" -/
theorem v2_098G0159_art_61__para_3 : (esitoAl ⟨19770808, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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

/-- 099G0372#art_39__para_1: rinvio_abrogato, "4 della legge 18 maggio 1989, n. 183" -/
theorem v2_099G0372_art_39__para_1 : (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20060403, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 099G0372#art_43__para_2-quater: rinvio_abrogato, "legge 11 febbraio 1994, n. 109" -/
theorem v2_099G0372_art_43__para_2_quater : (esitoAl ⟨20060412, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00019#art_11__para_1: rinvio_abrogato, "ai sensi dell'articolo 9, commi 2 e 2-bis, della legge 4 febbraio 2005, n. 11" -/
theorem v2_13G00019_art_11__para_1 : (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20121224, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00043#art_8__para_3: rinvio_abrogato, "di cui all'articolo 6, comma 3, del testo unico dell'apprendistato, di cui al decreto legi" -/
theorem v2_13G00043_art_8__para_3 : (esitoAl ⟨20150615, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00055#art_6__para_3: rinvio_abrogato, "di cui all'articolo 11, comma 4-ter, del decreto legislativo 19 febbraio 2004, n. 59" -/
theorem v2_13G00055_art_6__para_3 : (esitoAl ⟨0, [⟨1100, 0, [(403, 20170413)]⟩]⟩ ⟨0, 1100, 403, 20261208⟩ = .commaGiaAbrogato) := by decide +kernel

/-- 13G00076#art_23__para_1: rinvio_abrogato, "di cui al decreto legislativo ((18 aprile 2016, n. 50, fermo restando quanto previsto dall" -/
theorem v2_13G00076_art_23__para_1 : (esitoAl ⟨20160418, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 13G00076#art_7-bis__para_1: rinvio_abrogato, "di cui all'articolo 4, comma 1, lettere d) ed e), del decreto legislativo 30 giugno 2003, " -/
theorem v2_13G00076_art_7_bis__para_1 : (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato) := by decide +kernel

/-- 13G00080#art_2__para_4-ter: rinvio_abrogato, "dall'articolo 80, comma 4, del decreto legislativo 18 aprile 2016, n. 50" -/
theorem v2_13G00080_art_2__para_4_ter : (esitoAl ⟨20230331, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00057#art_6__para_19: rinvio_abrogato, "ai sensi dell'articolo 10, commi 3, 4 e 5, del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_14G00057_art_6__para_19 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) ∧ (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

/-- 14G00057#art_8__para_1: rinvio_abrogato, "di cui all'articolo 58-quater del decreto legislativo 17 marzo 1995, n. 230" -/
theorem v2_14G00057_art_8__para_1 : (esitoAl ⟨20200731, []⟩ ⟨0, 0, 0, 20261208⟩ = .attoGiaAbrogato) := by decide +kernel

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
