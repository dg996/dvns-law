import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.Reperti
open Dvns Dvns.Testo

/-- S00001: atto 024U0844 (1924-05-22), art_9, rinvio a 023U2994 art 8700; classe taglia_leggi -/
theorem r_S00001 : rottoInVita ⟨0, [⟨8700, 20080806, []⟩]⟩ ⟨0, 8700, 0, 19240522⟩ 20101212 = true := by decide +kernel

/-- S00005: atto 057U0799 (1957-08-12), art_9, rinvio a 056U0019 art 2100; classe salvato_da_clausola -/
theorem r_S00005 : rottoInVita ⟨0, [⟨2100, 20100315, []⟩]⟩ ⟨0, 2100, 0, 19570812⟩ 20101212 = true := by decide +kernel

/-- S00006: atto 023U3070 (1923-12-30), art_1, rinvio a 077U4021 art 5400; classe taglia_leggi -/
theorem r_S00006 : rottoInVita ⟨0, [⟨5400, 20080806, []⟩]⟩ ⟨0, 5400, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00008: atto 099G0036 (1998-12-28), art_2__para_7, rinvio a 093G0086 art 800; classe rotto_mai_corretto -/
theorem r_S00008 : rottoInVita ⟨0, [⟨800, 20091201, []⟩]⟩ ⟨0, 800, 0, 19981228⟩ 20100314 = true := by decide +kernel

/-- S00010: atto 090G0352 (1990-07-31), art_11__para_3, rinvio a 069U1279 art 600; classe rotto_mai_corretto -/
theorem r_S00010 : rottoInVita ⟨0, [⟨600, 19920807, []⟩]⟩ ⟨0, 600, 0, 19900731⟩ 20010819 = true := by decide +kernel

/-- S00011: atto 021U0717 (1921-04-03), art_1__para_717, rinvio a 000U0195 art 300; classe taglia_leggi -/
theorem r_S00011 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19210403⟩ 20101212 = true := by decide +kernel

/-- S00012: atto 006G0211 (2006-04-06), art_84__para_1, rinvio a 092G0157 art 200; classe rotto_mai_corretto -/
theorem r_S00012 : rottoInVita ⟨0, [⟨200, 20140304, []⟩]⟩ ⟨0, 200, 0, 20060406⟩ 20231206 = true := by decide +kernel

/-- S00013: atto 021U0718 (1921-04-21), art_1__para_718, rinvio a 000U0195 art 300; classe taglia_leggi -/
theorem r_S00013 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19210421⟩ 20101212 = true := by decide +kernel

/-- S00014: atto 023U1166 (1923-05-13), art_4, rinvio a 022U1726 art 400; classe taglia_leggi -/
theorem r_S00014 : rottoInVita ⟨0, [⟨400, 20080806, []⟩]⟩ ⟨0, 400, 0, 19230513⟩ 20101212 = true := by decide +kernel

/-- S00015: atto 006G0221 (2006-04-27), art_9__para_1.__point_i, rinvio a 093G0317 art 1100; classe rotto_mai_corretto -/
theorem r_S00015 : rottoInVita ⟨0, [⟨1100, 20170616, []⟩]⟩ ⟨0, 1100, 0, 20060427⟩ 20230330 = true := by decide +kernel

/-- S00016: atto 007U0389 (1907-07-04), art_5, rinvio a 077U4021 art 6900; classe taglia_leggi -/
theorem r_S00016 : rottoInVita ⟨0, [⟨6900, 20080806, []⟩]⟩ ⟨0, 6900, 0, 19070704⟩ 20101212 = true := by decide +kernel

/-- S00018: atto 006G0233 (2006-04-12), art_1__para_2, rinvio a 055U0547 art 3600; classe salvato_da_clausola -/
theorem r_S00018 : rottoInVita ⟨0, [⟨3600, 20080409, []⟩]⟩ ⟨0, 3600, 0, 20060412⟩ 20110731 = true := by decide +kernel

/-- S00020: atto 023U0317 (1923-01-14), art_1, rinvio a 022U1290 art 900; classe salvato_da_clausola -/
theorem r_S00020 : rottoInVita ⟨0, [⟨900, 20100315, []⟩]⟩ ⟨0, 900, 0, 19230114⟩ 20101212 = true := by decide +kernel

/-- S00022: atto 023U3084 (1923-12-30), art_3, rinvio a 023U2395 art 400; classe salvato_da_clausola -/
theorem r_S00022 : rottoInVita ⟨0, [⟨400, 20100315, []⟩]⟩ ⟨0, 400, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00023: atto 023U3084 (1923-12-30), art_6, rinvio a 023U2395 art 700; classe salvato_da_clausola -/
theorem r_S00023 : rottoInVita ⟨0, [⟨700, 20100315, []⟩]⟩ ⟨0, 700, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00024: atto 023U3084 (1923-12-30), art_7, rinvio a 023U2395 art 1600; classe salvato_da_clausola -/
theorem r_S00024 : rottoInVita ⟨0, [⟨1600, 20100315, []⟩]⟩ ⟨0, 1600, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00025: atto 023U3084 (1923-12-30), art_18, rinvio a 023U2395 art 2900; classe salvato_da_clausola -/
theorem r_S00025 : rottoInVita ⟨0, [⟨2900, 20100315, []⟩]⟩ ⟨0, 2900, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00026: atto 023U3084 (1923-12-30), art_21, rinvio a 023U2395 art 900; classe salvato_da_clausola -/
theorem r_S00026 : rottoInVita ⟨0, [⟨900, 20100315, []⟩]⟩ ⟨0, 900, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00027: atto 023U3084 (1923-12-30), art_22, rinvio a 022U1290 art 300; classe salvato_da_clausola -/
theorem r_S00027 : rottoInVita ⟨0, [⟨300, 20100315, []⟩]⟩ ⟨0, 300, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00028: atto 023U3084 (1923-12-30), art_35, rinvio a 023U2395 art 400; classe salvato_da_clausola -/
theorem r_S00028 : rottoInVita ⟨0, [⟨400, 20100315, []⟩]⟩ ⟨0, 400, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00029: atto 023U3084 (1923-12-30), art_43, rinvio a 023U2395 art 3500; classe salvato_da_clausola -/
theorem r_S00029 : rottoInVita ⟨0, [⟨3500, 20100315, []⟩]⟩ ⟨0, 3500, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00030: atto 023U3084 (1923-12-30), art_44, rinvio a 023U2395 art 3700; classe salvato_da_clausola -/
theorem r_S00030 : rottoInVita ⟨0, [⟨3700, 20100315, []⟩]⟩ ⟨0, 3700, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00031: atto 023U3084 (1923-12-30), art_45, rinvio a 023U2395 art 3800; classe salvato_da_clausola -/
theorem r_S00031 : rottoInVita ⟨0, [⟨3800, 20100315, []⟩]⟩ ⟨0, 3800, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00032: atto 023U3084 (1923-12-30), art_49, rinvio a 023U2395 art 4900; classe salvato_da_clausola -/
theorem r_S00032 : rottoInVita ⟨0, [⟨4900, 20100315, []⟩]⟩ ⟨0, 4900, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00033: atto 023U3084 (1923-12-30), art_49, rinvio a 023U2395 art 4900; classe salvato_da_clausola -/
theorem r_S00033 : rottoInVita ⟨0, [⟨4900, 20100315, []⟩]⟩ ⟨0, 4900, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00034: atto 023U3084 (1923-12-30), art_51, rinvio a 023U2395 art 4900; classe salvato_da_clausola -/
theorem r_S00034 : rottoInVita ⟨0, [⟨4900, 20100315, []⟩]⟩ ⟨0, 4900, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00035: atto 023U3084 (1923-12-30), art_53, rinvio a 023U2395 art 5000; classe salvato_da_clausola -/
theorem r_S00035 : rottoInVita ⟨0, [⟨5000, 20100315, []⟩]⟩ ⟨0, 5000, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00036: atto 023U3084 (1923-12-30), art_55, rinvio a 023U2395 art 5200; classe salvato_da_clausola -/
theorem r_S00036 : rottoInVita ⟨0, [⟨5200, 20100315, []⟩]⟩ ⟨0, 5200, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00037: atto 023U3084 (1923-12-30), art_66, rinvio a 023U2395 art 18600; classe salvato_da_clausola -/
theorem r_S00037 : rottoInVita ⟨0, [⟨18600, 20100315, []⟩]⟩ ⟨0, 18600, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00038: atto 023U3084 (1923-12-30), art_67, rinvio a 023U2395 art 4800; classe salvato_da_clausola -/
theorem r_S00038 : rottoInVita ⟨0, [⟨4800, 20100315, []⟩]⟩ ⟨0, 4800, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00039: atto 023U3084 (1923-12-30), art_72, rinvio a 023U2395 art 9100; classe salvato_da_clausola -/
theorem r_S00039 : rottoInVita ⟨0, [⟨9100, 20100315, []⟩]⟩ ⟨0, 9100, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00040: atto 023U3084 (1923-12-30), art_73, rinvio a 023U2395 art 10300; classe salvato_da_clausola -/
theorem r_S00040 : rottoInVita ⟨0, [⟨10300, 20100315, []⟩]⟩ ⟨0, 10300, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00041: atto 023U3084 (1923-12-30), art_75, rinvio a 023U2395 art 10500; classe salvato_da_clausola -/
theorem r_S00041 : rottoInVita ⟨0, [⟨10500, 20100315, []⟩]⟩ ⟨0, 10500, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00042: atto 023U3084 (1923-12-30), art_80, rinvio a 023U2395 art 4400; classe salvato_da_clausola -/
theorem r_S00042 : rottoInVita ⟨0, [⟨4400, 20100315, []⟩]⟩ ⟨0, 4400, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00043: atto 023U3084 (1923-12-30), art_83, rinvio a 022U1290 art 300; classe salvato_da_clausola -/
theorem r_S00043 : rottoInVita ⟨0, [⟨300, 20100315, []⟩]⟩ ⟨0, 300, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00044: atto 023U3084 (1923-12-30), art_85, rinvio a 023U2395 art 11800; classe salvato_da_clausola -/
theorem r_S00044 : rottoInVita ⟨0, [⟨11800, 20100315, []⟩]⟩ ⟨0, 11800, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00045: atto 023U3084 (1923-12-30), art_89, rinvio a 023U2395 art 12300; classe salvato_da_clausola -/
theorem r_S00045 : rottoInVita ⟨0, [⟨12300, 20100315, []⟩]⟩ ⟨0, 12300, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00046: atto 023U3084 (1923-12-30), art_95, rinvio a 022U1290 art 3600; classe salvato_da_clausola -/
theorem r_S00046 : rottoInVita ⟨0, [⟨3600, 20100315, []⟩]⟩ ⟨0, 3600, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00047: atto 023U3084 (1923-12-30), art_101, rinvio a 023U2395 art 19800; classe salvato_da_clausola -/
theorem r_S00047 : rottoInVita ⟨0, [⟨19800, 20100315, []⟩]⟩ ⟨0, 19800, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00048: atto 023U3084 (1923-12-30), art_106, rinvio a 023U2395 art 16200; classe salvato_da_clausola -/
theorem r_S00048 : rottoInVita ⟨0, [⟨16200, 20100315, []⟩]⟩ ⟨0, 16200, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00049: atto 023U3084 (1923-12-30), art_108, rinvio a 023U2395 art 4600; classe salvato_da_clausola -/
theorem r_S00049 : rottoInVita ⟨0, [⟨4600, 20100315, []⟩]⟩ ⟨0, 4600, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00050: atto 023U3084 (1923-12-30), art_114, rinvio a 023U2395 art 19000; classe salvato_da_clausola -/
theorem r_S00050 : rottoInVita ⟨0, [⟨19000, 20100315, []⟩]⟩ ⟨0, 19000, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00051: atto 023U3084 (1923-12-30), art_123, rinvio a 022U1290 art 5800; classe salvato_da_clausola -/
theorem r_S00051 : rottoInVita ⟨0, [⟨5800, 20100315, []⟩]⟩ ⟨0, 5800, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00053: atto 090G0414 (1990-11-08), art_21__para_2, rinvio a 090G0147 art 600; classe rotto_mai_corretto -/
theorem r_S00053 : rottoInVita ⟨0, [⟨600, 20010326, []⟩]⟩ ⟨0, 600, 0, 19901108⟩ 20240925 = true := by decide +kernel

