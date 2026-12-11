import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.RepertiV2
open Dvns Dvns.Testo

/-- 000G0085#art_4__para_3: parola_ripetuta, "e' maggiorato , per per un periodo transitorio" -/
theorem v2_000G0085_art_4__para_3_ripetuta : 3 ∈ ripetute ["e'", "maggiorato", "", "per", "per", "un", "periodo", "transitorio"] := by decide +kernel

/-- 001G0438#art_8__para_4: refuso_lingua, "o nei modi di di cui al decreto legislativo 9 luglio 1997, n. 237" -/
theorem v2_001G0438_art_8__para_4_ripetuta : 3 ∈ ripetute ["o", "nei", "modi", "di", "di", "cui", "al", "decreto"] := by decide +kernel

/-- 002G0139#art_302__para_1: parola_ripetuta, "disposizioni di attuazione del del codice di procedura" -/
theorem v2_002G0139_art_302__para_1_ripetuta : 3 ∈ ripetute ["disposizioni", "di", "attuazione", "del", "del", "codice", "di", "procedura"] := by decide +kernel

/-- 005G0104#art_1__para_1: parola_ripetuta, "firma qualificata basata su un su un sistema di chiavi" -/
theorem v2_005G0104_art_1__para_1_ripetuta : 3 ∈ coppieRipetute ["firma", "qualificata", "basata", "su", "un", "su", "un", "sistema", "di", "chiavi"] := by decide +kernel

/-- 007X0246#art_64__para_2: refuso_lingua, "con i poteri di cui di cui" -/
theorem v2_007X0246_art_64__para_2_ripetuta : 3 ∈ coppieRipetute ["con", "i", "poteri", "di", "cui", "di", "cui"] := by decide +kernel

/-- 008G0211#art_11__para_3: parola_ripetuta, "il 30 per cento per cento della somma di" -/
theorem v2_008G0211_art_11__para_3_ripetuta : 2 ∈ coppieRipetute ["il", "30", "per", "cento", "per", "cento", "della", "somma", "di"] := by decide +kernel

/-- 009G0168#art_6__para_1: refuso_lingua, "autorizzazione di spesa di spesa" -/
theorem v2_009G0168_art_6__para_1_ripetuta : 1 ∈ coppieRipetute ["autorizzazione", "di", "spesa", "di", "spesa"] := by decide +kernel

/-- 010G0001#art_5__para_27: refuso_lingua, "di cui di cui all'articolo 2, comma 25" -/
theorem v2_010G0001_art_5__para_27_ripetuta : 0 ∈ coppieRipetute ["di", "cui", "di", "cui", "all'articolo", "2", "comma"] := by decide +kernel

/-- 010G0089#art_2188-ter__para_1: parola_ripetuta, ", e' riconfigurato in ragione in ragione della rideterminazione e" -/
theorem v2_010G0089_art_2188_ter__para_1_ripetuta : 3 ∈ coppieRipetute ["", "e'", "riconfigurato", "in", "ragione", "in", "ragione", "della", "rideterminazione", "e"] := by decide +kernel

/-- 010G0101#art_11__para_9: refuso_lingua, "come erogabili a a carico del SSN" -/
theorem v2_010G0101_art_11__para_9_ripetuta : 2 ∈ ripetute ["come", "erogabili", "a", "a", "carico", "del", "ssn"] := by decide +kernel

/-- 010G0160#art_88__para_1: parola_ripetuta, "puo' disporre , e' punito e' punito con la sanzione" -/
theorem v2_010G0160_art_88__para_1_ripetuta : 3 ∈ coppieRipetute ["puo'", "disporre", "", "e'", "punito", "e'", "punito", "con", "la", "sanzione"] := by decide +kernel

/-- 010G0170#art_28__para_2: parola_ripetuta, "previsto dall'articolo 16 della legge della legge 7 marzo 1996" -/
theorem v2_010G0170_art_28__para_2_ripetuta : 3 ∈ coppieRipetute ["previsto", "dall'articolo", "16", "della", "legge", "della", "legge", "7", "marzo", "1996"] := by decide +kernel

/-- 010G0235#art_25__para_1: parola_ripetuta, "e del mare in data in data 17 dicembre 2009" -/
theorem v2_010G0235_art_25__para_1_ripetuta : 3 ∈ coppieRipetute ["e", "del", "mare", "in", "data", "in", "data", "17", "dicembre", "2009"] := by decide +kernel

