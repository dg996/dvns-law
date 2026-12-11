import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.RepertiV2
open Dvns Dvns.Testo

/-- Articoli di LEGGE 1996-03-06 n. 110 nell'indice Normattiva (096G0122). -/
def atto_096G0122 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1979-04-03 n. 95 nell'indice Normattiva (079U0095). -/
def atto_079U0095 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1965-11-01 n. 1179 nell'indice Normattiva (065U1179). -/
def atto_065U1179 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1986-01-24 n. 7 nell'indice Normattiva (086U0007). -/
def atto_086U0007 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1984-05-26 n. 183 nell'indice Normattiva (084U0183). -/
def atto_084U0183 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di DECRETO DEL PRESIDENTE DELLA REPUBBLICA 1978-08-18 n. 988 nell'indice Normattiva (078U0988). -/
def atto_078U0988 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di REGIO DECRETO 1923-05-03 n. 1042 nell'indice Normattiva (023U1042). -/
def atto_023U1042 : ATree :=
  (.node (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ (.node .leaf ⟨300, false, false, .leaf, .leaf⟩ .leaf)) ⟨400, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨500, false, false, .leaf, .leaf⟩ .leaf) ⟨600, false, false, .leaf, .leaf⟩ (.node .leaf ⟨700, false, false, .leaf, .leaf⟩ .leaf)))

/-- Articoli di LEGGE 1986-08-07 n. 462 nell'indice Normattiva (086U0462). -/
def atto_086U0462 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ (.node .leaf ⟨300, false, false, .leaf, .leaf⟩ .leaf))

/-- Articoli di LEGGE 1991-06-13 n. 190 nell'indice Normattiva (091G0229). -/
def atto_091G0229 : ATree :=
  (.node (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf) ⟨300, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨400, false, false, .leaf, .leaf⟩ .leaf) ⟨500, false, false, .leaf, .leaf⟩ .leaf))

/-- Articoli di DECRETO LEGISLATIVO 2006-11-07 n. 285 nell'indice Normattiva (006G0304). -/
def atto_006G0304 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 2004-08-23 n. 239 nell'indice Normattiva (004G0259). -/
def atto_004G0259 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di DECRETO DEL PRESIDENTE DELLA REPUBBLICA 1974-10-05 n. 614 nell'indice Normattiva (074U0614). -/
def atto_074U0614 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di DECRETO DEL PRESIDENTE DELLA REPUBBLICA 1979-01-26 n. 71 nell'indice Normattiva (079U0071). -/
def atto_079U0071 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1982-03-25 n. 94 nell'indice Normattiva (082U0094). -/
def atto_082U0094 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1977-04-04 n. 135 nell'indice Normattiva (077U0135). -/
def atto_077U0135 : ATree :=
  (.node (.node (.node (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ (.node .leaf ⟨300, false, false, .leaf, .leaf⟩ .leaf)) ⟨400, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨500, false, false, .leaf, .leaf⟩ .leaf) ⟨600, false, false, .leaf, .leaf⟩ .leaf)) ⟨700, false, false, .leaf, .leaf⟩ (.node (.node (.node .leaf ⟨800, false, false, .leaf, .leaf⟩ .leaf) ⟨900, false, false, .leaf, .leaf⟩ .leaf) ⟨1000, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨1100, false, false, .leaf, .leaf⟩ .leaf) ⟨1200, false, false, .leaf, .leaf⟩ .leaf))) ⟨1300, false, false, .leaf, .leaf⟩ (.node (.node (.node (.node .leaf ⟨1400, false, false, .leaf, .leaf⟩ .leaf) ⟨1500, false, false, .leaf, .leaf⟩ .leaf) ⟨1600, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨1700, false, false, .leaf, .leaf⟩ .leaf) ⟨1800, false, false, .leaf, .leaf⟩ .leaf)) ⟨1900, false, false, .leaf, .leaf⟩ (.node (.node (.node .leaf ⟨2000, false, false, .leaf, .leaf⟩ .leaf) ⟨2100, false, false, .leaf, .leaf⟩ .leaf) ⟨2200, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨2300, false, false, .leaf, .leaf⟩ .leaf) ⟨2400, false, false, .leaf, .leaf⟩ .leaf))))