/-- S00054: atto 040U0103 (1940-01-19), art_1, rinvio a 023U2395 art 600; classe salvato_da_clausola -/
theorem r_S00054 : rottoInVita ⟨0, [⟨600, 20100315, []⟩]⟩ ⟨0, 600, 0, 19400119⟩ 20101212 = true := by decide +kernel

/-- S00055: atto 058U0015 (1958-02-05), art_4, rinvio a 056U0004 art 1100; classe taglia_leggi -/
theorem r_S00055 : rottoInVita ⟨0, [⟨1100, 20080806, []⟩]⟩ ⟨0, 1100, 0, 19580205⟩ 20101212 = true := by decide +kernel

/-- S00056: atto 099U0208 (1899-06-11), art_1, rinvio a 077U4021 art 6900; classe taglia_leggi -/
theorem r_S00056 : rottoInVita ⟨0, [⟨6900, 20080806, []⟩]⟩ ⟨0, 6900, 0, 18990611⟩ 20101212 = true := by decide +kernel

/-- S00059: atto 006G0293 (2006-09-18), art_2__para_1.__point_q, rinvio a 098G0385 art 200; classe rotto_mai_corretto -/
theorem r_S00059 : rottoInVita ⟨0, [⟨200, 20131106, []⟩]⟩ ⟨0, 200, 0, 20060918⟩ 20220804 = true := by decide +kernel

/-- S00060: atto 023U2835 (1923-12-30), art_13, rinvio a 023U2477 art 1200; classe taglia_leggi -/
theorem r_S00060 : rottoInVita ⟨0, [⟨1200, 20101213, []⟩]⟩ ⟨0, 1200, 0, 19231230⟩ 20250406 = true := by decide +kernel

/-- S00061: atto 023U2835 (1923-12-30), art_14, rinvio a 023U1732 art 100; classe taglia_leggi -/
theorem r_S00061 : rottoInVita ⟨0, [⟨100, 20101213, []⟩]⟩ ⟨0, 100, 0, 19231230⟩ 20250406 = true := by decide +kernel

/-- S00063: atto 099G0406 (1999-08-17), art_14__para_3, rinvio a 098G0500 art 200; classe taglia_leggi -/
theorem r_S00063 : rottoInVita ⟨0, [⟨200, 20100907, []⟩]⟩ ⟨0, 200, 0, 19990817⟩ 20150625 = true := by decide +kernel

/-- S00064: atto 099G0406 (1999-08-17), art_26__para_3.__point_e, rinvio a 056U0303 art 4800; classe salvato_da_clausola -/
theorem r_S00064 : rottoInVita ⟨0, [⟨4800, 20080409, []⟩]⟩ ⟨0, 4800, 0, 19990817⟩ 20150625 = true := by decide +kernel

/-- S00065: atto 094G0140 (1994-02-11), art_2__para_2, rinvio a 093G0066 art 200; classe rotto_mai_corretto -/
theorem r_S00065 : rottoInVita ⟨0, [⟨200, 20210202, []⟩]⟩ ⟨0, 200, 0, 19940211⟩ 20220804 = true := by decide +kernel

/-- S00066: atto 022U1122 (1922-07-13), art_5, rinvio a 000U0195 art 1500; classe taglia_leggi -/
theorem r_S00066 : rottoInVita ⟨0, [⟨1500, 20080806, []⟩]⟩ ⟨0, 1500, 0, 19220713⟩ 20250406 = true := by decide +kernel

/-- S00068: atto 023U3105 (1923-12-31), art_6, rinvio a 023U2102 art 6100; classe taglia_leggi -/
theorem r_S00068 : rottoInVita ⟨0, [⟨6100, 20090218, []⟩]⟩ ⟨0, 6100, 0, 19231231⟩ 20101212 = true := by decide +kernel

/-- S00069: atto 048U0504 (1948-03-22), art_3, rinvio a 023U2395 art 1600; classe salvato_da_clausola -/
theorem r_S00069 : rottoInVita ⟨0, [⟨1600, 20100315, []⟩]⟩ ⟨0, 1600, 0, 19480322⟩ 20101212 = true := by decide +kernel

/-- S00070: atto 099G0487 (1999-09-13), art_1__para_1.__point_a, rinvio a 092G0551 art 4500; classe salvato_da_clausola -/
theorem r_S00070 : rottoInVita ⟨0, [⟨4500, 20000818, []⟩]⟩ ⟨0, 4500, 0, 19990913⟩ 20131107 = true := by decide +kernel

/-- S00071: atto 099G0487 (1999-09-13), art_1__para_1.__point_b, rinvio a 095G0106 art 8900; classe salvato_da_clausola -/
theorem r_S00071 : rottoInVita ⟨0, [⟨8900, 20000818, []⟩]⟩ ⟨0, 8900, 0, 19990913⟩ 20131107 = true := by decide +kernel

/-- S00072: atto 099G0487 (1999-09-13), art_1__para_1.__point_c, rinvio a 095G0106 art 8900; classe salvato_da_clausola -/
theorem r_S00072 : rottoInVita ⟨0, [⟨8900, 20000818, []⟩]⟩ ⟨0, 8900, 0, 19990913⟩ 20131107 = true := by decide +kernel

/-- S00073: atto 099G0487 (1999-09-13), art_1__para_1.__point_d, rinvio a 095G0106 art 9200; classe salvato_da_clausola -/
theorem r_S00073 : rottoInVita ⟨0, [⟨9200, 20000818, []⟩]⟩ ⟨0, 9200, 0, 19990913⟩ 20131107 = true := by decide +kernel

/-- S00074: atto 099G0487 (1999-09-13), art_1__para_1.__point_e, rinvio a 095G0106 art 9800; classe salvato_da_clausola -/
theorem r_S00074 : rottoInVita ⟨0, [⟨9800, 20000818, []⟩]⟩ ⟨0, 9800, 0, 19990913⟩ 20131107 = true := by decide +kernel

/-- S00075: atto 099G0487 (1999-09-13), art_1__para_1.__point_f, rinvio a 095G0106 art 8700; classe salvato_da_clausola -/
theorem r_S00075 : rottoInVita ⟨0, [⟨8700, 20000818, []⟩]⟩ ⟨0, 8700, 0, 19990913⟩ 20131107 = true := by decide +kernel

/-- S00076: atto 099G0487 (1999-09-13), art_1__para_1.__point_g, rinvio a 095G0106 art 9100; classe salvato_da_clausola -/
theorem r_S00076 : rottoInVita ⟨0, [⟨9100, 20000818, []⟩]⟩ ⟨0, 9100, 0, 19990913⟩ 20131107 = true := by decide +kernel

/-- S00077: atto 094G0610 (1994-09-19), art_4__para_9, rinvio a 088G0228 art 100; classe rotto_mai_corretto -/
theorem r_S00077 : rottoInVita ⟨0, [⟨100, 19990817, []⟩]⟩ ⟨0, 100, 0, 19940919⟩ 20080408 = true := by decide +kernel

/-- S00078: atto 094G0610 (1994-09-19), art_8__para_5.__point_a, rinvio a 088G0228 art 100; classe rotto_mai_corretto -/
theorem r_S00078 : rottoInVita ⟨0, [⟨100, 19990817, []⟩]⟩ ⟨0, 100, 0, 19940919⟩ 20080408 = true := by decide +kernel

/-- S00079: atto 094G0610 (1994-09-19), art_20__para_3, rinvio a 093G0067 art 1000; classe abrogante_fuori_corpus -/
theorem r_S00079 : rottoInVita ⟨0, [⟨1000, 20010330, []⟩]⟩ ⟨0, 1000, 0, 19940919⟩ 20080408 = true := by decide +kernel

/-- S00080: atto 029U0360 (1929-01-28), art_22, rinvio a 077U4021 art 6300; classe taglia_leggi -/
theorem r_S00080 : rottoInVita ⟨0, [⟨6300, 20080806, []⟩]⟩ ⟨0, 6300, 0, 19290128⟩ 20101212 = true := by decide +kernel

/-- S00081: atto 021U0520 (1921-04-21), art_1, rinvio a 008U0406 art 300; classe taglia_leggi -/
theorem r_S00081 : rottoInVita ⟨0, [⟨300, 20090218, []⟩]⟩ ⟨0, 300, 0, 19210421⟩ 20101212 = true := by decide +kernel