/-- 011G0247#art_4__para_1: refuso_lingua, "di cui di cui" -/
theorem v2_011G0247_art_4__para_1_ripetuta : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- 012G0038#art_9__para_11: parola_ripetuta, "parole : « dall'articolo dall'articolo 1324 » sono" -/
theorem v2_012G0038_art_9__para_11_ripetuta : 3 ∈ ripetute ["parole", "", "", "dall'articolo", "dall'articolo", "1324", "", "sono"] := by decide +kernel

/-- 012G0081#art_1__para_1: parola_ripetuta, "parole da " ai sensi ai sensi dell'articolo 9 "" -/
theorem v2_012G0081_art_1__para_1_ripetuta : 3 ∈ coppieRipetute ["parole", "da", "", "ai", "sensi", "ai", "sensi", "dell'articolo", "9", ""] := by decide +kernel

/-- 088G0492#art_347__para_3: parola_ripetuta, "e' data immediatamente anche anche in forma orale" -/
theorem v2_088G0492_art_347__para_3_ripetuta : 3 ∈ ripetute ["e'", "data", "immediatamente", "anche", "anche", "in", "forma", "orale"] := by decide +kernel

/-- 089G0120#art_1__para_1: parola_ripetuta, "la legge 26 marzo marzo 1987 , n" -/
theorem v2_089G0120_art_1__para_1_ripetuta : 3 ∈ ripetute ["la", "legge", "26", "marzo", "marzo", "1987", "", "n"] := by decide +kernel

/-- 090G0291#art_11__para_1: parola_ripetuta, "linea diretta , l'ufficio l'ufficio di appartenenza operi" -/
theorem v2_090G0291_art_11__para_1_ripetuta : 3 ∈ ripetute ["linea", "diretta", "", "l'ufficio", "l'ufficio", "di", "appartenenza", "operi"] := by decide +kernel

/-- 091G0460#art_5__para_1: parola_ripetuta, "50 per cento previsto previsto dall'articolo 1 ," -/
theorem v2_091G0460_art_5__para_1_ripetuta : 3 ∈ ripetute ["50", "per", "cento", "previsto", "previsto", "dall'articolo", "1", ""] := by decide +kernel

/-- 092G0550#art_5__para_2: refuso_lingua, "di cui di cui agli articoli" -/
theorem v2_092G0550_art_5__para_2_ripetuta : 0 ∈ coppieRipetute ["di", "cui", "di", "cui", "agli", "articoli"] := by decide +kernel

/-- 093G0451#art_5__para_6: parola_ripetuta, "stessa , per gli gli impianti termici di" -/
theorem v2_093G0451_art_5__para_6_ripetuta : 3 ∈ ripetute ["stessa", "", "per", "gli", "gli", "impianti", "termici", "di"] := by decide +kernel

/-- 094G0729#art_1__para_1: parola_ripetuta, "le materie di cui cui numeri da 1" -/
theorem v2_094G0729_art_1__para_1_ripetuta : 3 ∈ ripetute ["le", "materie", "di", "cui", "cui", "numeri", "da", "1"] := by decide +kernel

/-- 095G0458#art_5__para_1: refuso_lingua, "dopo le le parole" -/
theorem v2_095G0458_art_5__para_1_ripetuta : 1 ∈ ripetute ["dopo", "le", "le", "parole"] := by decide +kernel

/-- 097G0180#art_1__para_12: parola_ripetuta, "contenute nell'articolo 5 del decreto del decreto del presidente della" -/
theorem v2_097G0180_art_1__para_12_ripetuta : 3 ∈ coppieRipetute ["contenute", "nell'articolo", "5", "del", "decreto", "del", "decreto", "del", "presidente", "della"] := by decide +kernel

/-- 097G0422#art_3__para_1: parola_ripetuta, "a ) , del decreto del decreto del presidente della" -/
theorem v2_097G0422_art_3__para_1_ripetuta : 3 ∈ coppieRipetute ["a", "", "", "del", "decreto", "del", "decreto", "del", "presidente", "della"] := by decide +kernel

/-- 097G0497#art_14__para_10: parola_ripetuta, "del presente decreto presso presso mercati regolamentati italiani" -/
theorem v2_097G0497_art_14__para_10_ripetuta : 3 ∈ ripetute ["del", "presente", "decreto", "presso", "presso", "mercati", "regolamentati", "italiani"] := by decide +kernel

/-- 099G0583#art_103__para_1: parola_ripetuta, "gli enti competenti ad applicare ad applicare le sanzioni amministrative" -/
theorem v2_099G0583_art_103__para_1_ripetuta : 3 ∈ coppieRipetute ["gli", "enti", "competenti", "ad", "applicare", "ad", "applicare", "le", "sanzioni", "amministrative"] := by decide +kernel