/-- Articoli di DECRETO DEL PRESIDENTE DELLA REPUBBLICA 1984-11-21 n. 1211 nell'indice Normattiva (084U1211). -/
def atto_084U1211 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1988-07-26 n. 291 nell'indice Normattiva (088G0356). -/
def atto_088G0356 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di DECRETO DEL PRESIDENTE DELLA REPUBBLICA 1976-11-02 n. 784 nell'indice Normattiva (076U0784). -/
def atto_076U0784 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1988-08-23 n. 362 nell'indice Normattiva (088G0427). -/
def atto_088G0427 : ATree :=
  (.node (.node (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf) ⟨300, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨400, false, false, .leaf, .leaf⟩ .leaf) ⟨500, false, false, .leaf, .leaf⟩ .leaf)) ⟨600, false, false, .leaf, .leaf⟩ (.node (.node (.node .leaf ⟨700, false, false, .leaf, .leaf⟩ .leaf) ⟨800, false, false, .leaf, .leaf⟩ .leaf) ⟨900, false, false, .leaf, .leaf⟩ (.node (.node .leaf ⟨1000, false, false, .leaf, .leaf⟩ .leaf) ⟨1100, false, false, .leaf, .leaf⟩ .leaf)))

/-- Articoli di LEGGE 1986-12-13 n. 874 nell'indice Normattiva (086U0874). -/
def atto_086U0874 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ (.node .leaf ⟨300, false, false, .leaf, .leaf⟩ .leaf))

/-- Articoli di LEGGE 1977-02-21 n. 29 nell'indice Normattiva (077U0029). -/
def atto_077U0029 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1988-11-09 n. 475 nell'indice Normattiva (088G0544). -/
def atto_088G0544 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1987-10-29 n. 441 nell'indice Normattiva (087U0441). -/
def atto_087U0441 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di DECRETO-LEGGE 1994-06-20 n. 396 nell'indice Normattiva (094G0438). -/
def atto_094G0438 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨102, false, false, .leaf, .leaf⟩ (.node .leaf ⟨200, false, false, .leaf, .leaf⟩ .leaf))

/-- Articoli di LEGGE 1987-11-14 n. 468 nell'indice Normattiva (087U0468). -/
def atto_087U0468 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1988-05-13 n. 154 nell'indice Normattiva (088G0217). -/
def atto_088G0217 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1983-11-11 n. 638 nell'indice Normattiva (083U0638). -/
def atto_083U0638 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di LEGGE 1987-11-20 n. 472 nell'indice Normattiva (087U0472). -/
def atto_087U0472 : ATree :=
  (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di DECRETO-LEGGE 1992-10-22 n. 415 nell'indice Normattiva (092G0461). -/
def atto_092G0461 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf)

/-- Articoli di DECRETO-LEGGE 2012-02-27 n. 15 nell'indice Normattiva (012G0032). -/
def atto_012G0032 : ATree :=
  (.node (.node .leaf ⟨100, false, false, .leaf, .leaf⟩ .leaf) ⟨200, false, false, .leaf, .leaf⟩ .leaf)

/-- 000G0015#art_26__para_1: rinvio_inesistente, "articolo 8 della legge 6 marzo 1996, n. 110" -/
theorem v2_000G0015_art_26__para_1_inesistente : esito ⟨false, atto_096G0122, .leaf, .leaf, true, false⟩ ⟨0, 800, 0⟩ = .articoloInesistente := by decide +kernel

/-- 000G0028#art_3__para_1: rinvio_inesistente, "articolo 2-bis della legge 3 aprile 1979, n. 95" -/
theorem v2_000G0028_art_3__para_1_inesistente : esito ⟨false, atto_079U0095, .leaf, .leaf, true, false⟩ ⟨0, 202, 0⟩ = .articoloInesistente := by decide +kernel

/-- 000G0155#art_7__para_3: rinvio_inesistente, "articolo 8 della legge 1o novembre 1965, n. 1179" -/
theorem v2_000G0155_art_7__para_3_inesistente : esito ⟨false, atto_065U1179, .leaf, .leaf, true, false⟩ ⟨0, 800, 0⟩ = .articoloInesistente := by decide +kernel

/-- 000G0306#art_26__para_1: rinvio_inesistente, "articoli 5" -/
theorem v2_000G0306_art_26__para_1_inesistente : esito ⟨false, atto_086U0007, .leaf, .leaf, true, false⟩ ⟨0, 500, 0⟩ = .articoloInesistente := by decide +kernel