/-- S00082: atto 025U0574 (1925-03-08), art_2, rinvio a 023U2523 art 4500; classe taglia_leggi -/
theorem r_S00082 : rottoInVita ⟨0, [⟨4500, 20101213, []⟩]⟩ ⟨0, 4500, 0, 19250308⟩ 20250406 = true := by decide +kernel

/-- S00085: atto 067U0200 (1967-01-05), art_49, rinvio a 057U0678 art 1100; classe rotto_mai_corretto -/
theorem r_S00085 : rottoInVita ⟨0, [⟨1100, 19680104, []⟩]⟩ ⟨0, 1100, 0, 19670105⟩ 20110202 = true := by decide +kernel

/-- S00086: atto 097G0297 (1997-07-16), art_2__para_1, rinvio a 093G0067 art 5000; classe abrogante_fuori_corpus -/
theorem r_S00086 : rottoInVita ⟨0, [⟨5000, 20010330, []⟩]⟩ ⟨0, 5000, 0, 19970716⟩ 20100314 = true := by decide +kernel

/-- S00088: atto 048U0546 (1948-05-07), art_13, rinvio a 038U1954 art 200; classe rotto_mai_corretto -/
theorem r_S00088 : rottoInVita ⟨0, [⟨200, 19661110, []⟩]⟩ ⟨0, 200, 0, 19480507⟩ 20080805 = true := by decide +kernel

/-- S00089: atto 059U0689 (1959-05-26), art_1, rinvio a 055U0547 art 3600; classe salvato_da_clausola -/
theorem r_S00089 : rottoInVita ⟨0, [⟨3600, 20080409, []⟩]⟩ ⟨0, 3600, 0, 19590526⟩ 20110731 = true := by decide +kernel

/-- S00090: atto 024U0182 (1924-02-17), art_1, rinvio a 022U1290 art 6300; classe salvato_da_clausola -/
theorem r_S00090 : rottoInVita ⟨0, [⟨6300, 20100315, []⟩]⟩ ⟨0, 6300, 0, 19240217⟩ 20101212 = true := by decide +kernel

/-- S00091: atto 067U0215 (1967-01-23), art_3, rinvio a 067U0018 art 9500; classe taglia_leggi -/
theorem r_S00091 : rottoInVita ⟨0, [⟨9500, 20051128, []⟩]⟩ ⟨0, 9500, 0, 19670123⟩ 20170412 = true := by decide +kernel

/-- S00092: atto 067U0215 (1967-01-23), art_15, rinvio a 067U0200 art 5400; classe rotto_mai_corretto -/
theorem r_S00092 : rottoInVita ⟨0, [⟨5400, 20110203, []⟩]⟩ ⟨0, 5400, 0, 19670123⟩ 20170412 = true := by decide +kernel

/-- S00093: atto 071U0305 (1871-07-03), art_1__para_305, rinvio a 067U1318 art 1000; classe rotto_mai_corretto -/
theorem r_S00093 : rottoInVita ⟨0, [⟨1000, 19991029, []⟩]⟩ ⟨0, 1000, 0, 18710703⟩ 20101212 = true := by decide +kernel

/-- S00094: atto 093G0025 (1992-12-30), art_9__para_6, rinvio a 091G0125 art 100; classe rotto_mai_corretto -/
theorem r_S00094 : rottoInVita ⟨0, [⟨100, 20030408, []⟩]⟩ ⟨0, 100, 0, 19921230⟩ 20060423 = true := by decide +kernel

/-- S00095: atto 0200009R (1902-01-16), art_5, rinvio a 077U4021 art 5500; classe taglia_leggi -/
theorem r_S00095 : rottoInVita ⟨0, [⟨5500, 20080806, []⟩]⟩ ⟨0, 5500, 0, 19020116⟩ 20250406 = true := by decide +kernel

/-- S00096: atto 14G00006 (2013-12-05), art_7__para_2, rinvio a 003G0117 art 1100; classe taglia_leggi -/
theorem r_S00096 : rottoInVita ⟨0, [⟨1100, 20171215, []⟩]⟩ ⟨0, 1100, 0, 20131205⟩ 20190618 = true := by decide +kernel

/-- S00097: atto 14G00006 (2013-12-05), art_12__para_1.__point_f, rinvio a 001G0312 art 900; classe rotto_mai_corretto -/
theorem r_S00097 : rottoInVita ⟨0, [⟨900, 20160622, []⟩]⟩ ⟨0, 900, 0, 20131205⟩ 20190618 = true := by decide +kernel

/-- S00098: atto 14G00006 (2013-12-05), art_12__para_2, rinvio a 001G0312 art 1400; classe rotto_mai_corretto -/
theorem r_S00098 : rottoInVita ⟨0, [⟨1400, 20160622, []⟩]⟩ ⟨0, 1400, 0, 20131205⟩ 20190618 = true := by decide +kernel

/-- S00099: atto 027U2226 (1927-10-13), art_1, rinvio a 023U2102 art 5400; classe taglia_leggi -/
theorem r_S00099 : rottoInVita ⟨0, [⟨5400, 20090218, []⟩]⟩ ⟨0, 5400, 0, 19271013⟩ 20101212 = true := by decide +kernel

/-- S00101: atto 064U0767 (1964-09-18), art_2, rinvio a 055U1534 art 1600; classe rotto_mai_corretto -/
theorem r_S00101 : rottoInVita ⟨0, [⟨1600, 20040702, []⟩]⟩ ⟨0, 1600, 0, 19640918⟩ 20101212 = true := by decide +kernel

/-- S00102: atto 000U0367 (1900-11-11), art_2, rinvio a 077U4021 art 6900; classe taglia_leggi -/
theorem r_S00102 : rottoInVita ⟨0, [⟨6900, 20080806, []⟩]⟩ ⟨0, 6900, 0, 19001111⟩ 20101212 = true := by decide +kernel

/-- S00103: atto 14G00084 (2014-02-11), art_15__para_1.__point_a, rinvio a 006G0184 art 16300; classe rotto_mai_corretto -/
theorem r_S00103 : rottoInVita ⟨0, [⟨16300, 20160418, []⟩]⟩ ⟨0, 16300, 0, 20140211⟩ 20201222 = true := by decide +kernel

/-- S00104: atto 032U0688 (1932-05-09), art_4, rinvio a 023U2395 art 4400; classe salvato_da_clausola -/
theorem r_S00104 : rottoInVita ⟨0, [⟨4400, 20100315, []⟩]⟩ ⟨0, 4400, 0, 19320509⟩ 20101212 = true := by decide +kernel

/-- S00105: atto 022U0225 (1922-02-01), art_5, rinvio a 000U0195 art 1500; classe taglia_leggi -/
theorem r_S00105 : rottoInVita ⟨0, [⟨1500, 20080806, []⟩]⟩ ⟨0, 1500, 0, 19220201⟩ 20250406 = true := by decide +kernel

/-- S00106: atto 065U0342 (1965-03-18), art_21, rinvio a 063U0036 art 1300; classe rotto_mai_corretto -/
theorem r_S00106 : rottoInVita ⟨0, [⟨1300, 19910109, []⟩]⟩ ⟨0, 1300, 0, 19650318⟩ 20080805 = true := by decide +kernel

/-- S00107: atto 14G00125 (2014-02-14), art_15__para_1, rinvio a 097G0508 art 100; classe rotto_mai_corretto -/
theorem r_S00107 : rottoInVita ⟨0, [⟨100, 20150914, []⟩]⟩ ⟨0, 100, 0, 20140214⟩ 20170314 = true := by decide +kernel

/-- S00111: atto 021U1554 (1921-10-09), art_1__para_1554, rinvio a 000U0195 art 300; classe taglia_leggi -/
theorem r_S00111 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19211009⟩ 20101212 = true := by decide +kernel

/-- S00113: atto 043U0114 (1943-02-26), art_1, rinvio a 077U4021 art 4300; classe taglia_leggi -/
theorem r_S00113 : rottoInVita ⟨0, [⟨4300, 20080806, []⟩]⟩ ⟨0, 4300, 0, 19430226⟩ 20090217 = true := by decide +kernel

/-- S00114: atto 14G00183 (2014-08-29), art_39__para_2.__point_n, rinvio a 006G0184 art 9600; classe rotto_mai_corretto -/
theorem r_S00114 : rottoInVita ⟨0, [⟨9600, 20160418, []⟩]⟩ ⟨0, 9600, 0, 20140829⟩ 20190618 = true := by decide +kernel

/-- S00115: atto 097G0470 (1997-11-21), art_1__para_2, rinvio a 096G0428 art 5200; classe abrogante_fuori_corpus -/
theorem r_S00115 : rottoInVita ⟨0, [⟨5200, 19980224, []⟩]⟩ ⟨0, 5200, 0, 19971121⟩ 20080227 = true := by decide +kernel

/-- S00116: atto 15G00008 (2014-12-03), art_26__para_3, rinvio a 093G0138 art 1700; classe rotto_mai_corretto -/
theorem r_S00116 : rottoInVita ⟨0, [⟨1700, 20210202, []⟩]⟩ ⟨0, 1700, 0, 20141203⟩ 20220804 = true := by decide +kernel

/-- S00117: atto 8002433R (1880-01-18), art_3, rinvio a 069U5256 art 800; classe taglia_leggi -/
theorem r_S00117 : rottoInVita ⟨0, [⟨800, 20101213, []⟩]⟩ ⟨0, 800, 0, 18800118⟩ 20250406 = true := by decide +kernel

/-- S00119: atto 023U2909 (1923-12-31), art_1, rinvio a 023U2102 art 500; classe taglia_leggi -/
theorem r_S00119 : rottoInVita ⟨0, [⟨500, 20090218, []⟩]⟩ ⟨0, 500, 0, 19231231⟩ 20101212 = true := by decide +kernel

/-- S00120: atto 023U2909 (1923-12-31), art_7, rinvio a 023U2102 art 5900; classe taglia_leggi -/
theorem r_S00120 : rottoInVita ⟨0, [⟨5900, 20090218, []⟩]⟩ ⟨0, 5900, 0, 19231231⟩ 20101212 = true := by decide +kernel