/-- 13G00116#art_42__para_1: parola_ripetuta, "certificazione previsti dal decreto legislativo decreto legislativo 9 aprile 2008" -/
theorem v2_13G00116_art_42__para_1_ripetuta : 3 ∈ coppieRipetute ["certificazione", "previsti", "dal", "decreto", "legislativo", "decreto", "legislativo", "9", "aprile", "2008"] := by decide +kernel

/-- 13G00141#art_6__para_5: parola_ripetuta, ", sono assegnate per l'anno per l'anno 2013 ai pertinenti" -/
theorem v2_13G00141_art_6__para_5_ripetuta : 3 ∈ coppieRipetute ["", "sono", "assegnate", "per", "l'anno", "per", "l'anno", "2013", "ai", "pertinenti"] := by decide +kernel

/-- 14G00014#art_6__para_1: parola_ripetuta, ", e' riconfigurato in ragione in ragione della rideterminazione e" -/
theorem v2_14G00014_art_6__para_1_ripetuta : 3 ∈ coppieRipetute ["", "e'", "riconfigurato", "in", "ragione", "in", "ragione", "della", "rideterminazione", "e"] := by decide +kernel

/-- 14G00058#art_10__para_1: refuso_lingua, "non si applica la sanzione di cui di cui all'articolo 29-quattuordecies" -/
theorem v2_14G00058_art_10__para_1_ripetuta : 3 ∈ coppieRipetute ["applica", "la", "sanzione", "di", "cui", "di", "cui", "all'articolo", "29-quattuordecies"] := by decide +kernel

/-- 16G00204#art_10__para_1: parola_ripetuta, "sentito il garante per la per la protezione dei dati" -/
theorem v2_16G00204_art_10__para_1_ripetuta : 3 ∈ coppieRipetute ["sentito", "il", "garante", "per", "la", "per", "la", "protezione", "dei", "dati"] := by decide +kernel

/-- 17G00010#art_17__para_1: parola_ripetuta, "all'articolo 1 della legge legge 10 ottobre 1990" -/
theorem v2_17G00010_art_17__para_1_ripetuta : 3 ∈ ripetute ["all'articolo", "1", "della", "legge", "legge", "10", "ottobre", "1990"] := by decide +kernel

/-- 17G00086#art_7__para_1: parola_ripetuta, "secondo e il terzo terzo , per i" -/
theorem v2_17G00086_art_7__para_1_ripetuta : 3 ∈ ripetute ["secondo", "e", "il", "terzo", "terzo", "", "per", "i"] := by decide +kernel

/-- 17G00146#art_1__para_1: parola_ripetuta, "sentito il garante per la per la protezione dei dati" -/
theorem v2_17G00146_art_1__para_1_ripetuta : 3 ∈ coppieRipetute ["sentito", "il", "garante", "per", "la", "per", "la", "protezione", "dei", "dati"] := by decide +kernel

/-- 18G00117#art_2__para_1: parola_ripetuta, "a norma del decreto legislativo decreto legislativo 13 aprile 2017" -/
theorem v2_18G00117_art_2__para_1_ripetuta : 3 ∈ coppieRipetute ["a", "norma", "del", "decreto", "legislativo", "decreto", "legislativo", "13", "aprile", "2017"] := by decide +kernel

/-- 19G00040#art_1__para_1: parola_ripetuta, ". nei casi in cui in cui l'operatore economico si" -/
theorem v2_19G00040_art_1__para_1_ripetuta : 3 ∈ coppieRipetute ["", "nei", "casi", "in", "cui", "in", "cui", "l'operatore", "economico", "si"] := by decide +kernel

/-- 20G00052#art_199__para_1: parola_ripetuta, "dimostino di aver subito subito , nel periodo" -/
theorem v2_20G00052_art_199__para_1_ripetuta : 3 ∈ ripetute ["dimostino", "di", "aver", "subito", "subito", "", "nel", "periodo"] := by decide +kernel

/-- 20G00052#art_250__para_3: parola_ripetuta, "ed al decreto del presidente del presidente della repubblica 16" -/
theorem v2_20G00052_art_250__para_3_ripetuta : 3 ∈ coppieRipetute ["ed", "al", "decreto", "del", "presidente", "del", "presidente", "della", "repubblica", "16"] := by decide +kernel

/-- 20G00118#art_7__para_3: parola_ripetuta, "cui all'articolo 17 della legge della legge 24 novembre 1981" -/
theorem v2_20G00118_art_7__para_3_ripetuta : 3 ∈ coppieRipetute ["cui", "all'articolo", "17", "della", "legge", "della", "legge", "24", "novembre", "1981"] := by decide +kernel