/-- 001G0157#art_12__para_5: rinvio_inesistente, "articolo 44, terzo comma, della legge n. 183 del 1984" -/
theorem v2_001G0157_art_12__para_5_inesistente : esito ⟨false, atto_084U0183, .leaf, .leaf, true, false⟩ ⟨0, 4400, 0⟩ = .articoloInesistente := by decide +kernel

/-- 001G0370#art_58__para_1: rinvio_inesistente, "articolo 11 del decreto del Presidente della Repubblica 18 agosto 1978, n. 988" -/
theorem v2_001G0370_art_58__para_1_inesistente : esito ⟨false, atto_078U0988, .leaf, .leaf, true, false⟩ ⟨0, 1100, 0⟩ = .articoloInesistente := by decide +kernel

/-- 002G0139#art_302__para_1: rinvio_inesistente, "art. 27, del regio decreto n. 1042/1923" -/
theorem v2_002G0139_art_302__para_1_inesistente : esito ⟨false, atto_023U1042, .leaf, .leaf, true, false⟩ ⟨0, 2700, 0⟩ = .articoloInesistente := by decide +kernel

/-- 003G0060#art_5__para_1: rinvio_inesistente, "articolo 6, comma 7, della legge n. 462/1986" -/
theorem v2_003G0060_art_5__para_1_inesistente : esito ⟨false, atto_086U0462, .leaf, .leaf, true, false⟩ ⟨0, 600, 0⟩ = .articoloInesistente := by decide +kernel

/-- 003G0303#art_32__para_43: rinvio_inesistente, "articoli 16" -/
theorem v2_003G0303_art_32__para_43_inesistente : esito ⟨false, atto_091G0229, .leaf, .leaf, true, false⟩ ⟨0, 1600, 0⟩ = .articoloInesistente := by decide +kernel

/-- 006G0171#art_175__para_1: rinvio_inesistente, "articoli 5" -/
theorem v2_006G0171_art_175__para_1_inesistente : esito ⟨false, atto_086U0007, .leaf, .leaf, true, false⟩ ⟨0, 500, 0⟩ = .articoloInesistente := by decide +kernel

/-- 009G0001#art_2__para_4: rinvio_inesistente, "articolo 19, comma 1, del decreto legislativo n. 285 del 2006" -/
theorem v2_009G0001_art_2__para_4_inesistente : esito ⟨false, atto_006G0304, .leaf, .leaf, true, false⟩ ⟨0, 1900, 0⟩ = .articoloInesistente := by decide +kernel

/-- 011G0002#art_57__para_7: rinvio_inesistente, "articolo 22, comma 3-ter del decreto legislativo 7 marzo 2005, n. 82" -/
theorem v2_011G0002_art_57__para_7_inesistente : esito ⟨false, .node .leaf ⟨2200, false, true, (.node (.node (.node (.node .leaf 100 .leaf) 102 .leaf) 200 (.node .leaf 300 .leaf)) 400 (.node (.node .leaf 402 .leaf) 500 (.node .leaf 600 .leaf))), .leaf⟩ .leaf, .leaf, .leaf, true, false⟩ ⟨0, 2200, 303⟩ = .commaInesistente := by decide +kernel

/-- 012G0010#art_1__para_1: rinvio_inesistente, "articolo 69 della legge 23 agosto 2004, n.239" -/
theorem v2_012G0010_art_1__para_1_inesistente : esito ⟨false, atto_004G0259, .leaf, .leaf, true, false⟩ ⟨0, 6900, 0⟩ = .articoloInesistente := by decide +kernel

/-- 075U0514#art_1__para_514: rinvio_inesistente, "art. 2 del decreto del Presidente della Repubblica 5 ottobre 1974, n. 614" -/
theorem v2_075U0514_art_1__para_514_inesistente : esito ⟨false, atto_074U0614, .leaf, .leaf, true, false⟩ ⟨0, 200, 0⟩ = .articoloInesistente := by decide +kernel

/-- 079U0206#art_1__para_206: rinvio_inesistente, "art. 3 del decreto del Presidente della Repubblica 26 gennaio 1979, n. 71" -/
theorem v2_079U0206_art_1__para_206_inesistente : esito ⟨false, atto_079U0071, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 083U0623#art_1__para_2: rinvio_inesistente, "Art. 3 legge 25 marzo 1982, n. 94" -/
theorem v2_083U0623_art_1__para_2_inesistente : esito ⟨false, atto_082U0094, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 084U0413#art_50__para_3: rinvio_inesistente, "terzo comma dell'articolo 44 della legge 4 aprile 1977, n. 135" -/
theorem v2_084U0413_art_50__para_3_inesistente : esito ⟨false, atto_077U0135, .leaf, .leaf, true, false⟩ ⟨0, 4400, 0⟩ = .articoloInesistente := by decide +kernel