/-- S00121: atto 067U1346 (1967-10-02), art_1, rinvio a 057U0003 art 4600; classe rotto_mai_corretto -/
theorem r_S00121 : rottoInVita ⟨0, [⟨4600, 19701228, []⟩]⟩ ⟨0, 4600, 0, 19671002⟩ 20080805 = true := by decide +kernel

/-- S00123: atto 003G0206 (2003-06-24), art_5__para_2, rinvio a 097G0043 art 2200; classe rotto_mai_corretto -/
theorem r_S00123 : rottoInVita ⟨0, [⟨2200, 20060403, []⟩]⟩ ⟨0, 2200, 0, 20030624⟩ 20211107 = true := by decide +kernel

/-- S00124: atto 097G0509 (1997-12-01), art_2__para_5, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00124 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 19971201⟩ 20150913 = true := by decide +kernel

/-- S00125: atto 097G0509 (1997-12-01), art_3__para_1, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00125 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 19971201⟩ 20150913 = true := by decide +kernel

/-- S00126: atto 097G0509 (1997-12-01), art_7__para_1, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00126 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 19971201⟩ 20150913 = true := by decide +kernel

/-- S00127: atto 003G0220 (2003-07-03), art_1__para_1.__point_f, rinvio a 097G0043 art 600; classe rotto_mai_corretto -/
theorem r_S00127 : rottoInVita ⟨0, [⟨600, 20060403, []⟩]⟩ ⟨0, 600, 0, 20030703⟩ 20081119 = true := by decide +kernel

/-- S00128: atto 003G0220 (2003-07-03), art_8__para_3, rinvio a 097G0043 art 2200; classe rotto_mai_corretto -/
theorem r_S00128 : rottoInVita ⟨0, [⟨2200, 20060403, []⟩]⟩ ⟨0, 2200, 0, 20030703⟩ 20081119 = true := by decide +kernel

/-- S00129: atto 003G0285 (2003-06-17), art_8__para_1.__point_c, rinvio a 002G0220 art 1900; classe rotto_mai_corretto -/
theorem r_S00129 : rottoInVita ⟨0, [⟨1900, 20060412, []⟩]⟩ ⟨0, 1900, 0, 20030617⟩ 20090802 = true := by decide +kernel

/-- S00133: atto 005G0160 (2005-05-11), art_2__para_1.__point_a, rinvio a 097G0043 art 600; classe rotto_mai_corretto -/
theorem r_S00133 : rottoInVita ⟨0, [⟨600, 20060403, []⟩]⟩ ⟨0, 600, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00134: atto 005G0160 (2005-05-11), art_2__para_1.__point_q, rinvio a 097G0043 art 600; classe rotto_mai_corretto -/
theorem r_S00134 : rottoInVita ⟨0, [⟨600, 20060403, []⟩]⟩ ⟨0, 600, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00135: atto 005G0160 (2005-05-11), art_4__para_2.__point_b, rinvio a 097G0043 art 500; classe rotto_mai_corretto -/
theorem r_S00135 : rottoInVita ⟨0, [⟨500, 20060403, []⟩]⟩ ⟨0, 500, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00136: atto 005G0160 (2005-05-11), art_4__para_5, rinvio a 097G0043 art 2700; classe rotto_mai_corretto -/
theorem r_S00136 : rottoInVita ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00137: atto 005G0160 (2005-05-11), art_4__para_7, rinvio a 097G0043 art 2700; classe rotto_mai_corretto -/
theorem r_S00137 : rottoInVita ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00138: atto 005G0160 (2005-05-11), art_4__para_10, rinvio a 097G0043 art 2800; classe rotto_mai_corretto -/
theorem r_S00138 : rottoInVita ⟨0, [⟨2800, 20060403, []⟩]⟩ ⟨0, 2800, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00139: atto 005G0160 (2005-05-11), art_5__para_1.__point_a, rinvio a 097G0043 art 2800; classe rotto_mai_corretto -/
theorem r_S00139 : rottoInVita ⟨0, [⟨2800, 20060403, []⟩]⟩ ⟨0, 2800, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00140: atto 005G0160 (2005-05-11), art_5__para_2.__point_a, rinvio a 097G0043 art 2700; classe rotto_mai_corretto -/
theorem r_S00140 : rottoInVita ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00141: atto 005G0160 (2005-05-11), art_5__para_8.__point_a, rinvio a 097G0043 art 200; classe rotto_mai_corretto -/
theorem r_S00141 : rottoInVita ⟨0, [⟨200, 20060403, []⟩]⟩ ⟨0, 200, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00142: atto 005G0160 (2005-05-11), art_5__para_9, rinvio a 097G0043 art 2700; classe rotto_mai_corretto -/
theorem r_S00142 : rottoInVita ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00143: atto 005G0160 (2005-05-11), art_5__para_10, rinvio a 097G0043 art 2800; classe rotto_mai_corretto -/
theorem r_S00143 : rottoInVita ⟨0, [⟨2800, 20060403, []⟩]⟩ ⟨0, 2800, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00144: atto 005G0160 (2005-05-11), art_7__para_5.__point_a, rinvio a 097G0043 art 1500; classe rotto_mai_corretto -/
theorem r_S00144 : rottoInVita ⟨0, [⟨1500, 20060403, []⟩]⟩ ⟨0, 1500, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00145: atto 005G0160 (2005-05-11), art_20__para_1, rinvio a 097G0043 art 1700; classe rotto_mai_corretto -/
theorem r_S00145 : rottoInVita ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00146: atto 005G0160 (2005-05-11), art_20__para_1, rinvio a 097G0043 art 5102; classe rotto_mai_corretto -/
theorem r_S00146 : rottoInVita ⟨0, [⟨5102, 20060403, []⟩]⟩ ⟨0, 5102, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00147: atto 005G0160 (2005-05-11), art_21__para_2, rinvio a 097G0043 art 2800; classe rotto_mai_corretto -/
theorem r_S00147 : rottoInVita ⟨0, [⟨2800, 20060403, []⟩]⟩ ⟨0, 2800, 0, 20050511⟩ 20140303 = true := by decide +kernel

/-- S00148: atto 18G00045 (2018-02-23), art_5__para_12, rinvio a 099G0567 art 5900; classe rotto_mai_corretto -/
theorem r_S00148 : rottoInVita ⟨0, [⟨5900, 0, [(200, 20220309)]⟩]⟩ ⟨0, 5900, 200, 20180223⟩ 20231005 = true := by decide +kernel

/-- S00149: atto 023U0686 (1923-03-25), art_2, rinvio a 077U4021 art 2500; classe taglia_leggi -/
theorem r_S00149 : rottoInVita ⟨0, [⟨2500, 20080806, []⟩]⟩ ⟨0, 2500, 0, 19230325⟩ 20101212 = true := by decide +kernel

/-- S00150: atto 005G0209 (2005-08-19), art_11__para_7, rinvio a 099G0259 art 500; classe rotto_mai_corretto -/
theorem r_S00150 : rottoInVita ⟨0, [⟨500, 20050906, []⟩]⟩ ⟨0, 500, 0, 20050819⟩ 20071022 = true := by decide +kernel

/-- S00151: atto 005G0209 (2005-08-19), art_11__para_7, rinvio a 098G0477 art 800; classe rotto_mai_corretto -/
theorem r_S00151 : rottoInVita ⟨0, [⟨800, 20050906, []⟩]⟩ ⟨0, 800, 0, 20050819⟩ 20071022 = true := by decide +kernel

/-- S00152: atto 023U2658 (1923-11-09), art_1, rinvio a 000U0195 art 300; classe taglia_leggi -/
theorem r_S00152 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19231109⟩ 20101212 = true := by decide +kernel

/-- S00153: atto 048U0811 (1948-05-07), art_2, rinvio a 023U2960 art 1900; classe rotto_mai_corretto -/
theorem r_S00153 : rottoInVita ⟨0, [⟨1900, 19570110, []⟩]⟩ ⟨0, 1900, 0, 19480507⟩ 20080805 = true := by decide +kernel

/-- S00154: atto 048U0814 (1948-05-05), art_7, rinvio a 045U0734 art 100; classe taglia_leggi -/
theorem r_S00154 : rottoInVita ⟨0, [⟨100, 20090218, []⟩]⟩ ⟨0, 100, 0, 19480505⟩ 20100314 = true := by decide +kernel

/-- S00155: atto 093G0135 (1993-03-03), art_2__para_2.__point_a, rinvio a 092G0160 art 300; classe rotto_mai_corretto -/
theorem r_S00155 : rottoInVita ⟨0, [⟨300, 20060406, []⟩]⟩ ⟨0, 300, 0, 19930303⟩ 20231122 = true := by decide +kernel

/-- S00156: atto 093G0135 (1993-03-03), art_4__para_6, rinvio a 092G0160 art 3200; classe rotto_mai_corretto -/
theorem r_S00156 : rottoInVita ⟨0, [⟨3200, 20060406, []⟩]⟩ ⟨0, 3200, 0, 19930303⟩ 20231122 = true := by decide +kernel

/-- S00157: atto 093G0135 (1993-03-03), art_7__para_2, rinvio a 092G0160 art 300; classe rotto_mai_corretto -/
theorem r_S00157 : rottoInVita ⟨0, [⟨300, 20060406, []⟩]⟩ ⟨0, 300, 0, 19930303⟩ 20231122 = true := by decide +kernel

/-- S00158: atto 093G0135 (1993-03-03), art_12__para_2, rinvio a 093G0066 art 500; classe rotto_mai_corretto -/
theorem r_S00158 : rottoInVita ⟨0, [⟨500, 20210202, []⟩]⟩ ⟨0, 500, 0, 19930303⟩ 20231122 = true := by decide +kernel

/-- S00159: atto 096U0465 (1896-10-24), art_2, rinvio a 077U4021 art 6900; classe taglia_leggi -/
theorem r_S00159 : rottoInVita ⟨0, [⟨6900, 20080806, []⟩]⟩ ⟨0, 6900, 0, 18961024⟩ 20101212 = true := by decide +kernel