/-- 20G00166#art_34__para_3: parola_ripetuta, "milioni di euro per l'anno per l'anno 2023 e in" -/
theorem v2_20G00166_art_34__para_3_ripetuta : 3 ∈ coppieRipetute ["milioni", "di", "euro", "per", "l'anno", "per", "l'anno", "2023", "e", "in"] := by decide +kernel

/-- 21G00084#art_40__para_3: parola_ripetuta, "con modificazioni , dalla legge dalla legge 21 maggio 2021" -/
theorem v2_21G00084_art_40__para_3_ripetuta : 3 ∈ coppieRipetute ["con", "modificazioni", "", "dalla", "legge", "dalla", "legge", "21", "maggio", "2021"] := by decide +kernel

/-- 21G00087#art_12__para_5: parola_ripetuta, "contestualmente comunicata all'unita' per la per la razionalizzazione e il" -/
theorem v2_21G00087_art_12__para_5_ripetuta : 3 ∈ coppieRipetute ["contestualmente", "comunicata", "all'unita'", "per", "la", "per", "la", "razionalizzazione", "e", "il"] := by decide +kernel

/-- 21G00215#art_1__para_1: parola_ripetuta, ". 58 , sono apportate sono apportate le seguenti modificazioni" -/
theorem v2_21G00215_art_1__para_1_ripetuta : 3 ∈ coppieRipetute ["", "58", "", "sono", "apportate", "sono", "apportate", "le", "seguenti", "modificazioni"] := by decide +kernel

/-- 22G00032#art_27__para_4: parola_ripetuta, "dal 2023 , si provvede si provvede mediante corrispondente riduzione" -/
theorem v2_22G00032_art_27__para_4_ripetuta : 3 ∈ coppieRipetute ["dal", "2023", "", "si", "provvede", "si", "provvede", "mediante", "corrispondente", "riduzione"] := by decide +kernel

/-- 22G00207#art_66__para_1: parola_ripetuta, "paragrafo 3 , le parole le parole « msv /" -/
theorem v2_22G00207_art_66__para_1_ripetuta : 3 ∈ coppieRipetute ["paragrafo", "3", "", "le", "parole", "le", "parole", "", "msv", "/"] := by decide +kernel

/-- 23G00057#art_13__para_3: parola_ripetuta, "con modificazioni , dalla legge dalla legge 28 marzo 2019" -/
theorem v2_23G00057_art_13__para_3_ripetuta : 3 ∈ coppieRipetute ["con", "modificazioni", "", "dalla", "legge", "dalla", "legge", "28", "marzo", "2019"] := by decide +kernel

/-- 23G00186#art_7__para_1: parola_ripetuta, "allegata al decreto del presidente del presidente del consiglio dei" -/
theorem v2_23G00186_art_7__para_1_ripetuta : 3 ∈ coppieRipetute ["allegata", "al", "decreto", "del", "presidente", "del", "presidente", "del", "consiglio", "dei"] := by decide +kernel

/-- 23G00187#art_9__para_3: parola_ripetuta, "comma 352 , della legge della legge 30 dicembre 2021" -/
theorem v2_23G00187_art_9__para_3_ripetuta : 3 ∈ coppieRipetute ["comma", "352", "", "della", "legge", "della", "legge", "30", "dicembre", "2021"] := by decide +kernel

/-- 24G00050#art_26__para_1: parola_ripetuta, "comma 163 , della legge della legge 30 dicembre 2021" -/
theorem v2_24G00050_art_26__para_1_ripetuta : 3 ∈ coppieRipetute ["comma", "163", "", "della", "legge", "della", "legge", "30", "dicembre", "2021"] := by decide +kernel

/-- 24G00141#art_2__para_1: parola_ripetuta, "firma qualificata basata su un su un sistema di chiavi" -/
theorem v2_24G00141_art_2__para_1_ripetuta : 3 ∈ coppieRipetute ["firma", "qualificata", "basata", "su", "un", "su", "un", "sistema", "di", "chiavi"] := by decide +kernel

/-- 24G00231#art_89__para_1: parola_ripetuta, "ii . 6 del decreto del decreto legislativo 31 marzo" -/
theorem v2_24G00231_art_89__para_1_ripetuta : 3 ∈ coppieRipetute ["ii", "", "6", "del", "decreto", "del", "decreto", "legislativo", "31", "marzo"] := by decide +kernel

/-- 25G00108#art_16__para_1: parola_ripetuta, "bilancio dello stato ai sensi ai sensi dell'articolo 5 ," -/
theorem v2_25G00108_art_16__para_1_ripetuta : 3 ∈ coppieRipetute ["bilancio", "dello", "stato", "ai", "sensi", "ai", "sensi", "dell'articolo", "5", ""] := by decide +kernel

end Dvns.RepertiV2