/-- 086U1139#art_1__para_1139: rinvio_inesistente, "art. 2 del decreto del Presidente della Repubblica 21 novembre 1984, n. 1211" -/
theorem v2_086U1139_art_1__para_1139_inesistente : esito ⟨false, atto_084U1211, .leaf, .leaf, true, false⟩ ⟨0, 200, 0⟩ = .articoloInesistente := by decide +kernel

/-- 088G0471#art_4__para_1: rinvio_inesistente, "art. 3, comma 5, della legge 24 gennaio 1986, n. 7" -/
theorem v2_088G0471_art_4__para_1_inesistente : esito ⟨false, atto_086U0007, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 088G0471#art_4__para_2: rinvio_inesistente, "art. 3, comma 5, della legge 24 gennaio 1986, n. 7" -/
theorem v2_088G0471_art_4__para_2_inesistente : esito ⟨false, atto_086U0007, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0367#art_2__para_1: rinvio_inesistente, "comma 1 dell'art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0367_art_2__para_1_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0367#art_2__para_4: rinvio_inesistente, "art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0367_art_2__para_4_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0367#art_4__para_4: rinvio_inesistente, "art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0367_art_4__para_4_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0367#art_5__para_1: rinvio_inesistente, "comma 5 dell'art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0367_art_5__para_1_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0367#art_8__para_1: rinvio_inesistente, "articolo 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0367_art_8__para_1_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0367#art_8__para_2: rinvio_inesistente, "comma 1 dell'art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0367_art_8__para_2_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0368#art_1__para_1: rinvio_inesistente, "comma 10 dell'art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0368_art_1__para_1_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0368#art_6__para_2: rinvio_inesistente, "comma 5 dell'art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0368_art_6__para_2_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0368#art_7__para_1: rinvio_inesistente, "art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0368_art_7__para_1_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0368#art_9__para_4: rinvio_inesistente, "comma 10 dell'art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_089G0368_art_9__para_4_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0398#art_8__para_2: rinvio_inesistente, "art. 15 del decreto del Presidente della Repubblica 2 novembre 1976, n. 784" -/
theorem v2_089G0398_art_8__para_2_inesistente : esito ⟨false, atto_076U0784, .leaf, .leaf, true, false⟩ ⟨0, 1500, 0⟩ = .articoloInesistente := by decide +kernel

/-- 089G0482#art_2__para_1: rinvio_inesistente, "art. 1- bis, comma 2, della legge 23 agosto 1988, n. 362" -/
theorem v2_089G0482_art_2__para_1_inesistente : esito ⟨false, atto_088G0427, .leaf, .leaf, true, false⟩ ⟨0, 102, 0⟩ = .articoloInesistente := by decide +kernel

/-- 090G0192#art_1__para_4: rinvio_inesistente, "articolo 12 della legge 13 dicembre 1986, n. 874" -/
theorem v2_090G0192_art_1__para_4_inesistente : esito ⟨false, atto_086U0874, .leaf, .leaf, true, false⟩ ⟨0, 1200, 0⟩ = .articoloInesistente := by decide +kernel

/-- 091G0433#art_1__para_6: rinvio_inesistente, "art. 3- ter della legge 21 febbraio 1977, n. 29" -/
theorem v2_091G0433_art_1__para_6_inesistente : esito ⟨false, atto_077U0029, .leaf, .leaf, true, false⟩ ⟨0, 303, 0⟩ = .articoloInesistente := by decide +kernel

/-- 091G0433#art_4__para_5: rinvio_inesistente, "comma 1 dell'art. 3 della legge 26 luglio 1988, n. 291" -/
theorem v2_091G0433_art_4__para_5_inesistente : esito ⟨false, atto_088G0356, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 092G0139#art_14__para_1: rinvio_inesistente, "art. 3 comma 5 della legge n. 475/88" -/
theorem v2_092G0139_art_14__para_1_inesistente : esito ⟨false, atto_088G0544, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 092G0148#art_8__para_4: rinvio_inesistente, "art. 8 della legge 7 agosto 1986, n. 462" -/
theorem v2_092G0148_art_8__para_4_inesistente : esito ⟨false, atto_086U0462, .leaf, .leaf, true, false⟩ ⟨0, 800, 0⟩ = .articoloInesistente := by decide +kernel