/-- S00161: atto 023U2953 (1923-12-30), art_1, rinvio a 077U4021 art 4200; classe taglia_leggi -/
theorem r_S00161 : rottoInVita ⟨0, [⟨4200, 20080806, []⟩]⟩ ⟨0, 4200, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00162: atto 023U2953 (1923-12-30), art_5, rinvio a 077U4021 art 4600; classe taglia_leggi -/
theorem r_S00162 : rottoInVita ⟨0, [⟨4600, 20080806, []⟩]⟩ ⟨0, 4600, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00163: atto 019U1503 (1919-09-02), art_4, rinvio a 077U4021 art 6900; classe taglia_leggi -/
theorem r_S00163 : rottoInVita ⟨0, [⟨6900, 20080806, []⟩]⟩ ⟨0, 6900, 0, 19190902⟩ 20090217 = true := by decide +kernel

/-- S00164: atto 023U2954 (1923-12-30), art_8, rinvio a 077U4021 art 6500; classe taglia_leggi -/
theorem r_S00164 : rottoInVita ⟨0, [⟨6500, 20080806, []⟩]⟩ ⟨0, 6500, 0, 19231230⟩ 20101212 = true := by decide +kernel

/-- S00165: atto 048U0830 (1948-04-16), art_8, rinvio a 042U1091 art 300; classe taglia_leggi -/
theorem r_S00165 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19480416⟩ 20101212 = true := by decide +kernel

/-- S00166: atto 095G0371 (1995-07-05), art_7__para_1.__point_c, rinvio a 093G0067 art 1000; classe abrogante_fuori_corpus -/
theorem r_S00166 : rottoInVita ⟨0, [⟨1000, 20010330, []⟩]⟩ ⟨0, 1000, 0, 19950705⟩ 20211028 = true := by decide +kernel

/-- S00167: atto 095G0371 (1995-07-05), art_10__para_2, rinvio a 093G0086 art 900; classe rotto_mai_corretto -/
theorem r_S00167 : rottoInVita ⟨0, [⟨900, 20091201, []⟩]⟩ ⟨0, 900, 0, 19950705⟩ 20211028 = true := by decide +kernel

/-- S00168: atto 009U0144 (1909-02-04), art_1, rinvio a 007U0342 art 300; classe taglia_leggi -/
theorem r_S00168 : rottoInVita ⟨0, [⟨300, 20090218, []⟩]⟩ ⟨0, 300, 0, 19090204⟩ 20101212 = true := by decide +kernel

/-- S00169: atto 027U0124 (1927-02-13), art_16, rinvio a 077U4021 art 3700; classe taglia_leggi -/
theorem r_S00169 : rottoInVita ⟨0, [⟨3700, 20080806, []⟩]⟩ ⟨0, 3700, 0, 19270213⟩ 20101212 = true := by decide +kernel

/-- S00170: atto 20G00025 (2019-12-05), art_2__para_3.__point_b, rinvio a 005G0221 art 4900; classe rotto_mai_corretto -/
theorem r_S00170 : rottoInVita ⟨0, [⟨4900, 20210202, []⟩]⟩ ⟨0, 4900, 0, 20191205⟩ 20231015 = true := by decide +kernel

/-- S00171: atto 082U0945 (1882-08-03), art_2, rinvio a 073U0845 art 200; classe taglia_leggi -/
theorem r_S00171 : rottoInVita ⟨0, [⟨200, 20080806, []⟩]⟩ ⟨0, 200, 0, 18820803⟩ 20101212 = true := by decide +kernel

/-- S00172: atto 082U0673 (1882-03-23), art_3, rinvio a 055U0547 art 17100; classe salvato_da_clausola -/
theorem r_S00172 : rottoInVita ⟨0, [⟨17100, 20080409, []⟩]⟩ ⟨0, 17100, 0, 18820323⟩ 20101212 = true := by decide +kernel

/-- S00173: atto 093G0182 (1993-04-21), art_3__para_2, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00173 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 19930421⟩ 20051204 = true := by decide +kernel

/-- S00180: atto 000G0103 (2000-02-25), art_10__para_1, rinvio a 093G0067 art 200; classe abrogante_fuori_corpus -/
theorem r_S00180 : rottoInVita ⟨0, [⟨200, 20010330, []⟩]⟩ ⟨0, 200, 0, 20000225⟩ 20150614 = true := by decide +kernel

/-- S00181: atto 092G0134 (1992-01-27), art_11__para_2.__point_d, rinvio a 075U0136 art 1300; classe abrogante_fuori_corpus -/
theorem r_S00181 : rottoInVita ⟨0, [⟨1300, 19980224, []⟩]⟩ ⟨0, 1300, 0, 19920127⟩ 20100126 = true := by decide +kernel

/-- S00182: atto 092G0134 (1992-01-27), art_13__para_1, rinvio a 075U0136 art 200; classe abrogante_fuori_corpus -/
theorem r_S00182 : rottoInVita ⟨0, [⟨200, 19980224, []⟩]⟩ ⟨0, 200, 0, 19920127⟩ 20100126 = true := by decide +kernel

/-- S00183: atto 092G0134 (1992-01-27), art_17__para_2.__point_a, rinvio a 075U0136 art 1300; classe abrogante_fuori_corpus -/
theorem r_S00183 : rottoInVita ⟨0, [⟨1300, 19980224, []⟩]⟩ ⟨0, 1300, 0, 19920127⟩ 20100126 = true := by decide +kernel

/-- S00184: atto 098G0026 (1997-12-10), art_5__para_2.__point_a, rinvio a 092G0159 art 1400; classe rotto_mai_corretto -/
theorem r_S00184 : rottoInVita ⟨0, [⟨1400, 19990804, []⟩]⟩ ⟨0, 1400, 0, 19971210⟩ 20071105 = true := by decide +kernel

/-- S00185: atto 094G0311 (1994-04-18), art_1__para_4, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00185 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 19940418⟩ 20060411 = true := by decide +kernel

/-- S00186: atto 094G0311 (1994-04-18), art_2__para_2, rinvio a 094G0057 art 500; classe taglia_leggi -/
theorem r_S00186 : rottoInVita ⟨0, [⟨500, 19980603, []⟩]⟩ ⟨0, 500, 0, 19940418⟩ 20060411 = true := by decide +kernel

/-- S00187: atto 009U0435 (1909-05-16), art_1, rinvio a 007U0342 art 300; classe taglia_leggi -/
theorem r_S00187 : rottoInVita ⟨0, [⟨300, 20090218, []⟩]⟩ ⟨0, 300, 0, 19090516⟩ 20101212 = true := by decide +kernel

/-- S00189: atto 040U1244 (1940-06-06), art_2, rinvio a 018U0205 art 300; classe salvato_da_clausola -/
theorem r_S00189 : rottoInVita ⟨0, [⟨300, 20100315, []⟩]⟩ ⟨0, 300, 0, 19400606⟩ 20101212 = true := by decide +kernel

/-- S00190: atto 054U1255 (1954-11-30), art_4, rinvio a 023U2960 art 10100; classe rotto_mai_corretto -/
theorem r_S00190 : rottoInVita ⟨0, [⟨10100, 19570110, []⟩]⟩ ⟨0, 10100, 0, 19541130⟩ 20080805 = true := by decide +kernel

/-- S00191: atto 000G0161 (2000-02-07), art_2__para_1, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00191 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000207⟩ 20031214 = true := by decide +kernel

/-- S00192: atto 007U0645 (1907-07-25), art_1, rinvio a 007U0342 art 500; classe taglia_leggi -/
theorem r_S00192 : rottoInVita ⟨0, [⟨500, 20090218, []⟩]⟩ ⟨0, 500, 0, 19070725⟩ 20101212 = true := by decide +kernel

/-- S00195: atto 098G0155 (1998-03-06), art_10__para_4, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00195 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 19980306⟩ 20100126 = true := by decide +kernel

/-- S00196: atto 039U0767 (1939-05-05), art_3, rinvio a 023U2960 art 2100; classe rotto_mai_corretto -/
theorem r_S00196 : rottoInVita ⟨0, [⟨2100, 19570110, []⟩]⟩ ⟨0, 2100, 0, 19390505⟩ 20101212 = true := by decide +kernel

/-- S00197: atto 098G0173 (1998-03-31), art_12__para_1, rinvio a 097G0099 art 2000; classe taglia_leggi -/
theorem r_S00197 : rottoInVita ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 19980331⟩ 20251126 = true := by decide +kernel

/-- S00198: atto 048U1127 (1948-05-07), art_16, rinvio a 033U0786 art 2700; classe taglia_leggi -/
theorem r_S00198 : rottoInVita ⟨0, [⟨2700, 20090218, []⟩]⟩ ⟨0, 2700, 0, 19480507⟩ 20101212 = true := by decide +kernel

/-- S00200: atto 081U0310 (1881-07-07), art_6, rinvio a 057U0003 art 35200; classe salvato_da_clausola -/
theorem r_S00200 : rottoInVita ⟨0, [⟨35200, 20100315, []⟩]⟩ ⟨0, 35200, 0, 18810707⟩ 20101212 = true := by decide +kernel

/-- S00201: atto 000G0302 (2000-11-06), art_2__para_1, rinvio a 093G0067 art 2100; classe abrogante_fuori_corpus -/
theorem r_S00201 : rottoInVita ⟨0, [⟨2100, 20010330, []⟩]⟩ ⟨0, 2100, 0, 20001106⟩ 20030810 = true := by decide +kernel

/-- S00203: atto 095G0462 (1995-07-14), art_9__para_2, rinvio a 092G0397 art 400; classe rotto_mai_corretto -/
theorem r_S00203 : rottoInVita ⟨0, [⟨400, 20060412, []⟩]⟩ ⟨0, 400, 0, 19950714⟩ 20100314 = true := by decide +kernel

/-- S00204: atto 098G0363 (1998-08-03), art_2__para_1, rinvio a 092G0260 art 200; classe rotto_mai_corretto -/
theorem r_S00204 : rottoInVita ⟨0, [⟨200, 20070131, []⟩]⟩ ⟨0, 200, 0, 19980803⟩ 20071105 = true := by decide +kernel

/-- S00205: atto 000G0331 (2000-09-07), art_20__para_2, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00205 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000907⟩ 20040121 = true := by decide +kernel

/-- S00206: atto 6701893R (1867-04-28), art_1, rinvio a 065U2727 art 1700; classe taglia_leggi -/
theorem r_S00206 : rottoInVita ⟨0, [⟨1700, 20101213, []⟩]⟩ ⟨0, 1700, 0, 18670428⟩ 20250406 = true := by decide +kernel

