import DvnsLean.Storico
import DvnsLean.Testo
import DvnsLean.Reperti.Numerazione
set_option maxRecDepth 100000
namespace Dvns.Reperti
open Dvns Dvns.Testo

/-- E00001: decreto-legge 1976-08-03 n. 537, art_5: rinvio ad articolo abrogato -/
theorem r_E00001 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00002: decreto-legge 1993-12-30 n. 557, art_9__para_14: rinvio ad articolo abrogato -/
theorem r_E00002 : esitoAl ⟨0, [⟨500, 20091201, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00003: legge 1958-04-03 n. 460, art_35: rinvio ad articolo abrogato -/
theorem r_E00003 : esitoAl ⟨0, [⟨35200, 20100315, []⟩]⟩ ⟨0, 35200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00004: decreto del presidente del consiglio dei ministri 1997-08-06 n. 452, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00004 : esitoAl ⟨0, [⟨1200, 20160826, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00005: decreto del presidente del consiglio dei ministri 1997-08-06 n. 452, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00005 : esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00006: decreto del presidente del consiglio dei ministri 1997-08-06 n. 452, art_3__para_2: rinvio ad articolo abrogato -/
theorem r_E00006 : esitoAl ⟨0, [⟨1700, 20091201, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00007: decreto del presidente del consiglio dei ministri 1997-08-06 n. 452, art_7__para_3: rinvio ad articolo abrogato -/
theorem r_E00007 : esitoAl ⟨0, [⟨700, 20091201, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00008: decreto del presidente del consiglio dei ministri 1997-08-06 n. 452, art_9__para_2: rinvio ad articolo abrogato -/
theorem r_E00008 : esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00009: decreto del presidente del consiglio dei ministri 1997-08-06 n. 452, art_15__para_2: rinvio ad articolo abrogato -/
theorem r_E00009 : esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00010: decreto del presidente del consiglio dei ministri 1997-08-06 n. 452, art_34__para_2: rinvio ad articolo abrogato -/
theorem r_E00010 : esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00011: decreto legislativo 2005-10-17 n. 226, art_1__para_8: rinvio ad articolo abrogato -/
theorem r_E00011 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00012: decreto legislativo 2005-10-17 n. 226, art_15__para_7: rinvio ad articolo abrogato -/
theorem r_E00012 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00013: decreto legislativo 2005-10-17 n. 226, art_16__para_2: rinvio ad articolo abrogato -/
theorem r_E00013 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00014: decreto del presidente della repubblica 1970-05-13 n. 327, art_5: rinvio ad articolo abrogato -/
theorem r_E00014 : esitoAl ⟨0, [⟨12100, 20030423, []⟩]⟩ ⟨0, 12100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00015: decreto del presidente della repubblica 1970-05-13 n. 328, art_4: rinvio ad articolo abrogato -/
theorem r_E00015 : esitoAl ⟨0, [⟨11600, 20030423, []⟩]⟩ ⟨0, 11600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00016: decreto 2004-02-24 n. 91, art_2__para_3: rinvio ad articolo abrogato -/
theorem r_E00016 : esitoAl ⟨0, [⟨2800, 20180810, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00017: decreto 2004-02-24 n. 91, art_5__para_1.__point_c: rinvio ad articolo abrogato -/
theorem r_E00017 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00018: decreto 2004-02-24 n. 91, art_5__para_3: rinvio ad articolo abrogato -/
theorem r_E00018 : esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00019: decreto 2004-02-24 n. 91, art_6__para_1: rinvio ad articolo abrogato -/
theorem r_E00019 : esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00020: decreto 2004-02-24 n. 91, art_7__para_1: rinvio ad articolo abrogato -/
theorem r_E00020 : esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00021: decreto 2004-02-24 n. 91, art_7__para_1: rinvio ad articolo abrogato -/
theorem r_E00021 : esitoAl ⟨0, [⟨600, 20050307, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00022: decreto del presidente della repubblica 1970-05-13 n. 329, art_5: rinvio ad articolo abrogato -/
theorem r_E00022 : esitoAl ⟨0, [⟨12100, 20030423, []⟩]⟩ ⟨0, 12100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00023: legge 2018-01-11 n. 7, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00023 : esitoAl ⟨0, [⟨300, 20161125, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00024: decreto 2001-04-06 n. 236, art_15__para_1: rinvio ad articolo abrogato -/
theorem r_E00024 : esitoAl ⟨0, [⟨2200, 20170529, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00025: decreto-legge 2004-04-07 n. 97, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00025 : esitoAl ⟨0, [⟨500, 20071224, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00026: decreto-legge 2004-04-07 n. 97, art_5__para_1: rinvio a comma abrogato -/
theorem r_E00026 : esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00027: decreto-legge 2004-04-07 n. 97, art_5__para_2: rinvio a comma abrogato -/
theorem r_E00027 : esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00028: legge 1963-02-06 n. 546, art_256: rinvio ad articolo abrogato -/
theorem r_E00028 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00029: decreto del presidente della repubblica 1971-12-30 n. 1257, art_2: rinvio ad articolo abrogato -/
theorem r_E00029 : esitoAl ⟨0, [⟨14500, 19731115, []⟩]⟩ ⟨0, 14500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00030: decreto del presidente della repubblica 1971-12-30 n. 1257, art_3: rinvio ad articolo abrogato -/
theorem r_E00030 : esitoAl ⟨0, [⟨14500, 19731115, []⟩]⟩ ⟨0, 14500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00031: decreto del presidente della repubblica 1971-12-30 n. 1257, art_4: rinvio ad articolo abrogato -/
theorem r_E00031 : esitoAl ⟨0, [⟨13500, 20030423, []⟩]⟩ ⟨0, 13500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00032: decreto del presidente della repubblica 1971-12-30 n. 1257, art_5: rinvio ad articolo abrogato -/
theorem r_E00032 : esitoAl ⟨0, [⟨13800, 20030423, []⟩]⟩ ⟨0, 13800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00033: decreto del presidente della repubblica 1971-12-30 n. 1257, art_6: rinvio ad articolo abrogato -/
theorem r_E00033 : esitoAl ⟨0, [⟨14500, 19731115, []⟩]⟩ ⟨0, 14500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00034: decreto del presidente della repubblica 1971-12-30 n. 1257, art_10: rinvio ad articolo abrogato -/
theorem r_E00034 : esitoAl ⟨0, [⟨14500, 19731115, []⟩]⟩ ⟨0, 14500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00035: decreto 1996-01-29 n. 152, art_1__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00035 : esitoAl ⟨0, [⟨4600, 20000818, []⟩]⟩ ⟨0, 4600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00036: legge 1997-12-27 n. 449, art_14__para_8: rinvio ad articolo abrogato -/
theorem r_E00036 : esitoAl ⟨0, [⟨3300, 19991014, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00037: decreto legislativo 2004-03-29 n. 99, art_6__para_10: rinvio ad articolo abrogato -/
theorem r_E00037 : esitoAl ⟨0, [⟨2600, 20050527, []⟩]⟩ ⟨0, 2600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00038: decreto legislativo 2004-03-29 n. 99, art_6__para_12: rinvio ad articolo abrogato -/
theorem r_E00038 : esitoAl ⟨0, [⟨2700, 20050527, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00039: decreto legislativo 2004-03-29 n. 99, art_13__para_1: rinvio ad articolo abrogato -/
theorem r_E00039 : esitoAl ⟨0, [⟨302, 20180521, []⟩]⟩ ⟨0, 302, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00040: decreto legislativo 2007-11-09 n. 206, art_5-sexies__para_8: rinvio ad articolo abrogato -/
theorem r_E00040 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00041: decreto 1988-07-05 n. 283, art_4__para_1: rinvio a comma abrogato -/
theorem r_E00041 : esitoAl ⟨0, [⟨1400, 0, [(700, 20070514)]⟩]⟩ ⟨0, 1400, 700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00042: regio decreto 1901-04-04 n. 147, art_1: rinvio ad articolo abrogato -/
theorem r_E00042 : esitoAl ⟨0, [⟨100, 20100315, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00044: decreto legislativo 1997-11-21 n. 461, art_6__para_10: rinvio ad articolo abrogato -/
theorem r_E00044 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00045: decreto legislativo 1997-11-21 n. 461, art_6__para_10: rinvio ad articolo abrogato -/
theorem r_E00045 : esitoAl ⟨0, [⟨800, 19980722, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00046: decreto legislativo 1997-11-21 n. 461, art_7__para_17: rinvio ad articolo abrogato -/
theorem r_E00046 : esitoAl ⟨0, [⟨800, 19980722, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00047: decreto legislativo 1997-11-21 n. 461, art_10__para_3: rinvio ad articolo abrogato -/
theorem r_E00047 : esitoAl ⟨0, [⟨800, 19980722, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00049: legge 1968-02-29 n. 81, art_22: rinvio ad articolo abrogato -/
theorem r_E00049 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00050: legge 1968-02-29 n. 81, art_77: rinvio ad articolo abrogato -/
theorem r_E00050 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00051: legge 1968-02-29 n. 81, art_80: rinvio ad articolo abrogato -/
theorem r_E00051 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00052: legge 1968-02-29 n. 81, art_97: rinvio ad articolo abrogato -/
theorem r_E00052 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00053: legge 1968-02-29 n. 81, art_103: rinvio ad articolo abrogato -/
theorem r_E00053 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00054: legge 1968-02-29 n. 81, art_115: rinvio ad articolo abrogato -/
theorem r_E00054 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00056: decreto del presidente del consiglio dei ministri 2000-10-04 n. 377, art_3__para_1: rinvio a comma abrogato -/
theorem r_E00056 : esitoAl ⟨0, [⟨4100, 0, [(100, 20040227)]⟩]⟩ ⟨0, 4100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00057: decreto del presidente del consiglio dei ministri 2000-10-04 n. 377, art_3__para_2: rinvio a comma abrogato -/
theorem r_E00057 : esitoAl ⟨0, [⟨4100, 0, [(100, 20040227)]⟩]⟩ ⟨0, 4100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00058: decreto del presidente del consiglio dei ministri 2000-10-04 n. 377, art_4__para_1: rinvio a comma abrogato -/
theorem r_E00058 : esitoAl ⟨0, [⟨4100, 0, [(100, 20040227)]⟩]⟩ ⟨0, 4100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00060: decreto del presidente della repubblica 2001-02-13 n. 213, art_2__para_1.__point_e: rinvio ad articolo abrogato -/
theorem r_E00060 : esitoAl ⟨0, [⟨200, 20001207, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00061: decreto legislativo 2004-04-01 n. 111, art_4__para_1: rinvio a comma abrogato -/
theorem r_E00061 : esitoAl ⟨0, [⟨4400, 0, [(500, 20170621)]⟩]⟩ ⟨0, 4400, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00062: decreto legislativo 2004-04-01 n. 111, art_8__para_2: rinvio a comma abrogato -/
theorem r_E00062 : esitoAl ⟨0, [⟨4400, 0, [(500, 20170621)]⟩]⟩ ⟨0, 4400, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00063: decreto 1995-06-13 n. 297, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00063 : esitoAl ⟨0, [⟨4400, 20010326, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00064: decreto-legge 1997-03-25 n. 67, art_20__para_1: rinvio ad articolo abrogato -/
theorem r_E00064 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00065: legge 1989-05-09 n. 168, art_6__para_4.__point_a: rinvio ad articolo abrogato -/
theorem r_E00065 : esitoAl ⟨0, [⟨6500, 19970515, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00066: legge 1965-02-27 n. 49, art_19: rinvio ad articolo abrogato -/
theorem r_E00066 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00067: legge 1965-02-27 n. 49, art_77: rinvio ad articolo abrogato -/
theorem r_E00067 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00068: decreto del presidente della repubblica 1973-01-20 n. 116, art_34: rinvio ad articolo abrogato -/
theorem r_E00068 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00069: decreto 1999-12-21 n. 537, art_2__para_2: rinvio a comma abrogato -/
theorem r_E00069 : esitoAl ⟨0, [⟨200, 0, [(300, 20050331)]⟩]⟩ ⟨0, 200, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00070: decreto legislativo 2003-09-10 n. 276, art_9__para_3: rinvio ad articolo abrogato -/
theorem r_E00070 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00071: legge 1990-12-29 n. 408, art_14__para_4: rinvio ad articolo abrogato -/
theorem r_E00071 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00072: legge 1990-12-29 n. 408, art_14__para_5: rinvio ad articolo abrogato -/
theorem r_E00072 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00073: legge 1973-08-07 n. 519, art_14: rinvio ad articolo abrogato -/
theorem r_E00073 : esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00074: legge 1973-08-07 n. 519, art_50: rinvio ad articolo abrogato -/
theorem r_E00074 : esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00075: legge 1990-12-29 n. 405, art_6__para_2: rinvio ad articolo abrogato -/
theorem r_E00075 : esitoAl ⟨0, [⟨3300, 19991014, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00076: legge 1990-12-29 n. 405, art_6__para_3: rinvio ad articolo abrogato -/
theorem r_E00076 : esitoAl ⟨0, [⟨3300, 19991014, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00077: decreto legislativo 1998-06-16 n. 201, art_2__para_2: rinvio ad articolo abrogato -/
theorem r_E00077 : esitoAl ⟨0, [⟨900, 20110226, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00078: legge 2000-12-23 n. 389, art_22__para_4: rinvio a comma abrogato -/
theorem r_E00078 : esitoAl ⟨0, [⟨1400, 0, [(400, 20100315)]⟩]⟩ ⟨0, 1400, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00079: decreto 2016-06-10 n. 140, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00079 : esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00080: decreto 2016-06-10 n. 140, art_5__para_2: rinvio ad articolo abrogato -/
theorem r_E00080 : esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00081: decreto-legge 2003-09-30 n. 269, art_12__para_9: rinvio ad articolo abrogato -/
theorem r_E00081 : esitoAl ⟨0, [⟨900, 20110226, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00084: legge 1976-04-29 n. 177, art_5: rinvio ad articolo abrogato -/
theorem r_E00084 : esitoAl ⟨0, [⟨12400, 20100730, []⟩]⟩ ⟨0, 12400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00087: decreto legislativo 1998-06-05 n. 204, art_7: rinvio a comma abrogato -/
theorem r_E00087 : esitoAl ⟨0, [⟨1100, 0, [(100, 20030604)]⟩]⟩ ⟨0, 1100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00088: decreto legislativo 1948-05-07 n. 1305, art_3: rinvio ad articolo abrogato -/
theorem r_E00088 : esitoAl ⟨0, [⟨1300, 19731115, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00089: legge 1968-02-17 n. 108, art_26: rinvio ad articolo abrogato -/
theorem r_E00089 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00090: legge 2014-12-10 n. 183, art_1__para_7.__point_h: rinvio ad articolo abrogato -/
theorem r_E00090 : esitoAl ⟨0, [⟨7000, 20150615, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00093: decreto-legge 1980-06-21 n. 267, art_3: rinvio ad articolo abrogato -/
theorem r_E00093 : esitoAl ⟨0, [⟨500, 20101213, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00095: decreto del presidente della repubblica 2010-07-23 n. 154, art_28__para_3: rinvio ad articolo abrogato -/
theorem r_E00095 : esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00096: decreto del presidente della repubblica 2010-07-23 n. 154, art_29__para_1: rinvio ad articolo abrogato -/
theorem r_E00096 : esitoAl ⟨0, [⟨1700, 20100907, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00097: decreto del presidente della repubblica 2010-07-23 n. 154, art_29__para_2: rinvio ad articolo abrogato -/
theorem r_E00097 : esitoAl ⟨0, [⟨1700, 20100907, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00100: decreto 1993-02-15 n. 234, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00100 : esitoAl ⟨0, [⟨1600, 19950512, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00101: decreto del presidente della repubblica 2006-01-20 n. 107, art_12__para_2: rinvio ad articolo abrogato -/
theorem r_E00101 : esitoAl ⟨0, [⟨4400, 20010330, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00103: legge 1969-12-24 n. 986, art_24: rinvio ad articolo abrogato -/
theorem r_E00103 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00104: legge 1969-12-24 n. 986, art_69: rinvio ad articolo abrogato -/
theorem r_E00104 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00105: legge 1969-12-24 n. 986, art_81: rinvio ad articolo abrogato -/
theorem r_E00105 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00106: legge 1969-12-24 n. 986, art_85: rinvio ad articolo abrogato -/
theorem r_E00106 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00107: legge 1969-12-24 n. 986, art_103: rinvio ad articolo abrogato -/
theorem r_E00107 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00108: legge 1969-12-24 n. 986, art_109: rinvio ad articolo abrogato -/
theorem r_E00108 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00109: legge 2014-12-23 n. 191, art_10__para_7: rinvio ad articolo abrogato -/
theorem r_E00109 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00110: legge 2014-12-23 n. 191, art_11__para_6: rinvio ad articolo abrogato -/
theorem r_E00110 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00111: decreto del presidente della repubblica 1974-03-22 n. 381, art_25: rinvio ad articolo abrogato -/
theorem r_E00111 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00112: decreto del presidente del consiglio dei ministri 2014-10-30 n. 193, art_8__para_3.__point_d: rinvio ad articolo abrogato -/
theorem r_E00112 : esitoAl ⟨0, [⟨5002, 20160826, []⟩]⟩ ⟨0, 5002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00113: legge 1958-02-27 n. 114, art_5: rinvio ad articolo abrogato -/
theorem r_E00113 : esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00114: decreto 1997-08-28 n. 281, art_6__para_3: rinvio a comma abrogato -/
theorem r_E00114 : esitoAl ⟨0, [⟨1500, 0, [(100, 20060404)]⟩]⟩ ⟨0, 1500, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00115: decreto del presidente del consiglio dei ministri 2014-11-10 n. 194, art_6__para_1: rinvio ad articolo abrogato -/
theorem r_E00115 : esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00116: decreto-legge 1981-12-22 n. 787, art_6: rinvio ad articolo abrogato -/
theorem r_E00116 : esitoAl ⟨0, [⟨700, 19980722, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00117: legge 2022-06-17 n. 71, art_2__para_3.__point_e: rinvio a comma abrogato -/
theorem r_E00117 : esitoAl ⟨0, [⟨1200, 0, [(1300, 20240328)]⟩]⟩ ⟨0, 1200, 1300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00118: legge 2022-06-17 n. 71, art_2__para_3.__point_h: rinvio a comma abrogato -/
theorem r_E00118 : esitoAl ⟨0, [⟨1200, 0, [(1300, 20240328)]⟩]⟩ ⟨0, 1200, 1300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00119: legge 2022-06-17 n. 71, art_2__para_3.__point_i: rinvio a comma abrogato -/
theorem r_E00119 : esitoAl ⟨0, [⟨1200, 0, [(1300, 20240328)]⟩]⟩ ⟨0, 1200, 1300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00120: legge 2022-06-17 n. 71, art_2__para_3.__point_m: rinvio a comma abrogato -/
theorem r_E00120 : esitoAl ⟨0, [⟨1200, 0, [(1300, 20240328)]⟩]⟩ ⟨0, 1200, 1300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00123: decreto del presidente della repubblica 1976-12-10 n. 998, art_1: rinvio ad articolo abrogato -/
theorem r_E00123 : esitoAl ⟨0, [⟨13400, 20030423, []⟩]⟩ ⟨0, 13400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00124: decreto del presidente della repubblica 2001-12-19 n. 480, art_1: rinvio ad articolo abrogato -/
theorem r_E00124 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00125: legge 1976-04-20 n. 202, art_8: rinvio ad articolo abrogato -/
theorem r_E00125 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00126: legge 1976-04-20 n. 202, art_8: rinvio ad articolo abrogato -/
theorem r_E00126 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00127: legge 1976-04-20 n. 202, art_11: rinvio ad articolo abrogato -/
theorem r_E00127 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00128: legge 1976-04-20 n. 202, art_13: rinvio ad articolo abrogato -/
theorem r_E00128 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00129: legge 1995-08-08 n. 335, art_2__para_28: rinvio ad articolo abrogato -/
theorem r_E00129 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00130: decreto 1998-06-01 n. 228, art_8__para_3: rinvio ad articolo abrogato -/
theorem r_E00130 : esitoAl ⟨0, [⟨1900, 20010213, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00131: decreto 1998-06-01 n. 228, art_9__para_1: rinvio ad articolo abrogato -/
theorem r_E00131 : esitoAl ⟨0, [⟨1900, 20010213, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00132: legge 2009-06-18 n. 69, art_44__para_2: rinvio ad articolo abrogato -/
theorem r_E00132 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00133: decreto del presidente della repubblica 2010-07-09 n. 159, art_2__para_2.__point_d: rinvio ad articolo abrogato -/
theorem r_E00133 : esitoAl ⟨0, [⟨302, 20180521, []⟩]⟩ ⟨0, 302, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00134: decreto del presidente della repubblica 2003-08-11 n. 319, art_1__para_1.__point_m: rinvio ad articolo abrogato -/
theorem r_E00134 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00135: decreto del presidente della repubblica 2003-08-11 n. 319, art_1__para_1.__point_q: rinvio ad articolo abrogato -/
theorem r_E00135 : esitoAl ⟨0, [⟨7600, 20200109, []⟩]⟩ ⟨0, 7600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00136: decreto del presidente della repubblica 2003-08-11 n. 319, art_8__para_3: rinvio ad articolo abrogato -/
theorem r_E00136 : esitoAl ⟨0, [⟨400, 20251202, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00137: decreto 1992-06-24 n. 403, art_3__para_1: rinvio ad articolo abrogato -/
theorem r_E00137 : esitoAl ⟨0, [⟨1700, 20010326, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00139: decreto 1999-12-16 n. 546, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00139 : esitoAl ⟨0, [⟨900, 20110226, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00141: decreto del presidente della repubblica 1953-05-02 n. 604, art_5: rinvio ad articolo abrogato -/
theorem r_E00141 : esitoAl ⟨0, [⟨1300, 20040206, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00142: legge 1993-07-16 n. 255, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00142 : esitoAl ⟨0, [⟨300, 20080116, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00144: decreto legislativo 2015-02-11 n. 9, art_15__para_4: rinvio ad articolo abrogato -/
theorem r_E00144 : esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00145: decreto legislativo 2015-02-11 n. 9, art_15__para_5: rinvio ad articolo abrogato -/
theorem r_E00145 : esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00146: decreto del presidente della repubblica 1996-11-15 n. 619, art_5__para_1: rinvio ad articolo abrogato -/
theorem r_E00146 : esitoAl ⟨0, [⟨4100, 20230810, []⟩]⟩ ⟨0, 4100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00147: legge 1986-02-28 n. 41, art_6__para_12: rinvio ad articolo abrogato -/
theorem r_E00147 : esitoAl ⟨0, [⟨5300, 20001229, []⟩]⟩ ⟨0, 5300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00149: decreto-legge 1982-07-10 n. 429, art_14: rinvio ad articolo abrogato -/
theorem r_E00149 : esitoAl ⟨0, [⟨1200, 19980722, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00150: legge 1986-02-28 n. 42, art_5__para_4: rinvio ad articolo abrogato -/
theorem r_E00150 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00151: decreto-legge 1994-08-27 n. 515, art_4__para_3: rinvio ad articolo abrogato -/
theorem r_E00151 : esitoAl ⟨0, [⟨600, 19950225, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00152: regio decreto 1925-04-02 n. 572, art_2: rinvio ad articolo abrogato -/
theorem r_E00152 : esitoAl ⟨0, [⟨4500, 20101213, []⟩]⟩ ⟨0, 4500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00153: decreto 2006-02-03 n. 141, art_8__para_1: rinvio ad articolo abrogato -/
theorem r_E00153 : esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00154: decreto-legge 1995-08-28 n. 361, art_3__para_3: rinvio ad articolo abrogato -/
theorem r_E00154 : esitoAl ⟨0, [⟨1600, 20160826, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00155: decreto del presidente della repubblica 1954-01-12 n. 128, art_15: rinvio ad articolo abrogato -/
theorem r_E00155 : esitoAl ⟨0, [⟨800, 19570110, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00156: decreto 2006-02-03 n. 143, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00156 : esitoAl ⟨0, [⟨100, 20071121, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00157: decreto 2016-05-25 n. 183, art_1__para_4: rinvio ad articolo abrogato -/
theorem r_E00157 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00158: decreto 2016-05-25 n. 183, art_5__para_2: rinvio ad articolo abrogato -/
theorem r_E00158 : esitoAl ⟨0, [⟨7900, 20160826, []⟩]⟩ ⟨0, 7900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00159: decreto 2016-05-25 n. 183, art_6__para_2: rinvio ad articolo abrogato -/
theorem r_E00159 : esitoAl ⟨0, [⟨3000, 20180810, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00160: decreto 2016-05-25 n. 183, art_7__para_7: rinvio ad articolo abrogato -/
theorem r_E00160 : esitoAl ⟨0, [⟨3400, 20180810, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00161: decreto del presidente della repubblica 2015-01-12 n. 21, art_8__para_4: rinvio ad articolo abrogato -/
theorem r_E00161 : esitoAl ⟨0, [⟨1900, 20170413, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00162: legge 1953-03-21 n. 216, art_1: rinvio ad articolo abrogato -/
theorem r_E00162 : esitoAl ⟨0, [⟨100, 20101213, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00163: legge 1973-04-15 n. 170, art_11: rinvio ad articolo abrogato -/
theorem r_E00163 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00164: decreto legislativo 2001-05-18 n. 280, art_1__para_6: rinvio ad articolo abrogato -/
theorem r_E00164 : esitoAl ⟨0, [⟨1000, 20141223, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00165: decreto del presidente della repubblica 2009-03-20 n. 81, art_14__para_1: rinvio ad articolo abrogato -/
theorem r_E00165 : esitoAl ⟨0, [⟨2500, 20100315, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00166: decreto legislativo 1999-09-29 n. 381, art_8__para_3: rinvio ad articolo abrogato -/
theorem r_E00166 : esitoAl ⟨0, [⟨300, 20030604, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00167: decreto legislativo 1999-09-29 n. 381, art_10__para_2: rinvio ad articolo abrogato -/
theorem r_E00167 : esitoAl ⟨0, [⟨600, 20030604, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00168: decreto legislativo 1999-09-29 n. 381, art_10__para_3: rinvio ad articolo abrogato -/
theorem r_E00168 : esitoAl ⟨0, [⟨1200, 20030604, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00169: decreto legislativo 1999-09-29 n. 381, art_12__para_1: rinvio ad articolo abrogato -/
theorem r_E00169 : esitoAl ⟨0, [⟨1100, 20030604, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00171: decreto legislativo 1996-04-01 n. 239, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00171 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00172: decreto-legge 2009-07-01 n. 78, art_3__para_4-ter: rinvio a comma abrogato -/
theorem r_E00172 : esitoAl ⟨0, [⟨1100, 0, [(100, 20110303)]⟩]⟩ ⟨0, 1100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00173: decreto-legge 1976-05-13 n. 227, art_25: rinvio ad articolo abrogato -/
theorem r_E00173 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00174: legge 1997-05-19 n. 137, art_1__para_10.__point_a: rinvio ad articolo abrogato -/
theorem r_E00174 : esitoAl ⟨0, [⟨400, 19990817, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00175: legge 1997-05-19 n. 137, art_1__para_10.__point_b: rinvio ad articolo abrogato -/
theorem r_E00175 : esitoAl ⟨0, [⟨600, 19990817, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00176: legge 1999-10-19 n. 370, art_8__para_4: rinvio a comma abrogato -/
theorem r_E00176 : esitoAl ⟨0, [⟨300, 0, [(5700, 20131227)]⟩]⟩ ⟨0, 300, 5700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00177: decreto legislativo 2001-05-29 n. 283, art_14__para_2: rinvio ad articolo abrogato -/
theorem r_E00177 : esitoAl ⟨0, [⟨800, 20060424, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00178: decreto-legge 2011-08-13 n. 138, art_6__para_6: rinvio ad articolo abrogato -/
theorem r_E00178 : esitoAl ⟨0, [⟨8100, 20160826, []⟩]⟩ ⟨0, 8100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00179: legge 2010-11-04 n. 183, art_48__para_8: rinvio ad articolo abrogato -/
theorem r_E00179 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00180: decreto ministeriale 1988-08-04 n. 375, art_61__para_7: rinvio ad articolo abrogato -/
theorem r_E00180 : esitoAl ⟨0, [⟨600, 19980331, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00181: decreto 2004-06-22 n. 182, art_1__para_1: rinvio a comma abrogato -/
theorem r_E00181 : esitoAl ⟨0, [⟨6600, 0, [(300, 20161211)]⟩]⟩ ⟨0, 6600, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00182: decreto 2004-06-22 n. 182, art_6__para_1: rinvio a comma abrogato -/
theorem r_E00182 : esitoAl ⟨0, [⟨6600, 0, [(300, 20161211)]⟩]⟩ ⟨0, 6600, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00183: decreto-legge 2012-01-24 n. 1 (raccolta 2012), art_35__para_8: rinvio ad articolo abrogato -/
theorem r_E00183 : esitoAl ⟨0, [⟨700, 20241230, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00184: decreto 2011-11-12 n. 226, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00184 : esitoAl ⟨0, [⟨11300, 20221223, []⟩]⟩ ⟨0, 11300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00185: decreto del presidente della repubblica 1971-01-11 n. 1347, art_1: rinvio ad articolo abrogato -/
theorem r_E00185 : esitoAl ⟨0, [⟨12100, 20030423, []⟩]⟩ ⟨0, 12100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00186: legge 1974-02-23 n. 24, art_31: rinvio ad articolo abrogato -/
theorem r_E00186 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00187: legge 1974-02-23 n. 24, art_43: rinvio ad articolo abrogato -/
theorem r_E00187 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00188: legge 1974-02-23 n. 24, art_100: rinvio ad articolo abrogato -/
theorem r_E00188 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00189: legge 1974-02-23 n. 24, art_106: rinvio ad articolo abrogato -/
theorem r_E00189 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00190: legge 1974-02-23 n. 24, art_122: rinvio ad articolo abrogato -/
theorem r_E00190 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00191: legge 1974-02-23 n. 24, art_138: rinvio ad articolo abrogato -/
theorem r_E00191 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00192: legge 1974-02-23 n. 24, art_146: rinvio ad articolo abrogato -/
theorem r_E00192 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00193: legge 2009-07-07 n. 88, art_50__para_1.__point_r: rinvio ad articolo abrogato -/
theorem r_E00193 : esitoAl ⟨0, [⟨3400, 20100127, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00194: legge 1962-01-25 n. 20, art_21: rinvio ad articolo abrogato -/
theorem r_E00194 : esitoAl ⟨0, [⟨1000, 19671122, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00195: legge 1984-06-05 n. 208, art_2: rinvio ad articolo abrogato -/
theorem r_E00195 : esitoAl ⟨0, [⟨300, 20060804, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00196: decreto 1990-01-16 n. 79, art_1__para_1: rinvio a comma abrogato -/
theorem r_E00196 : esitoAl ⟨0, [⟨1900, 0, [(1400, 20011228)]⟩]⟩ ⟨0, 1900, 1400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00197: decreto 1990-01-16 n. 79, art_5__para_1: rinvio a comma abrogato -/
theorem r_E00197 : esitoAl ⟨0, [⟨1900, 0, [(1400, 20011228)]⟩]⟩ ⟨0, 1900, 1400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00198: decreto 1990-01-16 n. 79, art_7__para_1: rinvio a comma abrogato -/
theorem r_E00198 : esitoAl ⟨0, [⟨1900, 0, [(1400, 20011228)]⟩]⟩ ⟨0, 1900, 1400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00199: decreto del presidente del consiglio dei ministri 2015-02-20 n. 29, art_12__para_4: rinvio ad articolo abrogato -/
theorem r_E00199 : esitoAl ⟨0, [⟨600, 20160418, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00200: legge 2022-08-05 n. 118, art_27__para_1: rinvio ad articolo abrogato -/
theorem r_E00200 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00201: decreto legislativo 2011-12-29 n. 229, art_10__para_4: rinvio a comma abrogato -/
theorem r_E00201 : esitoAl ⟨0, [⟨400, 0, [(100, 20181230)]⟩]⟩ ⟨0, 400, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00202: decreto 2011-08-04 n. 156, art_7__para_2: rinvio ad articolo abrogato -/
theorem r_E00202 : esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00203: legge 2009-07-23 n. 99, art_27__para_6: rinvio ad articolo abrogato -/
theorem r_E00203 : esitoAl ⟨0, [⟨800, 20121231, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00205: decreto 2000-02-04 n. 73, art_1__para_4: rinvio ad articolo abrogato -/
theorem r_E00205 : esitoAl ⟨0, [⟨400, 20170804, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00206: decreto 2000-02-04 n. 73, art_3__para_1.__point_b: rinvio ad articolo abrogato -/
theorem r_E00206 : esitoAl ⟨0, [⟨1000, 20251230, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00207: decreto 2000-02-04 n. 73, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00207 : esitoAl ⟨0, [⟨1000, 20251230, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00208: decreto 2000-02-04 n. 75, art_6__para_1: rinvio ad articolo abrogato -/
theorem r_E00208 : esitoAl ⟨0, [⟨400, 20170804, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00209: decreto 2013-01-07 n. 19, art_27__para_2: rinvio ad articolo abrogato -/
theorem r_E00209 : esitoAl ⟨0, [⟨112300, 20140128, []⟩]⟩ ⟨0, 112300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00210: legge 2003-12-24 n. 351, art_18__para_4: rinvio a comma abrogato -/
theorem r_E00210 : esitoAl ⟨0, [⟨1400, 0, [(400, 20100315)]⟩]⟩ ⟨0, 1400, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00211: legge 1986-12-17 n. 878, art_3__para_8: rinvio ad articolo abrogato -/
theorem r_E00211 : esitoAl ⟨0, [⟨1200, 20080806, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00212: legge 1996-12-23 n. 662, art_1__para_120: rinvio ad articolo abrogato -/
theorem r_E00212 : esitoAl ⟨0, [⟨5600, 20011029, []⟩]⟩ ⟨0, 5600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00213: legge 1996-12-23 n. 662, art_1__para_137.__point_a: rinvio ad articolo abrogato -/
theorem r_E00213 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00214: legge 1996-12-23 n. 662, art_1__para_155: rinvio ad articolo abrogato -/
theorem r_E00214 : esitoAl ⟨0, [⟨5000, 20000818, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00215: legge 1996-12-23 n. 662, art_3__para_212: rinvio ad articolo abrogato -/
theorem r_E00215 : esitoAl ⟨0, [⟨700, 19980722, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00217: decreto-legge 1995-09-20 n. 390, art_10__para_3: rinvio ad articolo abrogato -/
theorem r_E00217 : esitoAl ⟨0, [⟨1500, 20071106, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00219: decreto del presidente della repubblica 2001-06-08 n. 327, art_11__para_3: rinvio a comma abrogato -/
theorem r_E00219 : esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00220: decreto-legge 2003-12-24 n. 355, art_1__para_1: rinvio a comma abrogato -/
theorem r_E00220 : esitoAl ⟨0, [⟨14500, 0, [(1900, 20151228)]⟩]⟩ ⟨0, 14500, 1900, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00221: legge 2016-11-14 n. 220, art_2__para_1.__point_t: rinvio ad articolo abrogato -/
theorem r_E00221 : esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00222: decreto 2002-01-17 n. 58, art_2__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00222 : esitoAl ⟨0, [⟨5802, 20170529, []⟩]⟩ ⟨0, 5802, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00223: decreto 2002-01-17 n. 58, art_15__para_1: rinvio ad articolo abrogato -/
theorem r_E00223 : esitoAl ⟨0, [⟨5802, 20170529, []⟩]⟩ ⟨0, 5802, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00224: decreto del presidente della repubblica 1988-02-04 n. 42, art_31__para_3: rinvio ad articolo abrogato -/
theorem r_E00224 : esitoAl ⟨0, [⟨1000, 19980722, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00225: decreto-legge 1990-04-27 n. 90, art_1__para_3: rinvio ad articolo abrogato -/
theorem r_E00225 : esitoAl ⟨0, [⟨4800, 19971218, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00226: decreto legislativo 2006-04-12 n. 168, art_3__para_3: rinvio ad articolo abrogato -/
theorem r_E00226 : esitoAl ⟨0, [⟨1000, 20141223, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00227: decreto del presidente della repubblica 1982-06-05 n. 475, art_3: rinvio ad articolo abrogato -/
theorem r_E00227 : esitoAl ⟨0, [⟨400, 19910910, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00228: decreto del presidente della repubblica 2001-05-23 n. 316, art_12__para_2: rinvio ad articolo abrogato -/
theorem r_E00228 : esitoAl ⟨0, [⟨4400, 20010330, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00229: decreto-legge 2006-05-12 n. 173, art_1-quinquies__para_1: rinvio a comma abrogato -/
theorem r_E00229 : esitoAl ⟨0, [⟨2000, 0, [(500, 20140314)]⟩]⟩ ⟨0, 2000, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00230: decreto-legge 1996-12-31 n. 669, art_16__para_1: rinvio ad articolo abrogato -/
theorem r_E00230 : esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00232: legge 1956-12-01 n. 1436, art_3: rinvio ad articolo abrogato -/
theorem r_E00232 : esitoAl ⟨0, [⟨11700, 19570110, []⟩]⟩ ⟨0, 11700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00233: decreto del presidente della repubblica 1976-08-12 n. 667, art_8: rinvio ad articolo abrogato -/
theorem r_E00233 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00234: decreto legislativo 2013-03-14 n. 33, art_7-bis__para_5: rinvio ad articolo abrogato -/
theorem r_E00234 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00235: decreto legislativo 2007-11-21 n. 231, art_48: rinvio ad articolo abrogato -/
theorem r_E00235 : esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00236: decreto 2012-02-07 n. 25, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00236 : esitoAl ⟨0, [⟨10500, 20260408, []⟩]⟩ ⟨0, 10500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00238: legge 1979-03-28 n. 88, art_63: rinvio ad articolo abrogato -/
theorem r_E00238 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00239: legge 1979-03-28 n. 88, art_139: rinvio ad articolo abrogato -/
theorem r_E00239 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00240: decreto 2004-07-23 n. 222, art_1__para_1.__point_c: rinvio ad articolo abrogato -/
theorem r_E00240 : esitoAl ⟨0, [⟨3800, 20100304, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00241: decreto 2004-07-23 n. 222, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00241 : esitoAl ⟨0, [⟨3800, 20100304, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00242: decreto del presidente della repubblica 1992-11-20 n. 474, art_5__para_1.__point_g: rinvio ad articolo abrogato -/
theorem r_E00242 : esitoAl ⟨0, [⟨400, 19940418, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00243: decreto 2004-07-23 n. 223, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00243 : esitoAl ⟨0, [⟨3800, 20100304, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00244: decreto 2004-07-23 n. 223, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00244 : esitoAl ⟨0, [⟨3900, 20100304, []⟩]⟩ ⟨0, 3900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00245: decreto 2004-07-23 n. 223, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00245 : esitoAl ⟨0, [⟨3800, 20100304, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00246: decreto-legge 1995-01-31 n. 26, art_4__para_2: rinvio a comma abrogato -/
theorem r_E00246 : esitoAl ⟨0, [⟨1200, 0, [(100, 20000818)]⟩]⟩ ⟨0, 1200, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00247: decreto 2004-06-23 n. 225, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00247 : esitoAl ⟨0, [⟨11200, 20180810, []⟩]⟩ ⟨0, 11200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00248: decreto legislativo 1999-10-29 n. 419, art_3__para_9: rinvio ad articolo abrogato -/
theorem r_E00248 : esitoAl ⟨0, [⟨1000, 20060324, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00249: decreto 2012-01-19 n. 32, art_4__para_4: rinvio ad articolo abrogato -/
theorem r_E00249 : esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00250: decreto legislativo 2021-02-02 n. 9, art_3__para_1: rinvio a comma abrogato -/
theorem r_E00250 : esitoAl ⟨0, [⟨5000, 0, [(200, 20240328)]⟩]⟩ ⟨0, 5000, 200, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00251: decreto del presidente della repubblica 1979-03-31 n. 94, art_6: rinvio ad articolo abrogato -/
theorem r_E00251 : esitoAl ⟨0, [⟨2800, 19980722, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00252: legge 1992-02-05 n. 92, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00252 : esitoAl ⟨0, [⟨3100, 20001229, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00253: decreto-legge 2013-04-26 n. 43, art_5__para_6: rinvio ad articolo abrogato -/
theorem r_E00253 : esitoAl ⟨0, [⟨1100, 20211108, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00254: decreto del presidente della repubblica 2007-12-08 n. 265, art_3__para_2: rinvio ad articolo abrogato -/
theorem r_E00254 : esitoAl ⟨0, [⟨11200, 20180810, []⟩]⟩ ⟨0, 11200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00255: decreto-legge 1991-03-16 n. 83, art_8__para_2: rinvio ad articolo abrogato -/
theorem r_E00255 : esitoAl ⟨0, [⟨4400, 19971218, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00256: decreto-legge 1991-03-16 n. 83, art_8__para_3: rinvio ad articolo abrogato -/
theorem r_E00256 : esitoAl ⟨0, [⟨4400, 19971218, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00257: decreto 2016-10-25 n. 245, art_2__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00257 : esitoAl ⟨0, [⟨900, 20170616, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00258: decreto 2016-10-25 n. 245, art_6__para_2.__point_a: rinvio ad articolo abrogato -/
theorem r_E00258 : esitoAl ⟨0, [⟨900, 20170616, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00259: decreto-legge 2009-09-25 n. 135, art_5__para_2: rinvio ad articolo abrogato -/
theorem r_E00259 : esitoAl ⟨0, [⟨1700, 20140314, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00261: decreto del presidente della repubblica 1975-03-28 n. 469, art_9: rinvio ad articolo abrogato -/
theorem r_E00261 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00262: decreto del presidente della repubblica 1975-03-28 n. 471, art_5: rinvio ad articolo abrogato -/
theorem r_E00262 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00263: decreto 2022-08-25 n. 164, art_9__para_4: rinvio a comma abrogato -/
theorem r_E00263 : esitoAl ⟨0, [⟨208, 0, [(200, 20251202)]⟩]⟩ ⟨0, 208, 200, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00264: legge 1965-07-26 n. 965, art_21: rinvio ad articolo abrogato -/
theorem r_E00264 : esitoAl ⟨0, [⟨100, 19840210, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00265: decreto 2002-02-25 n. 84, art_1__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00265 : esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00266: decreto 2002-02-25 n. 84, art_2__para_2.__point_j: rinvio ad articolo abrogato -/
theorem r_E00266 : esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00267: decreto 2002-02-25 n. 84, art_3__para_7: rinvio ad articolo abrogato -/
theorem r_E00267 : esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00268: decreto 2002-02-25 n. 84, art_6__para_4: rinvio ad articolo abrogato -/
theorem r_E00268 : esitoAl ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00269: decreto del presidente della repubblica 1975-03-28 n. 474, art_12: rinvio ad articolo abrogato -/
theorem r_E00269 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00270: legge 1999-03-08 n. 50, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00270 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00271: legge 1999-03-08 n. 50, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00271 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00273: decreto del presidente della repubblica 1975-03-28 n. 475, art_5: rinvio ad articolo abrogato -/
theorem r_E00273 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00274: decreto del presidente della repubblica 2006-04-06 n. 207, art_2__para_1.__point_e: rinvio ad articolo abrogato -/
theorem r_E00274 : esitoAl ⟨0, [⟨100, 20201230, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00278: decreto 1997-06-13 n. 194, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00278 : esitoAl ⟨0, [⟨900, 20010326, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00279: legge 2004-08-23 n. 243, art_1__para_27.__point_c: rinvio ad articolo abrogato -/
theorem r_E00279 : esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00280: decreto del presidente della repubblica 1975-05-22 n. 480, art_21: rinvio ad articolo abrogato -/
theorem r_E00280 : esitoAl ⟨0, [⟨700, 19980331, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00281: decreto del presidente della repubblica 2004-07-27 n. 242, art_2__para_5: rinvio ad articolo abrogato -/
theorem r_E00281 : esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00282: decreto del presidente della repubblica 1994-03-15 n. 197, art_8__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00282 : esitoAl ⟨0, [⟨1100, 20160826, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00283: decreto 1994-09-21 n. 605, art_2__para_2: rinvio ad articolo abrogato -/
theorem r_E00283 : esitoAl ⟨0, [⟨2500, 19990511, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00284: decreto 1994-09-21 n. 605, art_3__para_2: rinvio ad articolo abrogato -/
theorem r_E00284 : esitoAl ⟨0, [⟨700, 19990511, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00285: legge 1979-04-03 n. 112, art_11: rinvio ad articolo abrogato -/
theorem r_E00285 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00286: decreto 2001-05-11 n. 359, art_1__para_1.__point_f: rinvio ad articolo abrogato -/
theorem r_E00286 : esitoAl ⟨0, [⟨900, 20050907, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00289: legge 1963-02-18 n. 301, art_10: rinvio ad articolo abrogato -/
theorem r_E00289 : esitoAl ⟨0, [⟨35400, 19701228, []⟩]⟩ ⟨0, 35400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00290: decreto 2013-04-22 n. 66, art_4__para_4.__point_b: rinvio ad articolo abrogato -/
theorem r_E00290 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00293: decreto-legge 1995-10-27 n. 444, art_3__para_17.__point_c: rinvio ad articolo abrogato -/
theorem r_E00293 : esitoAl ⟨0, [⟨4700, 20000818, []⟩]⟩ ⟨0, 4700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00294: decreto-legge 1995-10-27 n. 444, art_8__para_1: rinvio ad articolo abrogato -/
theorem r_E00294 : esitoAl ⟨0, [⟨11400, 20000818, []⟩]⟩ ⟨0, 11400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00295: decreto-legge 1995-10-27 n. 444, art_8__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00295 : esitoAl ⟨0, [⟨10800, 20000818, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00296: decreto-legge 1995-10-27 n. 444, art_8__para_1.__point_b: rinvio ad articolo abrogato -/
theorem r_E00296 : esitoAl ⟨0, [⟨7000, 20000818, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00297: decreto-legge 1995-10-27 n. 444, art_8__para_1.__point_f: rinvio ad articolo abrogato -/
theorem r_E00297 : esitoAl ⟨0, [⟨7500, 20000818, []⟩]⟩ ⟨0, 7500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00298: decreto-legge 1995-10-27 n. 444, art_9__para_1.__point_d: rinvio ad articolo abrogato -/
theorem r_E00298 : esitoAl ⟨0, [⟨2900, 20000818, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00299: decreto-legge 1995-10-27 n. 444, art_10__para_3: rinvio ad articolo abrogato -/
theorem r_E00299 : esitoAl ⟨0, [⟨3700, 20000818, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00300: decreto-legge 2011-12-29 n. 216, art_9__para_1: rinvio ad articolo abrogato -/
theorem r_E00300 : esitoAl ⟨0, [⟨500, 20110226, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00301: decreto-legge 2011-12-29 n. 216, art_14__para_2-quinquies: rinvio a comma abrogato -/
theorem r_E00301 : esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00302: decreto 2024-09-18 n. 132, art_5__para_4.__point_b: rinvio ad articolo abrogato -/
theorem r_E00302 : esitoAl ⟨0, [⟨10900, 20241231, []⟩]⟩ ⟨0, 10900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00303: decreto legislativo 2004-10-06 n. 251, art_17__para_2: rinvio ad articolo abrogato -/
theorem r_E00303 : esitoAl ⟨0, [⟨7200, 20150615, []⟩]⟩ ⟨0, 7200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00304: legge 1962-08-12 n. 1290, art_9: rinvio ad articolo abrogato -/
theorem r_E00304 : esitoAl ⟨0, [⟨3400, 19980220, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00305: legge 2000-12-29 n. 413, art_3__para_1: rinvio ad articolo abrogato -/
theorem r_E00305 : esitoAl ⟨0, [⟨400, 20180521, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00306: decreto-legge 2013-06-21 n. 69, art_31__para_3: rinvio ad articolo abrogato -/
theorem r_E00306 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00307: decreto-legge 2013-06-21 n. 69, art_31__para_3: rinvio ad articolo abrogato -/
theorem r_E00307 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00308: decreto-legge 2013-06-21 n. 69, art_31__para_5: rinvio ad articolo abrogato -/
theorem r_E00308 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00309: decreto-legge 2006-07-04 n. 223, art_33__para_3: rinvio ad articolo abrogato -/
theorem r_E00309 : esitoAl ⟨0, [⟨1600, 20140811, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00312: decreto-legge 1993-08-30 n. 331, art_48__para_2: rinvio ad articolo abrogato -/
theorem r_E00312 : esitoAl ⟨0, [⟨2800, 19980722, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00313: decreto 2015-05-11 n. 108, art_8__para_2: rinvio ad articolo abrogato -/
theorem r_E00313 : esitoAl ⟨0, [⟨700, 20180810, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00314: decreto del presidente della repubblica 2007-12-29 n. 275, art_1: rinvio ad articolo abrogato -/
theorem r_E00314 : esitoAl ⟨0, [⟨700, 20080109, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00315: decreto del presidente della repubblica 1982-08-09 n. 525, art_1: rinvio ad articolo abrogato -/
theorem r_E00315 : esitoAl ⟨0, [⟨5000, 19820807, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00316: decreto-legge 2017-02-09 n. 8, art_5__para_2: rinvio a comma abrogato -/
theorem r_E00316 : esitoAl ⟨0, [⟨1100, 0, [(100, 20170413)]⟩]⟩ ⟨0, 1100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00317: decreto legislativo 2002-05-30 n. 113, art_299__para_1: rinvio ad articolo abrogato -/
theorem r_E00317 : esitoAl ⟨0, [⟨600, 20020530, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00318: decreto-legge 1973-11-05 n. 660, art_1: rinvio ad articolo abrogato -/
theorem r_E00318 : esitoAl ⟨0, [⟨1200, 19980722, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00319: decreto 1999-02-17 n. 72, art_9__para_1.__point_c: rinvio ad articolo abrogato -/
theorem r_E00319 : esitoAl ⟨0, [⟨400, 20030604, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00320: decreto 2016-12-28 n. 265, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00320 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00321: decreto legislativo 2000-11-23 n. 427, art_8__para_1: rinvio ad articolo abrogato -/
theorem r_E00321 : esitoAl ⟨0, [⟨3100, 20040122, []⟩]⟩ ⟨0, 3100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00322: decreto 2002-05-16 n. 109, art_1: rinvio ad articolo abrogato -/
theorem r_E00322 : esitoAl ⟨0, [⟨800, 20170529, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00323: decreto 2002-05-16 n. 109, art_5__para_2: rinvio ad articolo abrogato -/
theorem r_E00323 : esitoAl ⟨0, [⟨800, 20170529, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00325: legge 1969-06-23 n. 314, art_5: rinvio ad articolo abrogato -/
theorem r_E00325 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00326: legge 1969-06-23 n. 314, art_7: rinvio ad articolo abrogato -/
theorem r_E00326 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00327: decreto del presidente della repubblica 1985-10-31 n. 827, art_1: rinvio ad articolo che non esiste -/
theorem r_E00327 : ([100, 200, 300, 400, 500, 600, 700, 800, 900, 1000, 1100, 1200, 1300, 1400, 1500, 1600, 1700, 1800, 1900, 2000, 2100, 2200, 2300, 2400, 2500, 2600, 2700, 2800, 2900, 3000, 3100, 3200, 3300, 3400, 3500, 3600, 3700, 3800, 3900, 4000, 4100, 4200, 4300, 4400, 4500, 4600, 4700, 4800, 4900, 5000, 5100, 5200, 5300, 5400, 5500, 5600, 5700, 5800, 5900, 6000, 6100, 6200, 6300, 6400, 6500, 6600, 6700, 6800, 6900, 7000, 7100, 7200, 7300, 7400, 7500, 7600, 7700, 7800, 7900, 8000, 8100, 8200, 8300, 8400, 8500, 8600, 8700, 8800, 8900, 9000, 9100, 9200, 9300, 9400, 9500, 9600, 9700, 9800, 9900, 10000, 10100, 10200, 10300, 10400, 10500, 10600, 10700, 10800, 10900, 11000, 11100, 11200, 11300, 11400, 11500, 11600, 11700, 11800, 11900, 12000, 12100, 12200, 12300, 12400, 12500, 12600, 12700, 12800, 12900, 13000, 13100, 13200, 13300, 13400, 13500, 13600, 13700, 13800, 13900, 14000, 14100, 14200, 14300, 14400, 14500, 14600, 14700, 14800, 14900, 15000, 15100, 15200, 15300, 15400, 15500, 15600, 15700, 15800, 15900, 16000, 16100, 16200, 16300, 16400, 16500, 16600, 16700, 16800, 16900, 17000, 17100, 17200, 17300, 17400, 17500, 17600, 17700, 17800, 17900, 18000, 18100, 18200, 18300, 18400, 18500, 18600, 18700, 18800, 18900, 19000, 19100, 19200, 19300, 19400, 19500, 19600, 19700, 19800, 19900, 20000, 20100, 20200, 20300, 20400, 20500, 20600, 20700, 20800, 20900, 21000, 21100, 21200, 21300, 21400, 21500, 21600, 21700, 21800, 21900, 22000, 22100, 22200, 22300, 22400, 22500, 22600, 22700, 22800, 22900, 23000, 23100, 23200, 23300, 23400, 23500, 23600, 23700, 23800, 23900, 24000, 24100, 24200, 24300, 24400, 24500, 24600, 24700, 24800, 24900, 25000, 25100, 25200, 25300, 25400, 25500, 25600, 25700, 25800, 25900, 26000, 26100, 26200, 26300, 26400, 26500, 26600, 26700, 26800, 26900, 27000, 27100, 27200, 27300, 27400, 27500, 27600, 27700, 27800, 27900, 28000, 28100, 28200, 28300, 28400, 28500, 28600, 28700, 28800, 28900, 29000, 29100, 29200, 29300, 29400, 29500, 29600, 29700, 29800, 29900, 30000, 30100, 30200, 30300, 30400, 30500, 30600, 30700, 30800, 30900, 31000, 31100, 31200, 31300, 31400, 31500, 31600, 31700, 31800, 31900, 32000, 32100, 32200, 32300, 32400, 32500, 32600, 32700, 32800, 32900, 33000, 33100, 33200, 33300, 33400] : List Nat).contains 35200 = false := by decide +kernel

/-- E00328: decreto-legge 2005-01-31 n. 7, art_3__para_1: rinvio a comma abrogato -/
theorem r_E00328 : esitoAl ⟨0, [⟨6000, 0, [(400, 20151228)]⟩]⟩ ⟨0, 6000, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00329: decreto-legge 2012-06-06 n. 73, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00329 : esitoAl ⟨0, [⟨35700, 20160418, []⟩]⟩ ⟨0, 35700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00330: decreto legislativo 2000-05-19 n. 139, art_31__para_1: rinvio a comma abrogato -/
theorem r_E00330 : esitoAl ⟨0, [⟨4500, 0, [(1000, 20010330)]⟩]⟩ ⟨0, 4500, 1000, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00331: legge 2003-03-07 n. 38, art_1__para_2.__point_q: rinvio ad articolo abrogato -/
theorem r_E00331 : esitoAl ⟨0, [⟨2700, 20050527, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00332: decreto 2008-01-18 n. 40, art_5__para_1: rinvio ad articolo abrogato -/
theorem r_E00332 : esitoAl ⟨0, [⟨3000, 20180810, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00333: legge 1954-08-09 n. 635, art_7: rinvio ad articolo abrogato -/
theorem r_E00333 : esitoAl ⟨0, [⟨100, 19520702, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00334: decreto del presidente della repubblica 1979-03-13 n. 144, art_1: rinvio ad articolo abrogato -/
theorem r_E00334 : esitoAl ⟨0, [⟨13000, 20030423, []⟩]⟩ ⟨0, 13000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00335: legge 1949-12-23 n. 951, art_1: rinvio ad articolo abrogato -/
theorem r_E00335 : esitoAl ⟨0, [⟨100, 20101213, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00336: decreto legislativo 1995-02-25 n. 77, art_121__para_4: rinvio ad articolo abrogato -/
theorem r_E00336 : esitoAl ⟨0, [⟨4400, 20000818, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00337: decreto del presidente della repubblica 1952-08-16 n. 1319, art_9: rinvio ad articolo abrogato -/
theorem r_E00337 : esitoAl ⟨0, [⟨3600, 19570110, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00338: decreto-legge 1993-09-14 n. 358, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00338 : esitoAl ⟨0, [⟨1300, 20060412, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00339: decreto legislativo 2006-12-15 n. 307, art_5__para_4: rinvio ad articolo abrogato -/
theorem r_E00339 : esitoAl ⟨0, [⟨7500, 20100201, []⟩]⟩ ⟨0, 7500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00342: decreto-legge 2012-06-22 n. 83, art_52__para_1: rinvio ad articolo abrogato -/
theorem r_E00342 : esitoAl ⟨0, [⟨18803, 20200903, []⟩]⟩ ⟨0, 18803, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00343: legge 2009-12-31 n. 196, art_10__para_9: rinvio a comma abrogato -/
theorem r_E00343 : esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00344: decreto del presidente della repubblica 1982-03-10 n. 149, art_5: rinvio ad articolo abrogato -/
theorem r_E00344 : esitoAl ⟨0, [⟨35200, 20100315, []⟩]⟩ ⟨0, 35200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00345: decreto-legge 1987-08-31 n. 359, art_11__para_1: rinvio ad articolo abrogato -/
theorem r_E00345 : esitoAl ⟨0, [⟨600, 19950225, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00347: legge 1968-03-14 n. 262, art_2: rinvio ad articolo abrogato -/
theorem r_E00347 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00348: decreto-legge 1991-05-13 n. 151, art_10__para_2: rinvio ad articolo abrogato -/
theorem r_E00348 : esitoAl ⟨0, [⟨2400, 19930901, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00349: legge 1999-04-08 n. 87, art_4__para_1: rinvio a comma abrogato -/
theorem r_E00349 : esitoAl ⟨0, [⟨4200, 0, [(200, 20000218)]⟩]⟩ ⟨0, 4200, 200, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00350: decreto-legge 1993-09-17 n. 364, art_5__para_2: rinvio ad articolo abrogato -/
theorem r_E00350 : esitoAl ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00351: decreto-legge 2013-09-12 n. 104, art_24__para_2: rinvio a comma abrogato -/
theorem r_E00351 : esitoAl ⟨0, [⟨500, 0, [(400, 20161125)]⟩]⟩ ⟨0, 500, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00352: legge 2012-06-28 n. 92, art_1__para_13: rinvio a comma abrogato -/
theorem r_E00352 : esitoAl ⟨0, [⟨3200, 0, [(500, 20150615)]⟩]⟩ ⟨0, 3200, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00353: decreto del presidente della repubblica 1973-11-01 n. 687, art_7: rinvio ad articolo abrogato -/
theorem r_E00353 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00354: legge 2004-12-15 n. 308, art_1__para_9.__point_f: rinvio a comma abrogato -/
theorem r_E00354 : esitoAl ⟨0, [⟨100, 0, [(200, 20160418)]⟩]⟩ ⟨0, 100, 200, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00355: legge 1975-04-14 n. 128, art_6: rinvio ad articolo abrogato -/
theorem r_E00355 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00356: legge 1975-04-14 n. 128, art_10: rinvio ad articolo abrogato -/
theorem r_E00356 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00357: decreto del presidente della repubblica 1978-04-05 n. 131, art_6: rinvio ad articolo abrogato -/
theorem r_E00357 : esitoAl ⟨0, [⟨4700, 19971218, []⟩]⟩ ⟨0, 4700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00360: decreto del presidente della repubblica 1973-11-01 n. 689, art_9: rinvio ad articolo abrogato -/
theorem r_E00360 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00361: legge 1966-04-23 n. 218, art_74: rinvio ad articolo abrogato -/
theorem r_E00361 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00362: legge 1966-04-23 n. 218, art_77: rinvio ad articolo abrogato -/
theorem r_E00362 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00363: decreto del presidente della repubblica 1973-11-01 n. 690, art_9: rinvio ad articolo abrogato -/
theorem r_E00363 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00364: legge 1999-12-23 n. 489, art_22__para_4: rinvio a comma abrogato -/
theorem r_E00364 : esitoAl ⟨0, [⟨1400, 0, [(400, 20100315)]⟩]⟩ ⟨0, 1400, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00365: legge 1968-03-18 n. 269, art_9: rinvio ad articolo abrogato -/
theorem r_E00365 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00366: decreto legislativo 1998-10-20 n. 368, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00366 : esitoAl ⟨0, [⟨14800, 20040122, []⟩]⟩ ⟨0, 14800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00367: decreto legislativo 1998-10-20 n. 368, art_3__para_3: rinvio ad articolo abrogato -/
theorem r_E00367 : esitoAl ⟨0, [⟨15500, 20060324, []⟩]⟩ ⟨0, 15500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00368: decreto del presidente del consiglio dei ministri 2013-08-23 n. 109, art_3__para_1: rinvio ad articolo abrogato -/
theorem r_E00368 : esitoAl ⟨0, [⟨5800, 20160826, []⟩]⟩ ⟨0, 5800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00369: legge 1975-04-26 n. 132, art_33: rinvio ad articolo abrogato -/
theorem r_E00369 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00370: legge 1975-04-26 n. 132, art_45: rinvio ad articolo abrogato -/
theorem r_E00370 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00371: legge 1975-04-26 n. 132, art_96: rinvio ad articolo abrogato -/
theorem r_E00371 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00372: legge 1975-04-26 n. 132, art_110: rinvio ad articolo abrogato -/
theorem r_E00372 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00373: legge 1975-04-26 n. 132, art_116: rinvio ad articolo abrogato -/
theorem r_E00373 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00374: legge 1975-04-26 n. 132, art_131: rinvio ad articolo abrogato -/
theorem r_E00374 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00375: legge 1975-04-26 n. 132, art_150: rinvio ad articolo abrogato -/
theorem r_E00375 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00376: legge 1975-04-26 n. 132, art_158: rinvio ad articolo abrogato -/
theorem r_E00376 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00377: legge 1975-04-26 n. 132, art_162: rinvio ad articolo abrogato -/
theorem r_E00377 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00378: legge 1992-02-10 n. 145, art_1__para_5: rinvio ad articolo abrogato -/
theorem r_E00378 : esitoAl ⟨0, [⟨3500, 20001229, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00379: decreto 1997-12-05 n. 494, art_4__para_2: rinvio ad articolo abrogato -/
theorem r_E00379 : esitoAl ⟨0, [⟨800, 19980722, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00380: decreto 1997-12-05 n. 494, art_4__para_3: rinvio ad articolo abrogato -/
theorem r_E00380 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00381: decreto del presidente della repubblica 1982-03-10 n. 163, art_47: rinvio ad articolo abrogato -/
theorem r_E00381 : esitoAl ⟨0, [⟨6500, 19970515, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00382: decreto-legge 1994-11-24 n. 646, art_6__para_10: rinvio ad articolo abrogato -/
theorem r_E00382 : esitoAl ⟨0, [⟨4400, 20000818, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00383: decreto 1999-11-03 n. 509, art_13__para_4: rinvio a comma abrogato -/
theorem r_E00383 : esitoAl ⟨0, [⟨200, 0, [(400, 20050331)]⟩]⟩ ⟨0, 200, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00384: decreto legislativo 2012-06-28 n. 106, art_1__para_2: rinvio a comma abrogato -/
theorem r_E00384 : esitoAl ⟨0, [⟨500, 0, [(400, 20161125)]⟩]⟩ ⟨0, 500, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00385: decreto del presidente della repubblica 1956-03-20 n. 321, art_18: rinvio ad articolo abrogato -/
theorem r_E00385 : esitoAl ⟨0, [⟨4000, 20080409, []⟩]⟩ ⟨0, 4000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00386: legge 1978-04-27 n. 143, art_42: rinvio ad articolo abrogato -/
theorem r_E00386 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00387: legge 1978-04-27 n. 143, art_43: rinvio ad articolo abrogato -/
theorem r_E00387 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00388: legge 1978-04-27 n. 143, art_63: rinvio ad articolo abrogato -/
theorem r_E00388 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00389: legge 1978-04-27 n. 143, art_71: rinvio ad articolo abrogato -/
theorem r_E00389 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00390: legge 1978-04-27 n. 143, art_119: rinvio ad articolo abrogato -/
theorem r_E00390 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00391: legge 1978-04-27 n. 143, art_138: rinvio ad articolo abrogato -/
theorem r_E00391 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00392: legge 1978-04-27 n. 143, art_146: rinvio ad articolo abrogato -/
theorem r_E00392 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00393: legge 1978-04-27 n. 143, art_186: rinvio ad articolo abrogato -/
theorem r_E00393 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00394: legge 1978-04-27 n. 143, art_194: rinvio ad articolo abrogato -/
theorem r_E00394 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00396: decreto del presidente della repubblica 1972-01-14 n. 2, art_11: rinvio ad articolo abrogato -/
theorem r_E00396 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00397: decreto del presidente della repubblica 1972-01-14 n. 3, art_16: rinvio ad articolo abrogato -/
theorem r_E00397 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00398: decreto del presidente della repubblica 1972-01-14 n. 4, art_10: rinvio ad articolo abrogato -/
theorem r_E00398 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00399: decreto legislativo 2015-09-14 n. 151, art_17__para_3: rinvio ad articolo abrogato -/
theorem r_E00399 : esitoAl ⟨0, [⟨3900, 20180810, []⟩]⟩ ⟨0, 3900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00400: decreto-legge 2001-11-23 n. 411, art_3__para_1: rinvio ad articolo abrogato -/
theorem r_E00400 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00401: legge 2004-12-30 n. 311, art_1__para_86: rinvio a comma abrogato -/
theorem r_E00401 : esitoAl ⟨0, [⟨6600, 0, [(300, 20161211)]⟩]⟩ ⟨0, 6600, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00404: decreto del presidente della repubblica 1972-01-14 n. 5, art_13: rinvio ad articolo abrogato -/
theorem r_E00404 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00405: decreto legislativo 1948-04-09 n. 282, art_2: rinvio ad articolo abrogato -/
theorem r_E00405 : esitoAl ⟨0, [⟨10800, 19570110, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00406: decreto del presidente della repubblica 1972-01-14 n. 6, art_9: rinvio ad articolo abrogato -/
theorem r_E00406 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00407: decreto-legge 1987-09-19 n. 382, art_5__para_2: rinvio ad articolo abrogato -/
theorem r_E00407 : esitoAl ⟨0, [⟨3200, 20010213, []⟩]⟩ ⟨0, 3200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00408: decreto del presidente della repubblica 1972-01-15 n. 7, art_11: rinvio ad articolo abrogato -/
theorem r_E00408 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00409: legge 1975-04-26 n. 147, art_11: rinvio ad articolo abrogato -/
theorem r_E00409 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00410: decreto del presidente della repubblica 1998-10-19 n. 390, art_2__para_1: rinvio a comma abrogato -/
theorem r_E00410 : esitoAl ⟨0, [⟨5100, 0, [(400, 20120329)]⟩]⟩ ⟨0, 5100, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00411: decreto del presidente della repubblica 1972-01-15 n. 8, art_10: rinvio ad articolo abrogato -/
theorem r_E00411 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00412: decreto del presidente della repubblica 1972-01-15 n. 9, art_8: rinvio ad articolo abrogato -/
theorem r_E00412 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00413: decreto del presidente della repubblica 1972-01-15 n. 10, art_13: rinvio ad articolo abrogato -/
theorem r_E00413 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00414: legge 1964-05-31 n. 357, art_4: rinvio ad articolo abrogato -/
theorem r_E00414 : esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00415: decreto del presidente della repubblica 1972-01-15 n. 11, art_10: rinvio ad articolo abrogato -/
theorem r_E00415 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00416: legge 1978-04-27 n. 155, art_11: rinvio ad articolo abrogato -/
theorem r_E00416 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00417: decreto-legge 1998-01-30 n. 6, art_12__para_5: rinvio ad articolo abrogato -/
theorem r_E00417 : esitoAl ⟨0, [⟨1700, 20000818, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00418: regio decreto-legge 1927-03-15 n. 436, art_24: rinvio ad articolo abrogato -/
theorem r_E00418 : esitoAl ⟨0, [⟨500, 19570110, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00419: decreto 1997-07-21 n. 278, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00419 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00420: decreto 2017-03-06 n. 58, art_2__para_1.__point_n: rinvio a comma che non esiste -/
theorem r_E00420 : ([100, 200, 300, 400, 500, 502, 600, 700, 800, 802, 900, 1000, 1100, 1200, 1300, 1400, 1500] : List Nat).contains 902 = false := by decide +kernel

/-- E00421: decreto 1994-10-26 n. 682, art_5__para_1: rinvio ad articolo abrogato -/
theorem r_E00421 : esitoAl ⟨0, [⟨700, 20060412, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00424: decreto legislativo 2017-05-29 n. 95, art_3__para_7: rinvio ad articolo abrogato -/
theorem r_E00424 : esitoAl ⟨0, [⟨219900, 20220805, []⟩]⟩ ⟨0, 219900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00425: legge 2002-08-01 n. 166, art_5__para_4: rinvio a comma abrogato -/
theorem r_E00425 : esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00426: decreto-legge 1977-03-18 n. 66, art_1: rinvio ad articolo abrogato -/
theorem r_E00426 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00427: legge 2001-02-23 n. 38, art_14__para_1: rinvio ad articolo abrogato -/
theorem r_E00427 : esitoAl ⟨0, [⟨7600, 20200109, []⟩]⟩ ⟨0, 7600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00428: decreto del presidente della repubblica 1997-12-02 n. 509, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00428 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00429: decreto del presidente della repubblica 1997-12-02 n. 509, art_1: rinvio ad articolo abrogato -/
theorem r_E00429 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00430: decreto del presidente della repubblica 1997-12-02 n. 509, art_1: rinvio ad articolo abrogato -/
theorem r_E00430 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00431: decreto legislativo 1993-02-04 n. 49, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00431 : esitoAl ⟨0, [⟨300, 20071106, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00432: legge 2013-12-27 n. 147, art_1__para_664: rinvio ad articolo abrogato -/
theorem r_E00432 : esitoAl ⟨0, [⟨1100, 20151228, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00433: decreto del presidente della repubblica 1997-07-16 n. 294, art_20__para_1: rinvio ad articolo abrogato -/
theorem r_E00433 : esitoAl ⟨0, [⟨1800, 20090702, []⟩]⟩ ⟨0, 1800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00434: legge 2013-12-27 n. 148, art_10__para_7: rinvio ad articolo abrogato -/
theorem r_E00434 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00435: legge 2013-12-27 n. 148, art_11__para_4: rinvio ad articolo abrogato -/
theorem r_E00435 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00436: decreto del presidente della repubblica 2000-06-10 n. 198, art_16__para_1: rinvio ad articolo abrogato -/
theorem r_E00436 : esitoAl ⟨0, [⟨600, 20060127, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00437: decreto 2008-04-07 n. 104, art_2__para_1.__point_g: rinvio ad articolo abrogato -/
theorem r_E00437 : esitoAl ⟨0, [⟨100, 20071121, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00438: legge 1999-05-13 n. 133, art_18__para_8: rinvio a comma abrogato -/
theorem r_E00438 : esitoAl ⟨0, [⟨1700, 0, [(300, 20001223)]⟩]⟩ ⟨0, 1700, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00439: legge 1999-05-13 n. 133, art_35__para_2.__point_c: rinvio ad articolo abrogato -/
theorem r_E00439 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00440: decreto-legge 2006-12-28 n. 300, art_5__para_1: rinvio a comma abrogato -/
theorem r_E00440 : esitoAl ⟨0, [⟨2000, 0, [(500, 20140314)]⟩]⟩ ⟨0, 2000, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00441: decreto-legge 2006-12-28 n. 300, art_6__para_5: rinvio ad articolo abrogato -/
theorem r_E00441 : esitoAl ⟨0, [⟨100, 20201230, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00442: decreto del presidente della repubblica 2005-02-11 n. 68, art_6__para_7: rinvio ad articolo abrogato -/
theorem r_E00442 : esitoAl ⟨0, [⟨1400, 20050307, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00443: decreto del presidente della repubblica 2005-02-11 n. 68, art_17__para_1: rinvio ad articolo abrogato -/
theorem r_E00443 : esitoAl ⟨0, [⟨800, 20050307, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00444: legge 1975-12-02 n. 576, art_27: rinvio ad articolo abrogato -/
theorem r_E00444 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00445: legge 1999-04-30 n. 136, art_19__para_2: rinvio a comma abrogato -/
theorem r_E00445 : esitoAl ⟨0, [⟨4400, 0, [(500, 20170621)]⟩]⟩ ⟨0, 4400, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00446: decreto del presidente della repubblica 2001-03-06 n. 55, art_6__para_1: rinvio ad articolo abrogato -/
theorem r_E00446 : esitoAl ⟨0, [⟨1000, 20160826, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00447: decreto legislativo 2001-02-28 n. 53, art_16__para_2: rinvio ad articolo abrogato -/
theorem r_E00447 : esitoAl ⟨0, [⟨2408, 20030530, []⟩]⟩ ⟨0, 2408, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00448: decreto legislativo 2001-02-28 n. 53, art_18__para_1: rinvio ad articolo abrogato -/
theorem r_E00448 : esitoAl ⟨0, [⟨2705, 20030530, []⟩]⟩ ⟨0, 2705, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00449: decreto legislativo 2001-02-28 n. 53, art_18__para_2: rinvio ad articolo abrogato -/
theorem r_E00449 : esitoAl ⟨0, [⟨2705, 20030530, []⟩]⟩ ⟨0, 2705, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00450: decreto-legge 1995-04-21 n. 120, art_8__para_1: rinvio ad articolo abrogato -/
theorem r_E00450 : esitoAl ⟨0, [⟨600, 20080409, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00451: decreto legislativo 2017-05-29 n. 97, art_13-ter__para_17: rinvio ad articolo abrogato -/
theorem r_E00451 : esitoAl ⟨0, [⟨22200, 20230422, []⟩]⟩ ⟨0, 22200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00452: decreto del presidente della repubblica 1985-10-31 n. 903, art_1: rinvio ad articolo abrogato -/
theorem r_E00452 : esitoAl ⟨0, [⟨8000, 19891130, []⟩]⟩ ⟨0, 8000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00453: legge 1990-08-08 n. 231, art_10__para_1: rinvio ad articolo abrogato -/
theorem r_E00453 : esitoAl ⟨0, [⟨500, 20020618, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00454: decreto legislativo 2005-04-15 n. 76, art_1__para_3: rinvio ad articolo abrogato -/
theorem r_E00454 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00455: decreto legislativo 2005-04-15 n. 76, art_2__para_5: rinvio ad articolo abrogato -/
theorem r_E00455 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00456: decreto legislativo 2005-04-15 n. 76, art_5__para_2.__point_d: rinvio ad articolo abrogato -/
theorem r_E00456 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00457: decreto del presidente del consiglio dei ministri 2013-12-05 n. 159, art_10__para_3: rinvio ad articolo abrogato -/
theorem r_E00457 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00458: decreto del presidente del consiglio dei ministri 2013-12-05 n. 159, art_12__para_5: rinvio ad articolo abrogato -/
theorem r_E00458 : esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00459: legge 2001-03-09 n. 59, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00459 : esitoAl ⟨0, [⟨15400, 20060324, []⟩]⟩ ⟨0, 15400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00460: legge 2001-12-28 n. 449, art_18__para_4: rinvio a comma abrogato -/
theorem r_E00460 : esitoAl ⟨0, [⟨1400, 0, [(400, 20100315)]⟩]⟩ ⟨0, 1400, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00461: decreto legislativo 2005-04-15 n. 77, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00461 : esitoAl ⟨0, [⟨4800, 20110914, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00462: decreto-legge 2008-06-25 n. 112, art_23__para_3: rinvio ad articolo abrogato -/
theorem r_E00462 : esitoAl ⟨0, [⟨5000, 20110914, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00463: decreto-legge 2008-06-25 n. 112, art_23__para_4: rinvio ad articolo abrogato -/
theorem r_E00463 : esitoAl ⟨0, [⟨5000, 20110914, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00464: decreto-legge 2008-06-25 n. 112, art_25__para_5: rinvio ad articolo abrogato -/
theorem r_E00464 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00465: decreto-legge 2008-06-25 n. 112, art_28__para_7: rinvio ad articolo abrogato -/
theorem r_E00465 : esitoAl ⟨0, [⟨1000, 20260928, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00466: decreto-legge 2008-06-25 n. 112, art_29__para_2: rinvio ad articolo abrogato -/
theorem r_E00466 : esitoAl ⟨0, [⟨3600, 20180810, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00467: decreto-legge 2008-06-25 n. 112, art_29__para_5: rinvio ad articolo abrogato -/
theorem r_E00467 : esitoAl ⟨0, [⟨3800, 20180810, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00468: decreto del presidente della repubblica 1997-07-25 n. 306, art_7__para_1: rinvio ad articolo abrogato -/
theorem r_E00468 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00469: decreto legislativo 2002-09-04 n. 198, art_1__para_1: rinvio a comma abrogato -/
theorem r_E00469 : esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00470: decreto legislativo 2002-09-04 n. 198, art_3__para_1: rinvio a comma abrogato -/
theorem r_E00470 : esitoAl ⟨0, [⟨100, 0, [(100, 20160418)]⟩]⟩ ⟨0, 100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00471: decreto legislativo 2005-03-07 n. 82, art_32__para_5: rinvio ad articolo abrogato -/
theorem r_E00471 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00472: decreto legislativo 2005-03-07 n. 82, art_44__para_1-bis: rinvio ad articolo abrogato -/
theorem r_E00472 : esitoAl ⟨0, [⟨2900, 20180810, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00473: legge 1975-05-27 n. 190, art_3: rinvio ad articolo abrogato -/
theorem r_E00473 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00474: legge 1980-12-22 n. 882, art_4: rinvio ad articolo abrogato -/
theorem r_E00474 : esitoAl ⟨0, [⟨4700, 19971218, []⟩]⟩ ⟨0, 4700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00475: legge 1980-12-22 n. 882, art_9: rinvio ad articolo abrogato -/
theorem r_E00475 : esitoAl ⟨0, [⟨4400, 19971218, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00479: legge 1953-10-16 n. 799, art_6: rinvio ad articolo abrogato -/
theorem r_E00479 : esitoAl ⟨0, [⟨1100, 20160418, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00480: legge 1978-05-16 n. 196, art_17: rinvio ad articolo abrogato -/
theorem r_E00480 : esitoAl ⟨0, [⟨700, 19980331, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00481: decreto 2013-08-09 n. 165, art_8__para_1: rinvio ad articolo abrogato -/
theorem r_E00481 : esitoAl ⟨0, [⟨2400, 20180810, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00482: decreto del presidente della repubblica 2001-10-22 n. 462, art_1: rinvio ad articolo abrogato -/
theorem r_E00482 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00483: legge 1972-03-11 n. 54, art_26: rinvio ad articolo abrogato -/
theorem r_E00483 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00484: legge 1972-03-11 n. 54, art_33: rinvio ad articolo abrogato -/
theorem r_E00484 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00485: legge 1972-03-11 n. 54, art_74: rinvio ad articolo abrogato -/
theorem r_E00485 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00486: legge 1972-03-11 n. 54, art_85: rinvio ad articolo abrogato -/
theorem r_E00486 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00487: legge 1972-03-11 n. 54, art_89: rinvio ad articolo abrogato -/
theorem r_E00487 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00488: legge 1972-03-11 n. 54, art_107: rinvio ad articolo abrogato -/
theorem r_E00488 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00489: legge 1972-03-11 n. 54, art_124: rinvio ad articolo abrogato -/
theorem r_E00489 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00490: legge 1972-03-11 n. 54, art_133: rinvio ad articolo abrogato -/
theorem r_E00490 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00491: decreto del presidente della repubblica 1994-04-20 n. 350, art_2__para_1: rinvio ad articolo abrogato -/
theorem r_E00491 : esitoAl ⟨0, [⟨2000, 20080806, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00492: decreto 2013-12-23 n. 163, art_7__para_6: rinvio a comma abrogato -/
theorem r_E00492 : esitoAl ⟨0, [⟨600, 0, [(102, 20171213)]⟩]⟩ ⟨0, 600, 102, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00493: decreto legislativo 2001-03-19 n. 68, art_8__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00493 : esitoAl ⟨0, [⟨600, 20100315, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00494: decreto 1995-10-13 n. 561, art_5__para_1.__point_l: rinvio ad articolo abrogato -/
theorem r_E00494 : esitoAl ⟨0, [⟨2200, 20000407, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00495: legge 1996-02-06 n. 52, art_13__para_2.__point_g: rinvio ad articolo abrogato -/
theorem r_E00495 : esitoAl ⟨0, [⟨1500, 19980424, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00496: legge 1996-02-06 n. 52, art_28__para_2: rinvio ad articolo abrogato -/
theorem r_E00496 : esitoAl ⟨0, [⟨400, 20001207, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00497: legge 1996-02-06 n. 52, art_28__para_2: rinvio ad articolo abrogato -/
theorem r_E00497 : esitoAl ⟨0, [⟨400, 20001207, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00498: decreto 1996-07-05 n. 420, art_1__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00498 : esitoAl ⟨0, [⟨4600, 20000818, []⟩]⟩ ⟨0, 4600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00499: decreto del presidente della repubblica 1967-06-14 n. 554, art_4: rinvio ad articolo abrogato -/
theorem r_E00499 : esitoAl ⟨0, [⟨1300, 19910109, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00500: decreto-legge 1983-11-07 n. 623, art_3__para_3: rinvio ad articolo abrogato -/
theorem r_E00500 : esitoAl ⟨0, [⟨4700, 19971218, []⟩]⟩ ⟨0, 4700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00501: legge 2015-12-28 n. 209, art_10__para_7: rinvio ad articolo abrogato -/
theorem r_E00501 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00502: legge 2015-12-28 n. 209, art_11__para_6: rinvio ad articolo abrogato -/
theorem r_E00502 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00503: decreto-legge 2014-03-06 n. 16, art_16__para_3: rinvio ad articolo abrogato -/
theorem r_E00503 : esitoAl ⟨0, [⟨200, 20160122, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00504: legge 1963-01-28 n. 20, art_4: rinvio ad articolo abrogato -/
theorem r_E00504 : esitoAl ⟨0, [⟨800, 20040206, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00505: legge 1993-11-12 n. 448, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00505 : esitoAl ⟨0, [⟨1300, 20060412, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00506: decreto del presidente della repubblica 1998-02-11 n. 53, art_1: rinvio ad articolo abrogato -/
theorem r_E00506 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00507: decreto legislativo 2005-05-27 n. 100, art_3__para_4: rinvio a comma abrogato -/
theorem r_E00507 : esitoAl ⟨0, [⟨6600, 0, [(300, 20161211)]⟩]⟩ ⟨0, 6600, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00508: legge 1980-07-23 n. 502, art_2: rinvio ad articolo abrogato -/
theorem r_E00508 : esitoAl ⟨0, [⟨3500, 20001229, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00509: decreto legislativo 2005-05-27 n. 102, art_8__para_7: rinvio ad articolo abrogato -/
theorem r_E00509 : esitoAl ⟨0, [⟨400, 20180521, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00511: decreto legislativo 2003-12-30 n. 366, art_3__para_4.__point_e: rinvio ad articolo abrogato -/
theorem r_E00511 : esitoAl ⟨0, [⟨1400, 20160622, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00513: legge 1969-02-28 n. 21, art_23: rinvio ad articolo abrogato -/
theorem r_E00513 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00514: legge 1969-02-28 n. 21, art_67: rinvio ad articolo abrogato -/
theorem r_E00514 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00515: legge 1969-02-28 n. 21, art_80: rinvio ad articolo abrogato -/
theorem r_E00515 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00516: legge 1969-02-28 n. 21, art_84: rinvio ad articolo abrogato -/
theorem r_E00516 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00517: legge 1969-02-28 n. 21, art_108: rinvio ad articolo abrogato -/
theorem r_E00517 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00518: legge 1969-02-28 n. 21, art_119: rinvio ad articolo abrogato -/
theorem r_E00518 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00519: legge 1987-02-26 n. 49, art_10__para_1: rinvio ad articolo abrogato -/
theorem r_E00519 : esitoAl ⟨0, [⟨300, 19990511, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00521: decreto del presidente della repubblica 1978-07-31 n. 1017, art_13: rinvio ad articolo abrogato -/
theorem r_E00521 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00522: decreto 1998-01-19 n. 63, art_1__para_1: rinvio a comma abrogato -/
theorem r_E00522 : esitoAl ⟨0, [⟨4300, 0, [(100, 20100315)]⟩]⟩ ⟨0, 4300, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00523: legge 2000-08-10 n. 246, art_5__para_3: rinvio ad articolo abrogato -/
theorem r_E00523 : esitoAl ⟨0, [⟨300, 20001005, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00524: decreto-legge 1996-08-08 n. 437, art_7__para_3: rinvio ad articolo abrogato -/
theorem r_E00524 : esitoAl ⟨0, [⟨1000, 20080806, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00526: legge 2000-08-10 n. 252, art_2__para_2: rinvio ad articolo abrogato -/
theorem r_E00526 : esitoAl ⟨0, [⟨1000, 20060324, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00527: decreto legislativo 2001-02-28 n. 87, art_29__para_1: rinvio a comma abrogato -/
theorem r_E00527 : esitoAl ⟨0, [⟨300, 0, [(5700, 20131227)]⟩]⟩ ⟨0, 300, 5700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00528: decreto legislativo 1997-09-15 n. 342, art_18__para_3: rinvio ad articolo abrogato -/
theorem r_E00528 : esitoAl ⟨0, [⟨8700, 20000818, []⟩]⟩ ⟨0, 8700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00529: decreto legislativo 1997-09-15 n. 342, art_18__para_3: rinvio ad articolo abrogato -/
theorem r_E00529 : esitoAl ⟨0, [⟨8700, 20000818, []⟩]⟩ ⟨0, 8700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00530: decreto legislativo 1997-09-15 n. 342, art_18__para_5: rinvio ad articolo abrogato -/
theorem r_E00530 : esitoAl ⟨0, [⟨8900, 20000818, []⟩]⟩ ⟨0, 8900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00531: decreto legislativo 1997-09-15 n. 342, art_18__para_5: rinvio ad articolo abrogato -/
theorem r_E00531 : esitoAl ⟨0, [⟨8900, 20000818, []⟩]⟩ ⟨0, 8900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00532: decreto legislativo 1997-09-15 n. 342, art_18__para_5: rinvio ad articolo abrogato -/
theorem r_E00532 : esitoAl ⟨0, [⟨8700, 20000818, []⟩]⟩ ⟨0, 8700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00533: decreto legislativo 1997-09-15 n. 342, art_18__para_5: rinvio ad articolo abrogato -/
theorem r_E00533 : esitoAl ⟨0, [⟨8800, 20000818, []⟩]⟩ ⟨0, 8800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00534: decreto 1990-10-06 n. 460, art_9__para_4: rinvio ad articolo abrogato -/
theorem r_E00534 : esitoAl ⟨0, [⟨200, 19880823, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00536: decreto legislativo 2016-01-12 n. 6, art_16__para_1: rinvio a comma abrogato -/
theorem r_E00536 : esitoAl ⟨0, [⟨100, 0, [(500, 20210927)]⟩]⟩ ⟨0, 100, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00537: decreto legislativo 2016-01-12 n. 6, art_17__para_2: rinvio a comma abrogato -/
theorem r_E00537 : esitoAl ⟨0, [⟨100, 0, [(500, 20210927)]⟩]⟩ ⟨0, 100, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00538: legge 2001-03-29 n. 86, art_8__para_1: rinvio a comma abrogato -/
theorem r_E00538 : esitoAl ⟨0, [⟨1600, 0, [(100, 20100315)]⟩]⟩ ⟨0, 1600, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00539: legge 1974-05-22 n. 224, art_7: rinvio ad articolo abrogato -/
theorem r_E00539 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00540: legge 1987-03-03 n. 59, art_15__para_1: rinvio a comma abrogato -/
theorem r_E00540 : esitoAl ⟨0, [⟨1400, 0, [(700, 20070514)]⟩]⟩ ⟨0, 1400, 700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00541: legge 1953-04-29 n. 430, art_16: rinvio ad articolo abrogato -/
theorem r_E00541 : esitoAl ⟨0, [⟨4200, 19570110, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00542: decreto del presidente della repubblica 1955-03-18 n. 364, art_7: rinvio ad articolo abrogato -/
theorem r_E00542 : esitoAl ⟨0, [⟨4200, 19570110, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00543: legge 1952-05-23 n. 626, art_1: rinvio ad articolo abrogato -/
theorem r_E00543 : esitoAl ⟨0, [⟨100, 20101213, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00544: decreto del presidente della repubblica 1955-03-18 n. 365, art_7: rinvio ad articolo abrogato -/
theorem r_E00544 : esitoAl ⟨0, [⟨4200, 19570110, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00545: legge 1997-10-08 n. 344, art_1__para_4: rinvio a comma abrogato -/
theorem r_E00545 : esitoAl ⟨0, [⟨1400, 0, [(700, 20070514)]⟩]⟩ ⟨0, 1400, 700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00546: decreto 1989-07-07 n. 405, art_9__para_3: rinvio ad articolo abrogato -/
theorem r_E00546 : esitoAl ⟨0, [⟨6500, 19970515, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00547: legge 1966-12-20 n. 1116, art_10: rinvio ad articolo abrogato -/
theorem r_E00547 : esitoAl ⟨0, [⟨35200, 20100315, []⟩]⟩ ⟨0, 35200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00549: legge 1986-10-10 n. 668, art_5__para_1: rinvio ad articolo abrogato -/
theorem r_E00549 : esitoAl ⟨0, [⟨900, 20010503, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00550: legge 1986-10-10 n. 668, art_16__para_1: rinvio ad articolo abrogato -/
theorem r_E00550 : esitoAl ⟨0, [⟨4600, 19971227, []⟩]⟩ ⟨0, 4600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00551: decreto legislativo 1989-12-16 n. 418, art_8__para_1.__point_e: rinvio ad articolo abrogato -/
theorem r_E00551 : esitoAl ⟨0, [⟨1500, 19990817, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00552: decreto legislativo 1989-12-16 n. 418, art_8__para_1.__point_f: rinvio ad articolo abrogato -/
theorem r_E00552 : esitoAl ⟨0, [⟨2300, 20010213, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00553: decreto 2000-12-21 n. 452, art_6__para_5: rinvio ad articolo abrogato -/
theorem r_E00553 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00554: decreto 2000-12-21 n. 452, art_7__para_4.__point_c: rinvio ad articolo abrogato -/
theorem r_E00554 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00555: decreto 2000-12-21 n. 452, art_10__para_1: rinvio ad articolo abrogato -/
theorem r_E00555 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00556: decreto 2000-12-21 n. 452, art_10__para_4: rinvio ad articolo abrogato -/
theorem r_E00556 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00557: decreto 2000-12-21 n. 452, art_12__para_2: rinvio ad articolo abrogato -/
theorem r_E00557 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00558: decreto 2000-12-21 n. 452, art_13__para_6: rinvio ad articolo abrogato -/
theorem r_E00558 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00559: decreto 2000-12-21 n. 452, art_18__para_5: rinvio ad articolo abrogato -/
theorem r_E00559 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00560: decreto 2000-12-21 n. 452, art_19__para_2: rinvio ad articolo abrogato -/
theorem r_E00560 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00561: decreto 2000-12-21 n. 452, art_24__para_4: rinvio ad articolo abrogato -/
theorem r_E00561 : esitoAl ⟨0, [⟨6600, 20010326, []⟩]⟩ ⟨0, 6600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00562: decreto legislativo 1948-05-07 n. 1167, art_6: rinvio ad articolo abrogato -/
theorem r_E00562 : esitoAl ⟨0, [⟨6800, 19570110, []⟩]⟩ ⟨0, 6800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00563: legge 1977-12-21 n. 932, art_3: rinvio ad articolo abrogato -/
theorem r_E00563 : esitoAl ⟨0, [⟨300, 19950512, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00564: decreto legislativo 2010-12-30 n. 235, art_57__para_7: rinvio a comma che non esiste -/
theorem r_E00564 : ([100, 102, 200, 300, 400, 402, 500, 600] : List Nat).contains 303 = false := by decide +kernel

/-- E00565: legge 1949-05-14 n. 268, art_1: rinvio ad articolo abrogato -/
theorem r_E00565 : esitoAl ⟨0, [⟨100, 20101213, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00566: decreto legislativo 1993-11-15 n. 507, art_61__para_1: rinvio ad articolo abrogato -/
theorem r_E00566 : esitoAl ⟨0, [⟨4500, 20000818, []⟩]⟩ ⟨0, 4500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00567: decreto 1996-08-08 n. 457, art_7__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00567 : esitoAl ⟨0, [⟨100, 20000818, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00568: decreto 1996-08-08 n. 457, art_13__para_1: rinvio ad articolo abrogato -/
theorem r_E00568 : esitoAl ⟨0, [⟨100, 20000818, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00569: decreto 1996-08-08 n. 457, art_16__para_1: rinvio ad articolo abrogato -/
theorem r_E00569 : esitoAl ⟨0, [⟨100, 20000818, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00570: decreto 1996-08-08 n. 457, art_18__para_2.__point_c: rinvio ad articolo abrogato -/
theorem r_E00570 : esitoAl ⟨0, [⟨100, 20000818, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00571: decreto del presidente della repubblica 1975-08-30 n. 635, art_4: rinvio ad articolo abrogato -/
theorem r_E00571 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00572: decreto del presidente della repubblica 2007-05-14 n. 107, art_2__para_1.__point_b: rinvio ad articolo abrogato -/
theorem r_E00572 : esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00573: legge 1961-07-22 n. 628, art_6: rinvio ad articolo abrogato -/
theorem r_E00573 : esitoAl ⟨0, [⟨1200, 19740416, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00574: decreto-legge 1977-12-23 n. 936, art_5: rinvio ad articolo abrogato -/
theorem r_E00574 : esitoAl ⟨0, [⟨700, 19980722, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00575: decreto legislativo 2014-03-14 n. 49, art_7__para_1: rinvio ad articolo abrogato -/
theorem r_E00575 : esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00576: decreto legislativo 2014-03-14 n. 49, art_27__para_1: rinvio ad articolo abrogato -/
theorem r_E00576 : esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00577: decreto-legge 2000-09-27 n. 266, art_1__para_1: rinvio a comma abrogato -/
theorem r_E00577 : esitoAl ⟨0, [⟨4100, 0, [(200, 20040227)]⟩]⟩ ⟨0, 4100, 200, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00578: decreto-legge 2000-09-27 n. 266, art_1__para_2: rinvio a comma abrogato -/
theorem r_E00578 : esitoAl ⟨0, [⟨4100, 0, [(100, 20040227)]⟩]⟩ ⟨0, 4100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00579: decreto del presidente del consiglio dei ministri 2017-09-04 n. 150, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00579 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00580: decreto del presidente del consiglio dei ministri 2017-09-04 n. 150, art_7__para_1: rinvio ad articolo abrogato -/
theorem r_E00580 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00581: decreto del presidente della repubblica 2001-02-20 n. 114, art_12__para_2: rinvio ad articolo abrogato -/
theorem r_E00581 : esitoAl ⟨0, [⟨4400, 20010330, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00583: decreto legislativo 1948-04-15 n. 381, art_24: rinvio ad articolo abrogato -/
theorem r_E00583 : esitoAl ⟨0, [⟨2700, 19570110, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00584: decreto-legge 1994-05-23 n. 308, art_3__para_1: rinvio ad articolo abrogato -/
theorem r_E00584 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00585: legge 1972-03-16 n. 106, art_13: rinvio ad articolo abrogato -/
theorem r_E00585 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00586: legge 1951-03-01 n. 85, art_1: rinvio ad articolo abrogato -/
theorem r_E00586 : esitoAl ⟨0, [⟨100, 20101213, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00587: decreto del presidente della repubblica 1953-03-11 n. 453, art_19: rinvio ad articolo abrogato -/
theorem r_E00587 : esitoAl ⟨0, [⟨3600, 19570110, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00588: decreto del presidente della repubblica 1954-06-24 n. 368, art_2: rinvio ad articolo abrogato -/
theorem r_E00588 : esitoAl ⟨0, [⟨4400, 19570110, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00590: legge 1993-04-05 n. 103, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00590 : esitoAl ⟨0, [⟨3500, 20001229, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00591: decreto legislativo 2003-12-29 n. 387, art_2__para_1.__point_o: rinvio a comma abrogato -/
theorem r_E00591 : esitoAl ⟨0, [⟨1100, 0, [(300, 20110303)]⟩]⟩ ⟨0, 1100, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00592: decreto legislativo 2003-12-29 n. 387, art_8__para_7: rinvio a comma abrogato -/
theorem r_E00592 : esitoAl ⟨0, [⟨1100, 0, [(500, 20110303)]⟩]⟩ ⟨0, 1100, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00593: decreto legislativo 2003-12-29 n. 387, art_20__para_3: rinvio a comma abrogato -/
theorem r_E00593 : esitoAl ⟨0, [⟨1100, 0, [(500, 20110303)]⟩]⟩ ⟨0, 1100, 500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00594: decreto legislativo 1998-03-31 n. 114, art_15__para_8: rinvio ad articolo abrogato -/
theorem r_E00594 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00595: decreto-legge 2023-09-19 n. 124, art_8__para_6.__point_a: rinvio a comma abrogato -/
theorem r_E00595 : esitoAl ⟨0, [⟨14000, 0, [(800, 20250718)]⟩]⟩ ⟨0, 14000, 800, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00596: decreto-legge 1974-07-06 n. 254, art_4: rinvio ad articolo abrogato -/
theorem r_E00596 : esitoAl ⟨0, [⟨7900, 19790129, []⟩]⟩ ⟨0, 7900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00597: decreto-legge 2014-04-24 n. 66, art_8__para_1: rinvio ad articolo abrogato -/
theorem r_E00597 : esitoAl ⟨0, [⟨1100, 20160525, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00598: legge 1980-04-30 n. 149, art_34: rinvio ad articolo abrogato -/
theorem r_E00598 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00599: legge 1973-02-27 n. 18, art_28: rinvio ad articolo abrogato -/
theorem r_E00599 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00600: legge 1973-02-27 n. 18, art_37: rinvio ad articolo abrogato -/
theorem r_E00600 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00601: legge 1973-02-27 n. 18, art_90: rinvio ad articolo abrogato -/
theorem r_E00601 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00602: legge 1973-02-27 n. 18, art_96: rinvio ad articolo abrogato -/
theorem r_E00602 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00603: legge 1973-02-27 n. 18, art_112: rinvio ad articolo abrogato -/
theorem r_E00603 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00604: legge 1973-02-27 n. 18, art_129: rinvio ad articolo abrogato -/
theorem r_E00604 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00605: legge 1973-02-27 n. 18, art_137: rinvio ad articolo abrogato -/
theorem r_E00605 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00610: decreto del presidente della repubblica 1949-10-04 n. 695, art_1: rinvio ad articolo abrogato -/
theorem r_E00610 : esitoAl ⟨0, [⟨1900, 19570110, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00611: legge 2002-12-12 n. 273, art_15__para_1.__point_g: rinvio ad articolo abrogato -/
theorem r_E00611 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00612: legge 2012-12-24 n. 229, art_11__para_4: rinvio ad articolo abrogato -/
theorem r_E00612 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00613: legge 1976-12-23 n. 874, art_41: rinvio ad articolo abrogato -/
theorem r_E00613 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00614: legge 1976-12-23 n. 874, art_42: rinvio ad articolo abrogato -/
theorem r_E00614 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00615: legge 1976-12-23 n. 874, art_59: rinvio ad articolo abrogato -/
theorem r_E00615 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00616: legge 1976-12-23 n. 874, art_67: rinvio ad articolo abrogato -/
theorem r_E00616 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00617: legge 1976-12-23 n. 874, art_117: rinvio ad articolo abrogato -/
theorem r_E00617 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00618: legge 1976-12-23 n. 874, art_133: rinvio ad articolo abrogato -/
theorem r_E00618 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00619: legge 1976-12-23 n. 874, art_141: rinvio ad articolo abrogato -/
theorem r_E00619 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00620: legge 1976-12-23 n. 874, art_180: rinvio ad articolo abrogato -/
theorem r_E00620 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00621: legge 1976-12-23 n. 874, art_189: rinvio ad articolo abrogato -/
theorem r_E00621 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00622: legge 1976-12-23 n. 874, art_193: rinvio ad articolo abrogato -/
theorem r_E00622 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00623: legge 1976-12-23 n. 874, art_198: rinvio ad articolo abrogato -/
theorem r_E00623 : esitoAl ⟨0, [⟨2200, 20090702, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00624: decreto 2008-10-29 n. 191, art_2__para_4: rinvio ad articolo abrogato -/
theorem r_E00624 : esitoAl ⟨0, [⟨800, 20180810, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00625: decreto 2008-10-29 n. 191, art_2__para_5: rinvio ad articolo abrogato -/
theorem r_E00625 : esitoAl ⟨0, [⟨900, 20180810, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00626: decreto-legge 1974-07-08 n. 264, art_15: rinvio ad articolo abrogato -/
theorem r_E00626 : esitoAl ⟨0, [⟨4700, 19971218, []⟩]⟩ ⟨0, 4700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00627: decreto 1999-05-06 n. 227, art_1__para_1.__point_e: rinvio ad articolo abrogato -/
theorem r_E00627 : esitoAl ⟨0, [⟨3700, 20000818, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00628: decreto 1999-05-06 n. 227, art_2__para_1.__point_e: rinvio ad articolo abrogato -/
theorem r_E00628 : esitoAl ⟨0, [⟨3700, 20000818, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00629: decreto 1999-05-06 n. 227, art_3__para_1.__point_e: rinvio ad articolo abrogato -/
theorem r_E00629 : esitoAl ⟨0, [⟨3700, 20000818, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00630: decreto-legge 1994-05-31 n. 330, art_1__para_7: rinvio ad articolo abrogato -/
theorem r_E00630 : esitoAl ⟨0, [⟨702, 20030416, []⟩]⟩ ⟨0, 702, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00631: decreto legislativo 1998-03-31 n. 112, art_25__para_2: rinvio ad articolo abrogato -/
theorem r_E00631 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00632: decreto 2007-08-22 n. 139, art_1: rinvio ad articolo abrogato -/
theorem r_E00632 : esitoAl ⟨0, [⟨1200, 20100315, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00635: decreto del presidente della repubblica 1997-12-23 n. 522, art_1__para_1.__point_d: rinvio ad articolo abrogato -/
theorem r_E00635 : esitoAl ⟨0, [⟨100, 20160826, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00636: decreto del presidente della repubblica 1997-12-23 n. 522, art_1__para_1.__point_h: rinvio a comma abrogato -/
theorem r_E00636 : esitoAl ⟨0, [⟨1500, 0, [(100, 20060404)]⟩]⟩ ⟨0, 1500, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00637: decreto del presidente della repubblica 1997-12-23 n. 522, art_3__para_4: rinvio ad articolo abrogato -/
theorem r_E00637 : esitoAl ⟨0, [⟨900, 20091201, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00638: legge 2021-11-26 n. 206, art_1__para_15.__point_f: rinvio ad articolo abrogato -/
theorem r_E00638 : esitoAl ⟨0, [⟨3500, 20221010, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00640: decreto-legge 2014-05-31 n. 83, art_2__para_1.__point_d: rinvio ad articolo abrogato -/
theorem r_E00640 : esitoAl ⟨0, [⟨15300, 20160418, []⟩]⟩ ⟨0, 15300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00641: decreto-legge 2014-05-31 n. 83, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00641 : esitoAl ⟨0, [⟨7000, 20181230, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00642: decreto-legge 2014-05-31 n. 83, art_7__para_1: rinvio a comma abrogato -/
theorem r_E00642 : esitoAl ⟨0, [⟨6000, 0, [(400, 20151228)]⟩]⟩ ⟨0, 6000, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00643: decreto del presidente della repubblica 2001-02-08 n. 139, art_9__para_1: rinvio ad articolo abrogato -/
theorem r_E00643 : esitoAl ⟨0, [⟨800, 20020613, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00644: decreto del presidente della repubblica 2001-02-08 n. 139, art_9__para_2: rinvio ad articolo abrogato -/
theorem r_E00644 : esitoAl ⟨0, [⟨800, 20020613, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00645: legge 1998-04-24 n. 128, art_57__para_1: rinvio a comma abrogato -/
theorem r_E00645 : esitoAl ⟨0, [⟨5700, 0, [(400, 19971119)]⟩]⟩ ⟨0, 5700, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00647: decreto-legge 1989-03-02 n. 69, art_21__para_4.__point_a: rinvio ad articolo abrogato -/
theorem r_E00647 : esitoAl ⟨0, [⟨4700, 19971218, []⟩]⟩ ⟨0, 4700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00648: decreto-legge 1989-03-02 n. 69, art_21__para_6: rinvio ad articolo abrogato -/
theorem r_E00648 : esitoAl ⟨0, [⟨4400, 19971218, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00649: decreto legislativo 2001-03-26 n. 151, art_85__para_1.__point_ee: rinvio ad articolo abrogato -/
theorem r_E00649 : esitoAl ⟨0, [⟨2300, 20170529, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00650: decreto del presidente della repubblica 1997-07-16 n. 399, art_20__para_1: rinvio ad articolo abrogato -/
theorem r_E00650 : esitoAl ⟨0, [⟨1800, 20090702, []⟩]⟩ ⟨0, 1800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00651: legge 1950-04-29 n. 229, art_3: rinvio ad articolo abrogato -/
theorem r_E00651 : esitoAl ⟨0, [⟨2100, 19570110, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00652: decreto del presidente della repubblica 1974-03-22 n. 278, art_9: rinvio ad articolo abrogato -/
theorem r_E00652 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00653: legge 1967-04-29 n. 230, art_74: rinvio ad articolo abrogato -/
theorem r_E00653 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00654: legge 1967-04-29 n. 230, art_77: rinvio ad articolo abrogato -/
theorem r_E00654 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00655: legge 1967-04-29 n. 230, art_94: rinvio ad articolo abrogato -/
theorem r_E00655 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00656: legge 1967-04-29 n. 230, art_99: rinvio ad articolo abrogato -/
theorem r_E00656 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00657: legge 1967-04-29 n. 230, art_110: rinvio ad articolo abrogato -/
theorem r_E00657 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00658: decreto del presidente della repubblica 1974-03-22 n. 279, art_15: rinvio ad articolo abrogato -/
theorem r_E00658 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00660: decreto del presidente della repubblica 1970-12-28 n. 1077, art_49: rinvio ad articolo abrogato -/
theorem r_E00660 : esitoAl ⟨0, [⟨11800, 20030423, []⟩]⟩ ⟨0, 11800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00661: decreto del presidente della repubblica 1970-12-28 n. 1077, art_49: rinvio ad articolo abrogato -/
theorem r_E00661 : esitoAl ⟨0, [⟨12000, 20030423, []⟩]⟩ ⟨0, 12000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00662: decreto del presidente della repubblica 1970-12-28 n. 1077, art_49: rinvio ad articolo abrogato -/
theorem r_E00662 : esitoAl ⟨0, [⟨11800, 20030423, []⟩]⟩ ⟨0, 11800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00663: decreto del presidente della repubblica 1970-12-28 n. 1077, art_50: rinvio ad articolo abrogato -/
theorem r_E00663 : esitoAl ⟨0, [⟨12500, 20030423, []⟩]⟩ ⟨0, 12500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00664: decreto del presidente della repubblica 2000-09-21 n. 313, art_15__para_1: rinvio ad articolo abrogato -/
theorem r_E00664 : esitoAl ⟨0, [⟨7600, 20200109, []⟩]⟩ ⟨0, 7600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00665: decreto 2005-11-23 n. 295, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00665 : esitoAl ⟨0, [⟨400, 20240926, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00666: decreto legislativo 1948-01-05 n. 16, art_2: rinvio ad articolo abrogato -/
theorem r_E00666 : esitoAl ⟨0, [⟨1900, 19570110, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00668: legge 2002-12-27 n. 290, art_18__para_4: rinvio a comma abrogato -/
theorem r_E00668 : esitoAl ⟨0, [⟨1400, 0, [(400, 20100315)]⟩]⟩ ⟨0, 1400, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00669: decreto-legge 2008-12-30 n. 208, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00669 : esitoAl ⟨0, [⟨900, 20170616, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00670: legge 2016-04-28 n. 57, art_9__para_2: rinvio ad articolo abrogato -/
theorem r_E00670 : esitoAl ⟨0, [⟨24500, 20170713, []⟩]⟩ ⟨0, 24500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00671: decreto 2007-07-12 n. 155, art_10__para_1: rinvio ad articolo abrogato -/
theorem r_E00671 : esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00672: decreto 2007-07-12 n. 155, art_11__para_1: rinvio ad articolo abrogato -/
theorem r_E00672 : esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00673: legge 1978-06-20 n. 287, art_2: rinvio ad articolo abrogato -/
theorem r_E00673 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00674: legge 1978-06-20 n. 287, art_4: rinvio ad articolo abrogato -/
theorem r_E00674 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00675: legge 1978-06-20 n. 287, art_6: rinvio ad articolo abrogato -/
theorem r_E00675 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00676: legge 1978-06-20 n. 287, art_7: rinvio ad articolo abrogato -/
theorem r_E00676 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00677: legge 1978-06-20 n. 287, art_10: rinvio ad articolo abrogato -/
theorem r_E00677 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00678: legge 1978-06-20 n. 287, art_11: rinvio ad articolo abrogato -/
theorem r_E00678 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00679: legge 1976-12-23 n. 897, art_11: rinvio ad articolo abrogato -/
theorem r_E00679 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00680: decreto del presidente della repubblica 1999-03-16 n. 254, art_33__para_2: rinvio ad articolo abrogato -/
theorem r_E00680 : esitoAl ⟨0, [⟨4400, 20010330, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00681: decreto 2008-11-21 n. 213, art_12__para_1: rinvio ad articolo abrogato -/
theorem r_E00681 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00687: decreto-legge 2007-10-01 n. 159, art_42__para_2: rinvio ad articolo abrogato -/
theorem r_E00687 : esitoAl ⟨0, [⟨400, 20180521, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00689: legge 1977-05-05 n. 188, art_6: rinvio ad articolo abrogato -/
theorem r_E00689 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00691: decreto 1996-01-25 n. 115, art_6__para_1: rinvio ad articolo abrogato -/
theorem r_E00691 : esitoAl ⟨0, [⟨600, 20060412, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00692: decreto-legge 1993-05-14 n. 140, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00692 : esitoAl ⟨0, [⟨900, 19980722, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00694: decreto 2000-09-01 n. 318, art_5__para_4-bis: rinvio ad articolo abrogato -/
theorem r_E00694 : esitoAl ⟨0, [⟨200, 20140810, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00695: legge 1967-05-03 n. 245, art_7: rinvio ad articolo abrogato -/
theorem r_E00695 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00696: legge 1984-08-13 n. 476, art_3: rinvio ad articolo abrogato -/
theorem r_E00696 : esitoAl ⟨0, [⟨6800, 19990430, []⟩]⟩ ⟨0, 6800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00697: decreto ministeriale 1996-12-21 n. 700, art_1__para_3.__point_b: rinvio ad articolo abrogato -/
theorem r_E00697 : esitoAl ⟨0, [⟨3800, 20010326, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00698: decreto ministeriale 1996-12-21 n. 700, art_2__para_3: rinvio ad articolo abrogato -/
theorem r_E00698 : esitoAl ⟨0, [⟨4100, 20010326, []⟩]⟩ ⟨0, 4100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00699: decreto ministeriale 1996-12-21 n. 700, art_2__para_5: rinvio ad articolo abrogato -/
theorem r_E00699 : esitoAl ⟨0, [⟨4200, 20010326, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00700: decreto ministeriale 1996-12-21 n. 700, art_5__para_1: rinvio ad articolo abrogato -/
theorem r_E00700 : esitoAl ⟨0, [⟨3300, 20010326, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00701: decreto ministeriale 1996-12-21 n. 700, art_6__para_1: rinvio ad articolo abrogato -/
theorem r_E00701 : esitoAl ⟨0, [⟨3700, 20010326, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00702: decreto ministeriale 1996-12-21 n. 700, art_6__para_1: rinvio ad articolo abrogato -/
theorem r_E00702 : esitoAl ⟨0, [⟨3600, 20010326, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00703: decreto ministeriale 1996-12-21 n. 700, art_6__para_4: rinvio ad articolo abrogato -/
theorem r_E00703 : esitoAl ⟨0, [⟨3900, 20010326, []⟩]⟩ ⟨0, 3900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00704: decreto ministeriale 1996-12-21 n. 700, art_6__para_4: rinvio ad articolo abrogato -/
theorem r_E00704 : esitoAl ⟨0, [⟨3800, 20010326, []⟩]⟩ ⟨0, 3800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00705: decreto legislativo 1999-07-20 n. 258, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00705 : esitoAl ⟨0, [⟨29000, 20010306, []⟩]⟩ ⟨0, 29000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00706: decreto 1996-12-09 n. 701, art_1__para_2.__point_a: rinvio ad articolo abrogato -/
theorem r_E00706 : esitoAl ⟨0, [⟨800, 20010820, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00707: legge 1993-12-24 n. 537, art_5__para_1.__point_a: rinvio ad articolo abrogato -/
theorem r_E00707 : esitoAl ⟨0, [⟨6500, 19970515, []⟩]⟩ ⟨0, 6500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00708: decreto 1999-06-23 n. 252, art_1__para_4: rinvio a comma abrogato -/
theorem r_E00708 : esitoAl ⟨0, [⟨2500, 0, [(700, 20120807)]⟩]⟩ ⟨0, 2500, 700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00709: decreto 1991-06-24 n. 322, art_8__para_5: rinvio ad articolo abrogato -/
theorem r_E00709 : esitoAl ⟨0, [⟨6900, 19990430, []⟩]⟩ ⟨0, 6900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00710: decreto 1991-06-24 n. 322, art_8__para_13: rinvio ad articolo abrogato -/
theorem r_E00710 : esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00711: decreto 1991-06-24 n. 322, art_24__para_1: rinvio ad articolo abrogato -/
theorem r_E00711 : esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00712: decreto-legge 1996-10-01 n. 512, art_1__para_3: rinvio a comma abrogato -/
theorem r_E00712 : esitoAl ⟨0, [⟨300, 0, [(6500, 20100315)]⟩]⟩ ⟨0, 300, 6500, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00713: decreto 2016-03-30 n. 78, art_4__para_1: rinvio ad articolo abrogato -/
theorem r_E00713 : esitoAl ⟨0, [⟨18803, 20200903, []⟩]⟩ ⟨0, 18803, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00714: decreto 2016-03-30 n. 78, art_4__para_3: rinvio ad articolo abrogato -/
theorem r_E00714 : esitoAl ⟨0, [⟨18803, 20200903, []⟩]⟩ ⟨0, 18803, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00715: legge 1962-10-10 n. 1494, art_9: rinvio ad articolo abrogato -/
theorem r_E00715 : esitoAl ⟨0, [⟨35200, 20100315, []⟩]⟩ ⟨0, 35200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00717: decreto del presidente della repubblica 2010-03-15 n. 90, art_684__para_2: rinvio ad articolo abrogato -/
theorem r_E00717 : esitoAl ⟨0, [⟨11200, 20180810, []⟩]⟩ ⟨0, 11200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00718: decreto del presidente della repubblica 2010-03-15 n. 90, art_695__para_3: rinvio ad articolo abrogato -/
theorem r_E00718 : esitoAl ⟨0, [⟨1900, 20180810, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00719: decreto-legge 1987-12-30 n. 536, art_6__para_14: rinvio ad articolo abrogato -/
theorem r_E00719 : esitoAl ⟨0, [⟨500, 20101213, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00720: decreto del presidente della repubblica 1955-08-17 n. 840, art_3: rinvio ad articolo abrogato -/
theorem r_E00720 : esitoAl ⟨0, [⟨3700, 19570110, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00721: legge 1966-05-26 n. 389, art_9: rinvio ad articolo abrogato -/
theorem r_E00721 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00722: legge 1966-05-26 n. 389, art_12: rinvio ad articolo abrogato -/
theorem r_E00722 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00723: legge 1966-05-26 n. 389, art_13: rinvio ad articolo abrogato -/
theorem r_E00723 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00724: legge 1975-12-22 n. 702, art_37: rinvio ad articolo abrogato -/
theorem r_E00724 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00725: legge 1975-12-22 n. 702, art_38: rinvio ad articolo abrogato -/
theorem r_E00725 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00726: legge 1975-12-22 n. 702, art_54: rinvio ad articolo abrogato -/
theorem r_E00726 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00727: legge 1975-12-22 n. 702, art_106: rinvio ad articolo abrogato -/
theorem r_E00727 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00728: legge 1975-12-22 n. 702, art_123: rinvio ad articolo abrogato -/
theorem r_E00728 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00729: legge 1975-12-22 n. 702, art_130: rinvio ad articolo abrogato -/
theorem r_E00729 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00730: legge 1975-12-22 n. 702, art_167: rinvio ad articolo abrogato -/
theorem r_E00730 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00731: legge 1975-12-22 n. 702, art_176: rinvio ad articolo abrogato -/
theorem r_E00731 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00732: legge 1975-12-22 n. 702, art_180: rinvio ad articolo abrogato -/
theorem r_E00732 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00736: legge 1991-10-29 n. 358, art_10__para_6: rinvio ad articolo abrogato -/
theorem r_E00736 : esitoAl ⟨0, [⟨3400, 20010326, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00737: legge 1991-10-29 n. 358, art_11__para_2: rinvio ad articolo abrogato -/
theorem r_E00737 : esitoAl ⟨0, [⟨1200, 20080806, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00738: decreto legislativo 1998-03-31 n. 143, art_22__para_3: rinvio ad articolo abrogato -/
theorem r_E00738 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00739: decreto del presidente della repubblica 2016-04-07 n. 87, art_3__para_5: rinvio ad articolo abrogato -/
theorem r_E00739 : esitoAl ⟨0, [⟨5002, 20160826, []⟩]⟩ ⟨0, 5002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00740: decreto del presidente della repubblica 2016-04-07 n. 87, art_16__para_6: rinvio ad articolo abrogato -/
theorem r_E00740 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00741: legge 2000-11-21 n. 342, art_69__para_8: rinvio ad articolo abrogato -/
theorem r_E00741 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00742: legge 1998-05-08 n. 146, art_3__para_2: rinvio a comma abrogato -/
theorem r_E00742 : esitoAl ⟨0, [⟨1100, 0, [(100, 20061227)]⟩]⟩ ⟨0, 1100, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00743: decreto del presidente della repubblica 1986-07-19 n. 745, art_1: rinvio ad articolo abrogato -/
theorem r_E00743 : esitoAl ⟨0, [⟨2800, 19950621, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00744: decreto-legge 2004-03-22 n. 72, art_1__para_7: rinvio ad articolo abrogato -/
theorem r_E00744 : esitoAl ⟨0, [⟨1700, 20240325, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00745: decreto-legge 2004-03-22 n. 72, art_3__para_1: rinvio a comma abrogato -/
theorem r_E00745 : esitoAl ⟨0, [⟨6000, 0, [(400, 20151228)]⟩]⟩ ⟨0, 6000, 400, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00746: decreto-legge 2010-05-31 n. 78, art_50__para_2.__point_c: rinvio ad articolo abrogato -/
theorem r_E00746 : esitoAl ⟨0, [⟨2200, 20180810, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00747: legge 1986-07-08 n. 349, art_2__para_1.__point_d: rinvio ad articolo abrogato -/
theorem r_E00747 : esitoAl ⟨0, [⟨8200, 20080326, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00748: legge 1986-07-08 n. 349, art_9__para_2: rinvio ad articolo abrogato -/
theorem r_E00748 : esitoAl ⟨0, [⟨8200, 20080326, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00750: legge 1955-02-27 n. 53, art_8: rinvio ad articolo abrogato -/
theorem r_E00750 : esitoAl ⟨0, [⟨5300, 19570110, []⟩]⟩ ⟨0, 5300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00751: decreto 2007-09-25 n. 185, art_1__para_1: rinvio ad articolo abrogato -/
theorem r_E00751 : esitoAl ⟨0, [⟨1400, 20140314, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00752: decreto 2007-09-25 n. 185, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00752 : esitoAl ⟨0, [⟨300, 20140314, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00753: decreto 2007-09-25 n. 185, art_1__para_3.__point_a: rinvio ad articolo abrogato -/
theorem r_E00753 : esitoAl ⟨0, [⟨1400, 20140314, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00754: decreto 2007-09-25 n. 185, art_3__para_5.__point_a: rinvio ad articolo abrogato -/
theorem r_E00754 : esitoAl ⟨0, [⟨300, 20140314, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00755: decreto 2007-09-25 n. 185, art_5__para_1: rinvio ad articolo abrogato -/
theorem r_E00755 : esitoAl ⟨0, [⟨1900, 20140314, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00756: decreto 2007-09-25 n. 185, art_10__para_2.__point_h: rinvio ad articolo abrogato -/
theorem r_E00756 : esitoAl ⟨0, [⟨900, 20140314, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00757: decreto 2007-09-25 n. 185, art_10__para_3: rinvio ad articolo abrogato -/
theorem r_E00757 : esitoAl ⟨0, [⟨900, 20140314, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00758: decreto 2007-09-25 n. 185, art_15__para_4: rinvio ad articolo abrogato -/
theorem r_E00758 : esitoAl ⟨0, [⟨1900, 20140314, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00759: decreto 2007-09-25 n. 185, art_15__para_4: rinvio ad articolo abrogato -/
theorem r_E00759 : esitoAl ⟨0, [⟨1900, 20140314, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00760: decreto 2007-09-25 n. 185, art_16__para_2: rinvio a comma abrogato -/
theorem r_E00760 : esitoAl ⟨0, [⟨1000, 0, [(200, 20140314)]⟩]⟩ ⟨0, 1000, 200, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00761: decreto 2007-09-25 n. 185, art_16__para_4.__point_b: rinvio a comma abrogato -/
theorem r_E00761 : esitoAl ⟨0, [⟨600, 0, [(100, 20140314)]⟩]⟩ ⟨0, 600, 100, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- E00762: decreto 2007-09-25 n. 185, art_16__para_4.__point_c: rinvio ad articolo abrogato -/
theorem r_E00762 : esitoAl ⟨0, [⟨1400, 20140314, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00763: decreto-legge 2022-02-17 n. 9, art_2__para_4: rinvio ad articolo abrogato -/
theorem r_E00763 : esitoAl ⟨0, [⟨1000, 20220805, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00764: decreto del presidente della repubblica 1973-06-30 n. 478, art_1: rinvio ad articolo abrogato -/
theorem r_E00764 : esitoAl ⟨0, [⟨700, 19980331, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00765: decreto del presidente della repubblica 1997-11-10 n. 445, art_1__para_2: rinvio ad articolo abrogato -/
theorem r_E00765 : esitoAl ⟨0, [⟨700, 19980722, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00766: legge 1983-12-29 n. 744, art_5: rinvio ad articolo abrogato -/
theorem r_E00766 : esitoAl ⟨0, [⟨6102, 20180316, []⟩]⟩ ⟨0, 6102, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- E00767: decreto legislativo 2006-04-03 n. 152, art_298-bis: due articoli con la stessa designazione -/
theorem r_E00767 : Dvns.Numerazione.duplicatiS Dvns.Numerazione.tua = ["art 298-bis"] := by decide +kernel

/-- E00907: legge 1997-12-27 n. 449, art_21__para_16.__point_d: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00907 : (esitoAl ⟨0, [⟨2500, 20270101, []⟩]⟩ ⟨0, 2500, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2500, 20270101, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00908: legge 1997-12-27 n. 449, art_24__para_24: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00908 : (esitoAl ⟨0, [⟨2500, 20270101, []⟩]⟩ ⟨0, 2500, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨2500, 20270101, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00909: decreto 1998-06-02 n. 231, art_4__para_2: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00909 : (esitoAl ⟨0, [⟨4400, 20270101, []⟩]⟩ ⟨0, 4400, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨4400, 20270101, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00910: legge 2003-12-24 n. 350, art_2__para_10.__point_g: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00910 : (esitoAl ⟨0, [⟨1900, 20270101, []⟩]⟩ ⟨0, 1900, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1900, 20270101, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00911: decreto legislativo 1997-06-19 n. 218, art_14__para_2: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00911 : (esitoAl ⟨0, [⟨3700, 20270101, []⟩]⟩ ⟨0, 3700, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨3700, 20270101, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00913: decreto legislativo 1997-07-09 n. 241, art_36__para_3.__point_c: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00913 : (esitoAl ⟨0, [⟨1900, 20270101, []⟩]⟩ ⟨0, 1900, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1900, 20270101, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00914: decreto legislativo 2015-08-05 n. 128, art_1__para_1: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00914 : (esitoAl ⟨0, [⟨1900, 20270101, []⟩]⟩ ⟨0, 1900, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨1900, 20270101, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00915: decreto legislativo 1997-10-08 n. 358, art_4__para_2: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00915 : (esitoAl ⟨0, [⟨100, 20270101, []⟩]⟩ ⟨0, 100, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨100, 20270101, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .ok) := by decide +kernel

/-- E00918: legge 2000-11-21 n. 342, art_6__para_4: dal 1/1/2027 rinvio a norma abrogata senza articolo corrispondente nella rubrica del nuovo testo unico -/
theorem r_E00918 : (esitoAl ⟨0, [⟨100, 20270101, []⟩]⟩ ⟨0, 100, 0, 20270101⟩ = .articoloGiaAbrogato) ∧ (esitoAl ⟨0, [⟨100, 20270101, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .ok) := by decide +kernel

end Dvns.Reperti