/-- 092G0349#art_1__para_1: rinvio_inesistente, "art. 15 della legge 29 ottobre 1987, n. 441" -/
theorem v2_092G0349_art_1__para_1_inesistente : esito ⟨false, atto_087U0441, .leaf, .leaf, true, false⟩ ⟨0, 1500, 0⟩ = .articoloInesistente := by decide +kernel

/-- 092G0349#art_4__para_1: rinvio_inesistente, "art. 9 della legge 9 novembre 1988, n. 475" -/
theorem v2_092G0349_art_4__para_1_inesistente : esito ⟨false, atto_088G0544, .leaf, .leaf, true, false⟩ ⟨0, 900, 0⟩ = .articoloInesistente := by decide +kernel

/-- 094G0128#art_9__para_1: rinvio_inesistente, "art. 6, comma 2, della legge 7 agosto 1986, n. 462" -/
theorem v2_094G0128_art_9__para_1_inesistente : esito ⟨false, atto_086U0462, .leaf, .leaf, true, false⟩ ⟨0, 600, 0⟩ = .articoloInesistente := by decide +kernel

/-- 094G0350#art_2__para_2: rinvio_inesistente, "art. 2 della legge 3 aprile 1979, n. 95" -/
theorem v2_094G0350_art_2__para_2_inesistente : esito ⟨false, atto_079U0095, .leaf, .leaf, true, false⟩ ⟨0, 200, 0⟩ = .articoloInesistente := by decide +kernel

/-- 094G0725#art_8__para_1: rinvio_inesistente, "art. 8 del decreto-legge n. 396 del 20 giugno 1994" -/
theorem v2_094G0725_art_8__para_1_inesistente : esito ⟨false, atto_094G0438, .leaf, .leaf, true, false⟩ ⟨0, 800, 0⟩ = .articoloInesistente := by decide +kernel

/-- 096G0016#art_11__para_9: rinvio_inesistente, "art. 6, comma 1, lettera f), del decreto del Presidente della Repubblica 2 novembre 1976, " -/
theorem v2_096G0016_art_11__para_9_inesistente : esito ⟨false, atto_076U0784, .leaf, .leaf, true, false⟩ ⟨0, 600, 0⟩ = .articoloInesistente := by decide +kernel

/-- 096G0360#art_7__para_1: rinvio_inesistente, "art. 2, comma 2-bis, della legge 14 novembre 1987, n. 468" -/
theorem v2_096G0360_art_7__para_1_inesistente : esito ⟨false, atto_087U0468, .leaf, .leaf, true, false⟩ ⟨0, 200, 0⟩ = .articoloInesistente := by decide +kernel

/-- 096G0483#art_1__para_3: rinvio_inesistente, "art. 12 della legge 13 maggio 1988, n. 154" -/
theorem v2_096G0483_art_1__para_3_inesistente : esito ⟨false, atto_088G0217, .leaf, .leaf, true, false⟩ ⟨0, 1200, 0⟩ = .articoloInesistente := by decide +kernel

/-- 097G0495#art_1__para_3: rinvio_inesistente, "articolo 3 della legge 11 novembre 1983, n. 638" -/
theorem v2_097G0495_art_1__para_3_inesistente : esito ⟨false, atto_083U0638, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 098G0090#art_5__para_2: rinvio_inesistente, "articolo 4 della legge 20 novembre 1987, n. 472" -/
theorem v2_098G0090_art_5__para_2_inesistente : esito ⟨false, atto_087U0472, .leaf, .leaf, true, false⟩ ⟨0, 400, 0⟩ = .articoloInesistente := by decide +kernel

/-- 098G0159#art_18__para_1: rinvio_inesistente, "articolo 3 del decreto-legge 22 ottobre 1992, n. 415" -/
theorem v2_098G0159_art_18__para_1_inesistente : esito ⟨false, atto_092G0461, .leaf, .leaf, true, false⟩ ⟨0, 300, 0⟩ = .articoloInesistente := by decide +kernel

/-- 14G00137#art_6__para_3: rinvio_inesistente, "articolo 23, comma 11, del decreto-legge n. 15 del 2012" -/
theorem v2_14G00137_art_6__para_3_inesistente : esito ⟨false, atto_012G0032, .leaf, .leaf, true, false⟩ ⟨0, 2300, 0⟩ = .articoloInesistente := by decide +kernel

end Dvns.RepertiV2