/-- S00207: atto 021U0046 (1921-01-16), art_1, rinvio a 019U1802 art 2200; classe salvato_da_clausola -/
theorem r_S00207 : rottoInVita ⟨0, [⟨2200, 20100315, []⟩]⟩ ⟨0, 2200, 0, 19210116⟩ 20101212 = true := by decide +kernel

/-- S00208: atto 023U2748 (1923-12-20), art_17, rinvio a 023U2395 art 1700; classe salvato_da_clausola -/
theorem r_S00208 : rottoInVita ⟨0, [⟨1700, 20100315, []⟩]⟩ ⟨0, 1700, 0, 19231220⟩ 20101212 = true := by decide +kernel

/-- S00209: atto 023U2748 (1923-12-20), art_18, rinvio a 023U2395 art 7900; classe salvato_da_clausola -/
theorem r_S00209 : rottoInVita ⟨0, [⟨7900, 20100315, []⟩]⟩ ⟨0, 7900, 0, 19231220⟩ 20101212 = true := by decide +kernel

/-- S00210: atto 096G0630 (1996-10-17), art_11__para_1, rinvio a 092G0159 art 1200; classe rotto_mai_corretto -/
theorem r_S00210 : rottoInVita ⟨0, [⟨1200, 19990804, []⟩]⟩ ⟨0, 1200, 0, 19961017⟩ 20071105 = true := by decide +kernel

/-- S00211: atto 000G0378 (2000-09-08), art_3__para_2, rinvio a 093G0067 art 2800; classe abrogante_fuori_corpus -/
theorem r_S00211 : rottoInVita ⟨0, [⟨2800, 20010330, []⟩]⟩ ⟨0, 2800, 0, 20000908⟩ 20040923 = true := by decide +kernel

/-- S00212: atto 000G0378 (2000-09-08), art_5__para_1, rinvio a 093G0067 art 2800; classe abrogante_fuori_corpus -/
theorem r_S00212 : rottoInVita ⟨0, [⟨2800, 20010330, []⟩]⟩ ⟨0, 2800, 0, 20000908⟩ 20040923 = true := by decide +kernel

/-- S00213: atto 000G0378 (2000-09-08), art_6__para_1, rinvio a 093G0067 art 2800; classe abrogante_fuori_corpus -/
theorem r_S00213 : rottoInVita ⟨0, [⟨2800, 20010330, []⟩]⟩ ⟨0, 2800, 0, 20000908⟩ 20040923 = true := by decide +kernel

/-- S00214: atto 000G0378 (2000-09-08), art_6__para_2, rinvio a 093G0067 art 2800; classe abrogante_fuori_corpus -/
theorem r_S00214 : rottoInVita ⟨0, [⟨2800, 20010330, []⟩]⟩ ⟨0, 2800, 0, 20000908⟩ 20040923 = true := by decide +kernel

/-- S00215: atto 000G0378 (2000-09-08), art_11__para_1, rinvio a 098G0443 art 2400; classe abrogante_fuori_corpus -/
theorem r_S00215 : rottoInVita ⟨0, [⟨2400, 20010330, []⟩]⟩ ⟨0, 2400, 0, 20000908⟩ 20040923 = true := by decide +kernel

/-- S00216: atto 000G0378 (2000-09-08), art_11__para_2, rinvio a 098G0443 art 2400; classe abrogante_fuori_corpus -/
theorem r_S00216 : rottoInVita ⟨0, [⟨2400, 20010330, []⟩]⟩ ⟨0, 2400, 0, 20000908⟩ 20040923 = true := by decide +kernel

/-- S00217: atto 001G0018 (2000-11-21), art_4__para_1, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00217 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 20001121⟩ 20130327 = true := by decide +kernel

/-- S00218: atto 001G0018 (2000-11-21), art_8__para_1, rinvio a 093G0067 art 4500; classe abrogante_fuori_corpus -/
theorem r_S00218 : rottoInVita ⟨0, [⟨4500, 20010330, []⟩]⟩ ⟨0, 4500, 0, 20001121⟩ 20130327 = true := by decide +kernel

/-- S00219: atto 055U0987 (1955-06-10), art_3, rinvio a 048U0804 art 100; classe rotto_mai_corretto -/
theorem r_S00219 : rottoInVita ⟨0, [⟨100, 20040206, []⟩]⟩ ⟨0, 100, 0, 19550610⟩ 20080805 = true := by decide +kernel

/-- S00220: atto 098G0447 (1998-10-20), art_2__para_1, rinvio a 093G0014 art 200; classe salvato_da_clausola -/
theorem r_S00220 : rottoInVita ⟨0, [⟨200, 20071106, []⟩]⟩ ⟨0, 200, 0, 19981020⟩ 20080803 = true := by decide +kernel

/-- S00222: atto 001G0042 (2000-12-07), art_1__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00222 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20001207⟩ 20030327 = true := by decide +kernel

/-- S00223: atto 001G0042 (2000-12-07), art_2__para_4, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00223 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20001207⟩ 20030327 = true := by decide +kernel

/-- S00224: atto 001G0042 (2000-12-07), art_4__para_1, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00224 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20001207⟩ 20030327 = true := by decide +kernel

/-- S00225: atto 001G0042 (2000-12-07), art_4__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00225 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20001207⟩ 20030327 = true := by decide +kernel

/-- S00226: atto 008G0170 (2008-08-04), art_15__para_4, rinvio a 093G0066 art 900; classe rotto_mai_corretto -/
theorem r_S00226 : rottoInVita ⟨0, [⟨900, 20210202, []⟩]⟩ ⟨0, 900, 0, 20080804⟩ 20220804 = true := by decide +kernel

/-- S00227: atto 001G0046 (2000-12-29), art_1__para_1, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00227 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20001229⟩ 20040609 = true := by decide +kernel

/-- S00228: atto 001G0046 (2000-12-29), art_1__para_5, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00228 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20001229⟩ 20040609 = true := by decide +kernel

/-- S00229: atto 001G0046 (2000-12-29), art_2__para_3, rinvio a 093G0067 art 300; classe abrogante_fuori_corpus -/
theorem r_S00229 : rottoInVita ⟨0, [⟨300, 20010330, []⟩]⟩ ⟨0, 300, 0, 20001229⟩ 20040609 = true := by decide +kernel

/-- S00230: atto 001G0046 (2000-12-29), art_2__para_4, rinvio a 093G0067 art 300; classe abrogante_fuori_corpus -/
theorem r_S00230 : rottoInVita ⟨0, [⟨300, 20010330, []⟩]⟩ ⟨0, 300, 0, 20001229⟩ 20040609 = true := by decide +kernel

/-- S00231: atto 001G0046 (2000-12-29), art_12__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00231 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20001229⟩ 20040609 = true := by decide +kernel

/-- S00232: atto 001G0046 (2000-12-29), art_14__para_2, rinvio a 093G0067 art 1700; classe abrogante_fuori_corpus -/
theorem r_S00232 : rottoInVita ⟨0, [⟨1700, 20010330, []⟩]⟩ ⟨0, 1700, 0, 20001229⟩ 20040609 = true := by decide +kernel

/-- S00233: atto 001G0046 (2000-12-29), art_14__para_2.__point_f, rinvio a 098G0159 art 15200; classe rotto_mai_corretto -/
theorem r_S00233 : rottoInVita ⟨0, [⟨15200, 20040122, []⟩]⟩ ⟨0, 15200, 0, 20001229⟩ 20040609 = true := by decide +kernel

/-- S00235: atto 096G0664 (1996-11-15), art_4__para_2.__point_d, rinvio a 093G0081 art 800; classe salvato_da_clausola -/
theorem r_S00235 : rottoInVita ⟨0, [⟨800, 20071106, []⟩]⟩ ⟨0, 800, 0, 19961115⟩ 20100124 = true := by decide +kernel

/-- S00236: atto 098G0468 (1998-11-03), art_1__para_1, rinvio a 097G0042 art 600; classe rotto_mai_corretto -/
theorem r_S00236 : rottoInVita ⟨0, [⟨600, 20100625, []⟩]⟩ ⟨0, 600, 0, 19981103⟩ 20110706 = true := by decide +kernel

/-- S00237: atto 098G0468 (1998-11-03), art_1__para_2, rinvio a 097G0042 art 600; classe rotto_mai_corretto -/
theorem r_S00237 : rottoInVita ⟨0, [⟨600, 20100625, []⟩]⟩ ⟨0, 600, 0, 19981103⟩ 20110706 = true := by decide +kernel

/-- S00238: atto 096G0665 (1996-11-15), art_4__para_2.__point_e, rinvio a 093G0081 art 800; classe salvato_da_clausola -/
theorem r_S00238 : rottoInVita ⟨0, [⟨800, 20071106, []⟩]⟩ ⟨0, 800, 0, 19961115⟩ 20220804 = true := by decide +kernel

/-- S00239: atto 008G0221 (2008-11-28), art_4__para_1.__point_c, rinvio a 099G0363 art 500; classe rotto_mai_corretto -/
theorem r_S00239 : rottoInVita ⟨0, [⟨500, 20091027, []⟩]⟩ ⟨0, 500, 0, 20081128⟩ 20231029 = true := by decide +kernel

/-- S00240: atto 001G0126 (2000-09-22), art_1__para_1.__point_a, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00240 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00241: atto 001G0126 (2000-09-22), art_4__para_1.__point_b, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00241 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00242: atto 001G0126 (2000-09-22), art_5__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00242 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00243: atto 001G0126 (2000-09-22), art_5__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00243 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00245: atto 001G0126 (2000-09-22), art_7__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00245 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00246: atto 001G0126 (2000-09-22), art_7__para_1.__point_a, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00246 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00247: atto 001G0126 (2000-09-22), art_7__para_1.__point_b, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00247 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00248: atto 001G0126 (2000-09-22), art_7__para_1.__point_c, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00248 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00249: atto 001G0126 (2000-09-22), art_7__para_5, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00249 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00250: atto 001G0126 (2000-09-22), art_10__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00250 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00251: atto 001G0126 (2000-09-22), art_10__para_2, rinvio a 093G0067 art 1000; classe abrogante_fuori_corpus -/
theorem r_S00251 : rottoInVita ⟨0, [⟨1000, 20010330, []⟩]⟩ ⟨0, 1000, 0, 20000922⟩ 20030702 = true := by decide +kernel

/-- S00253: atto 088G0233 (1988-05-17), art_8__para_3, rinvio a 082U0322 art 1600; classe rotto_mai_corretto -/
theorem r_S00253 : rottoInVita ⟨0, [⟨1600, 19920127, []⟩]⟩ ⟨0, 1600, 0, 19880517⟩ 20171119 = true := by decide +kernel

/-- S00254: atto 091U0105 (1891-03-05), art_1, rinvio a 084U2016 art 6500; classe taglia_leggi -/
theorem r_S00254 : rottoInVita ⟨0, [⟨6500, 20080806, []⟩]⟩ ⟨0, 6500, 0, 18910305⟩ 20101212 = true := by decide +kernel

/-- S00256: atto 024U2162 (1924-12-07), art_6, rinvio a 022U1290 art 1800; classe salvato_da_clausola -/
theorem r_S00256 : rottoInVita ⟨0, [⟨1800, 20100315, []⟩]⟩ ⟨0, 1800, 0, 19241207⟩ 20101212 = true := by decide +kernel

/-- S00257: atto 023U1379 (1923-06-14), art_1, rinvio a 000U0195 art 300; classe taglia_leggi -/
theorem r_S00257 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19230614⟩ 20101212 = true := by decide +kernel

/-- S00258: atto 056U0016 (1956-01-11), art_81, rinvio a 023U2960 art 2800; classe rotto_mai_corretto -/
theorem r_S00258 : rottoInVita ⟨0, [⟨2800, 19570110, []⟩]⟩ ⟨0, 2800, 0, 19560111⟩ 20101212 = true := by decide +kernel

/-- S00260: atto 056U0017 (1956-01-11), art_145, rinvio a 023U2960 art 7400; classe rotto_mai_corretto -/
theorem r_S00260 : rottoInVita ⟨0, [⟨7400, 19570110, []⟩]⟩ ⟨0, 7400, 0, 19560111⟩ 20101212 = true := by decide +kernel

/-- S00261: atto 007G0178 (2007-08-10), art_14__para_11, rinvio a 003G0205 art 1000; classe rotto_mai_corretto -/
theorem r_S00261 : rottoInVita ⟨0, [⟨1000, 20150715, []⟩]⟩ ⟨0, 1000, 0, 20070810⟩ 20190513 = true := by decide +kernel

/-- S00262: atto 007G0178 (2007-08-10), art_27__para_4, rinvio a 003G0205 art 100; classe rotto_mai_corretto -/
theorem r_S00262 : rottoInVita ⟨0, [⟨100, 20150715, []⟩]⟩ ⟨0, 100, 0, 20070810⟩ 20190513 = true := by decide +kernel

/-- S00263: atto 072U0194 (1972-04-12), art_4, rinvio a 067U0018 art 12400; classe rotto_mai_corretto -/
theorem r_S00263 : rottoInVita ⟨0, [⟨12400, 20030423, []⟩]⟩ ⟨0, 12400, 0, 19720412⟩ 20120403 = true := by decide +kernel

/-- S00264: atto 048U0032 (1948-02-09), art_1, rinvio a 045U0234 art 300; classe taglia_leggi -/
theorem r_S00264 : rottoInVita ⟨0, [⟨300, 20090218, []⟩]⟩ ⟨0, 300, 0, 19480209⟩ 20101212 = true := by decide +kernel

/-- S00265: atto 002U0462 (1902-10-05), art_2, rinvio a 000U0195 art 6600; classe taglia_leggi -/
theorem r_S00265 : rottoInVita ⟨0, [⟨6600, 20080806, []⟩]⟩ ⟨0, 6600, 0, 19021005⟩ 20101212 = true := by decide +kernel

/-- S00266: atto 007G0194 (2007-10-08), art_4__para_8, rinvio a 003G0009 art 3900; classe salvato_da_clausola -/
theorem r_S00266 : rottoInVita ⟨0, [⟨3900, 20100304, []⟩]⟩ ⟨0, 3900, 0, 20071008⟩ 20170802 = true := by decide +kernel

/-- S00267: atto 001G0228 (2000-09-19), art_1__para_1.__point_a, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00267 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00268: atto 001G0228 (2000-09-19), art_4__para_1.__point_b, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00268 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00269: atto 001G0228 (2000-09-19), art_5__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00269 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00270: atto 001G0228 (2000-09-19), art_5__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00270 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00271: atto 001G0228 (2000-09-19), art_5__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00271 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00272: atto 001G0228 (2000-09-19), art_7__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00272 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00273: atto 001G0228 (2000-09-19), art_7__para_1.__point_a, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00273 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00274: atto 001G0228 (2000-09-19), art_7__para_1.__point_b, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00274 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00275: atto 001G0228 (2000-09-19), art_7__para_2, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00275 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00276: atto 001G0228 (2000-09-19), art_7__para_3, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00276 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00277: atto 001G0228 (2000-09-19), art_7__para_5, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00277 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00278: atto 001G0228 (2000-09-19), art_9__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00278 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20000919⟩ 20070919 = true := by decide +kernel

/-- S00282: atto 001G0236 (2001-03-26), art_7__para_4, rinvio a 093G0067 art 4500; classe abrogante_fuori_corpus -/
theorem r_S00282 : rottoInVita ⟨0, [⟨4500, 20010330, []⟩]⟩ ⟨0, 4500, 0, 20010326⟩ 20110406 = true := by decide +kernel

/-- S00284: atto 012G0063 (2012-01-27), art_12__para_1.__point_b, rinvio a 005G0178 art 200; classe rotto_mai_corretto -/
theorem r_S00284 : rottoInVita ⟨0, [⟨200, 20140314, []⟩]⟩ ⟨0, 200, 0, 20120127⟩ 20181115 = true := by decide +kernel

/-- S00285: atto 072U0459 (1972-08-08), art_1, rinvio a 055U0520 art 1200; classe rotto_mai_corretto -/
theorem r_S00285 : rottoInVita ⟨0, [⟨1200, 19740416, []⟩]⟩ ⟨0, 1200, 0, 19720808⟩ 20080805 = true := by decide +kernel

/-- S00286: atto 002U0468 (1902-11-23), art_2, rinvio a 077U4021 art 6900; classe taglia_leggi -/
theorem r_S00286 : rottoInVita ⟨0, [⟨6900, 20080806, []⟩]⟩ ⟨0, 6900, 0, 19021123⟩ 20101212 = true := by decide +kernel

/-- S00287: atto 024U0803 (1924-05-22), art_5, rinvio a 077U4021 art 4600; classe taglia_leggi -/
theorem r_S00287 : rottoInVita ⟨0, [⟨4600, 20080806, []⟩]⟩ ⟨0, 4600, 0, 19240522⟩ 20101212 = true := by decide +kernel

/-- S00288: atto 090G0156 (1990-01-27), art_1__para_1, rinvio a 023U2440 art 800; classe taglia_leggi -/
theorem r_S00288 : rottoInVita ⟨0, [⟨800, 20010820, []⟩]⟩ ⟨0, 800, 0, 19900127⟩ 20120403 = true := by decide +kernel

/-- S00289: atto 090G0156 (1990-01-27), art_1__para_6, rinvio a 067U0018 art 7500; classe rotto_mai_corretto -/
theorem r_S00289 : rottoInVita ⟨0, [⟨7500, 20100201, []⟩]⟩ ⟨0, 7500, 0, 19900127⟩ 20120403 = true := by decide +kernel

/-- S00290: atto 001G0246 (2001-03-06), art_5__para_1, rinvio a 093G0067 art 100; classe abrogante_fuori_corpus -/
theorem r_S00290 : rottoInVita ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 20010306⟩ 20130327 = true := by decide +kernel

/-- S00294: atto 001G0277 (2001-03-06), art_2__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00294 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00295: atto 001G0277 (2001-03-06), art_3__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00295 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00296: atto 001G0277 (2001-03-06), art_3__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00296 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00297: atto 001G0277 (2001-03-06), art_5__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00297 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00298: atto 001G0277 (2001-03-06), art_5__para_1, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00298 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00299: atto 001G0277 (2001-03-06), art_5__para_2, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00299 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00300: atto 001G0277 (2001-03-06), art_5__para_4, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00300 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00301: atto 001G0277 (2001-03-06), art_5__para_8, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00301 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00302: atto 001G0277 (2001-03-06), art_7__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00302 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20030611 = true := by decide +kernel

/-- S00304: atto 032U1735 (1932-12-22), art_28, rinvio a 023U2320 art 300; classe taglia_leggi -/
theorem r_S00304 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19321222⟩ 20101212 = true := by decide +kernel

/-- S00305: atto 011G0063 (2011-03-03), art_3__para_1.__point_a, rinvio a 006G0184 art 300; classe rotto_mai_corretto -/
theorem r_S00305 : rottoInVita ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20110303⟩ 20211107 = true := by decide +kernel

/-- S00306: atto 011G0063 (2011-03-03), art_3__para_1.__point_b, rinvio a 006G0184 art 300; classe rotto_mai_corretto -/
theorem r_S00306 : rottoInVita ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20110303⟩ 20211107 = true := by decide +kernel

/-- S00307: atto 011G0063 (2011-03-03), art_3__para_1.__point_f, rinvio a 006G0184 art 300; classe rotto_mai_corretto -/
theorem r_S00307 : rottoInVita ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20110303⟩ 20211107 = true := by decide +kernel

/-- S00308: atto 011U0249 (1911-03-27), art_5, rinvio a 077U4021 art 6900; classe taglia_leggi -/
theorem r_S00308 : rottoInVita ⟨0, [⟨6900, 20080806, []⟩]⟩ ⟨0, 6900, 0, 19110327⟩ 20101212 = true := by decide +kernel

/-- S00309: atto 029U2185 (1929-12-16), art_2, rinvio a 027U2309 art 100; classe taglia_leggi -/
theorem r_S00309 : rottoInVita ⟨0, [⟨100, 20090218, []⟩]⟩ ⟨0, 100, 0, 19291216⟩ 20101212 = true := by decide +kernel

/-- S00310: atto 044U0055 (1944-01-31), art_1, rinvio a 023U2960 art 10100; classe rotto_mai_corretto -/
theorem r_S00310 : rottoInVita ⟨0, [⟨10100, 19570110, []⟩]⟩ ⟨0, 10100, 0, 19440131⟩ 20101212 = true := by decide +kernel

/-- S00311: atto 096G0256 (1994-04-18), art_1__para_1, rinvio a 094G0291 art 39100; classe abrogante_fuori_corpus -/
theorem r_S00311 : rottoInVita ⟨0, [⟨39100, 19960418, []⟩]⟩ ⟨0, 39100, 0, 19940418⟩ 20100801 = true := by decide +kernel

/-- S00312: atto 096G0256 (1994-04-18), art_2__para_4, rinvio a 094G0291 art 39100; classe abrogante_fuori_corpus -/
theorem r_S00312 : rottoInVita ⟨0, [⟨39100, 19960418, []⟩]⟩ ⟨0, 39100, 0, 19940418⟩ 20100801 = true := by decide +kernel

/-- S00315: atto 001G0301 (2001-03-06), art_9__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00315 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20140709 = true := by decide +kernel

/-- S00316: atto 001G0301 (2001-03-06), art_9__para_1, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00316 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20010306⟩ 20140709 = true := by decide +kernel

/-- S00317: atto 001G0301 (2001-03-06), art_9__para_1, rinvio a 093G0067 art 1900; classe abrogante_fuori_corpus -/
theorem r_S00317 : rottoInVita ⟨0, [⟨1900, 20010330, []⟩]⟩ ⟨0, 1900, 0, 20010306⟩ 20140709 = true := by decide +kernel

/-- S00318: atto 001G0301 (2001-03-06), art_9__para_1, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00318 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20140709 = true := by decide +kernel

/-- S00319: atto 001G0301 (2001-03-06), art_9__para_3, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00319 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20140709 = true := by decide +kernel

/-- S00320: atto 001G0301 (2001-03-06), art_9__para_4, rinvio a 093G0067 art 1400; classe abrogante_fuori_corpus -/
theorem r_S00320 : rottoInVita ⟨0, [⟨1400, 20010330, []⟩]⟩ ⟨0, 1400, 0, 20010306⟩ 20140709 = true := by decide +kernel

/-- S00321: atto 021U0698 (1921-04-07), art_1__para_698, rinvio a 000U0195 art 300; classe taglia_leggi -/
theorem r_S00321 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19210407⟩ 20101212 = true := by decide +kernel

/-- S00322: atto 063U1354 (1863-07-16), art_1__para_1354, rinvio a 029U2392 art 5200; classe taglia_leggi -/
theorem r_S00322 : rottoInVita ⟨0, [⟨5200, 20090218, []⟩]⟩ ⟨0, 5200, 0, 18630716⟩ 20101212 = true := by decide +kernel

/-- S00323: atto 021U0699 (1921-04-07), art_1__para_699, rinvio a 000U0195 art 300; classe taglia_leggi -/
theorem r_S00323 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19210407⟩ 20101212 = true := by decide +kernel

/-- S00325: atto 066U0253 (1966-02-14), art_1, rinvio a 065U0901 art 100; classe taglia_leggi -/
theorem r_S00325 : rottoInVita ⟨0, [⟨100, 20080806, []⟩]⟩ ⟨0, 100, 0, 19660214⟩ 20101212 = true := by decide +kernel

/-- S00326: atto 066U0253 (1966-02-14), art_5, rinvio a 065U0901 art 300; classe taglia_leggi -/
theorem r_S00326 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19660214⟩ 20101212 = true := by decide +kernel

/-- S00327: atto 066U0253 (1966-02-14), art_5, rinvio a 065U0901 art 300; classe taglia_leggi -/
theorem r_S00327 : rottoInVita ⟨0, [⟨300, 20080806, []⟩]⟩ ⟨0, 300, 0, 19660214⟩ 20101212 = true := by decide +kernel

/-- S00328: atto 024U0843 (1924-05-08), art_1, rinvio a 023U2395 art 1200; classe salvato_da_clausola -/
theorem r_S00328 : rottoInVita ⟨0, [⟨1200, 20100315, []⟩]⟩ ⟨0, 1200, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00329: atto 024U0843 (1924-05-08), art_3, rinvio a 023U2395 art 3800; classe salvato_da_clausola -/
theorem r_S00329 : rottoInVita ⟨0, [⟨3800, 20100315, []⟩]⟩ ⟨0, 3800, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00330: atto 024U0843 (1924-05-08), art_4, rinvio a 023U2395 art 3800; classe salvato_da_clausola -/
theorem r_S00330 : rottoInVita ⟨0, [⟨3800, 20100315, []⟩]⟩ ⟨0, 3800, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00331: atto 024U0843 (1924-05-08), art_7, rinvio a 023U2395 art 10400; classe salvato_da_clausola -/
theorem r_S00331 : rottoInVita ⟨0, [⟨10400, 20100315, []⟩]⟩ ⟨0, 10400, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00332: atto 024U0843 (1924-05-08), art_9, rinvio a 022U1290 art 4300; classe salvato_da_clausola -/
theorem r_S00332 : rottoInVita ⟨0, [⟨4300, 20100315, []⟩]⟩ ⟨0, 4300, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00333: atto 024U0843 (1924-05-08), art_10, rinvio a 023U2395 art 4500; classe salvato_da_clausola -/
theorem r_S00333 : rottoInVita ⟨0, [⟨4500, 20100315, []⟩]⟩ ⟨0, 4500, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00334: atto 024U0843 (1924-05-08), art_11, rinvio a 023U2395 art 1100; classe salvato_da_clausola -/
theorem r_S00334 : rottoInVita ⟨0, [⟨1100, 20100315, []⟩]⟩ ⟨0, 1100, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00335: atto 024U0843 (1924-05-08), art_11, rinvio a 022U1290 art 4300; classe salvato_da_clausola -/
theorem r_S00335 : rottoInVita ⟨0, [⟨4300, 20100315, []⟩]⟩ ⟨0, 4300, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00336: atto 024U0843 (1924-05-08), art_11, rinvio a 022U1290 art 400; classe salvato_da_clausola -/
theorem r_S00336 : rottoInVita ⟨0, [⟨400, 20100315, []⟩]⟩ ⟨0, 400, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00337: atto 024U0843 (1924-05-08), art_13, rinvio a 023U2395 art 15600; classe salvato_da_clausola -/
theorem r_S00337 : rottoInVita ⟨0, [⟨15600, 20100315, []⟩]⟩ ⟨0, 15600, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00338: atto 024U0843 (1924-05-08), art_15, rinvio a 023U2395 art 16800; classe salvato_da_clausola -/
theorem r_S00338 : rottoInVita ⟨0, [⟨16800, 20100315, []⟩]⟩ ⟨0, 16800, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00339: atto 024U0843 (1924-05-08), art_17, rinvio a 023U2395 art 16900; classe salvato_da_clausola -/
theorem r_S00339 : rottoInVita ⟨0, [⟨16900, 20100315, []⟩]⟩ ⟨0, 16900, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00340: atto 024U0843 (1924-05-08), art_18, rinvio a 022U1290 art 5300; classe salvato_da_clausola -/
theorem r_S00340 : rottoInVita ⟨0, [⟨5300, 20100315, []⟩]⟩ ⟨0, 5300, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00341: atto 024U0843 (1924-05-08), art_18, rinvio a 023U2395 art 19800; classe salvato_da_clausola -/
theorem r_S00341 : rottoInVita ⟨0, [⟨19800, 20100315, []⟩]⟩ ⟨0, 19800, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00342: atto 024U0843 (1924-05-08), art_18, rinvio a 023U2395 art 2100; classe salvato_da_clausola -/
theorem r_S00342 : rottoInVita ⟨0, [⟨2100, 20100315, []⟩]⟩ ⟨0, 2100, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00343: atto 024U0843 (1924-05-08), art_18, rinvio a 023U2395 art 1400; classe salvato_da_clausola -/
theorem r_S00343 : rottoInVita ⟨0, [⟨1400, 20100315, []⟩]⟩ ⟨0, 1400, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00344: atto 024U0843 (1924-05-08), art_33, rinvio a 023U2395 art 6300; classe salvato_da_clausola -/
theorem r_S00344 : rottoInVita ⟨0, [⟨6300, 20100315, []⟩]⟩ ⟨0, 6300, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00345: atto 024U0843 (1924-05-08), art_38, rinvio a 023U2395 art 7000; classe salvato_da_clausola -/
theorem r_S00345 : rottoInVita ⟨0, [⟨7000, 20100315, []⟩]⟩ ⟨0, 7000, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00346: atto 024U0843 (1924-05-08), art_49, rinvio a 023U2102 art 13000; classe taglia_leggi -/
theorem r_S00346 : rottoInVita ⟨0, [⟨13000, 20090218, []⟩]⟩ ⟨0, 13000, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00347: atto 024U0843 (1924-05-08), art_52, rinvio a 023U2395 art 19000; classe salvato_da_clausola -/
theorem r_S00347 : rottoInVita ⟨0, [⟨19000, 20100315, []⟩]⟩ ⟨0, 19000, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00348: atto 024U0843 (1924-05-08), art_53, rinvio a 023U2395 art 17400; classe salvato_da_clausola -/
theorem r_S00348 : rottoInVita ⟨0, [⟨17400, 20100315, []⟩]⟩ ⟨0, 17400, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00349: atto 024U0843 (1924-05-08), art_59, rinvio a 023U2960 art 6800; classe rotto_mai_corretto -/
theorem r_S00349 : rottoInVita ⟨0, [⟨6800, 19570110, []⟩]⟩ ⟨0, 6800, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00350: atto 024U0843 (1924-05-08), art_60, rinvio a 022U1290 art 5800; classe salvato_da_clausola -/
theorem r_S00350 : rottoInVita ⟨0, [⟨5800, 20100315, []⟩]⟩ ⟨0, 5800, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00351: atto 024U0843 (1924-05-08), art_60, rinvio a 023U2960 art 5900; classe rotto_mai_corretto -/
theorem r_S00351 : rottoInVita ⟨0, [⟨5900, 19570110, []⟩]⟩ ⟨0, 5900, 0, 19240508⟩ 20101212 = true := by decide +kernel

/-- S00352: atto 024U0843 (1924-05-08), art_62, rinvio a 023U2395 art 1400; classe salvato_da_clausola -/
theorem r_S00352 : rottoInVita ⟨0, [⟨1400, 20100315, []⟩]⟩ ⟨0, 1400, 0, 19240508⟩ 20101212 = true := by decide +kernel

end Dvns.Reperti
