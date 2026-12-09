import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.Reperti
open Dvns Dvns.Testo

/-- R00065: Basilicata legge 2014 n. 32, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R00065 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00066: Basilicata legge 2014 n. 32, rinvio a 006G0184 art 6900; certo_vigente -/
theorem r_R00066 : esitoAl ⟨0, [⟨6900, 20160418, []⟩]⟩ ⟨0, 6900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00070: Basilicata legge 2010 n. 18, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R00070 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00071: Basilicata legge 2010 n. 18, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R00071 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00073: Basilicata legge 2008 n. 20, rinvio a 006G0184 art 13300; certo_vigente -/
theorem r_R00073 : esitoAl ⟨0, [⟨13300, 20160418, []⟩]⟩ ⟨0, 13300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00074: Basilicata legge 2008 n. 6, rinvio a 098G0500 art 300; certo_vigente -/
theorem r_R00074 : esitoAl ⟨0, [⟨300, 20100907, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00079: Basilicata legge 2006 n. 28, rinvio a 003G0297 art 5200; certo_vigente -/
theorem r_R00079 : esitoAl ⟨0, [⟨5200, 20110914, []⟩]⟩ ⟨0, 5200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00088: Basilicata legge 2000 n. 47, rinvio a 001G0272 art 700; certo_vigente -/
theorem r_R00088 : esitoAl ⟨0, [⟨700, 20240315, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00089: Basilicata legge 1999 n. 7, rinvio a 098G0120 art 3400; certo_vigente -/
theorem r_R00089 : esitoAl ⟨0, [⟨3400, 20100702, []⟩]⟩ ⟨0, 3400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00090: Basilicata legge 1999 n. 7, rinvio a 098G0173 art 1200; certo_vigente -/
theorem r_R00090 : esitoAl ⟨0, [⟨1200, 20251127, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00091: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 5000; certo_vigente -/
theorem r_R00091 : esitoAl ⟨0, [⟨5000, 0, [(300, 19990308)]⟩]⟩ ⟨0, 5000, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00092: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 5000; certo_vigente -/
theorem r_R00092 : esitoAl ⟨0, [⟨5000, 0, [(300, 19990308)]⟩]⟩ ⟨0, 5000, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00093: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 5000; certo_vigente -/
theorem r_R00093 : esitoAl ⟨0, [⟨5000, 0, [(300, 19990308)]⟩]⟩ ⟨0, 5000, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00094: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 5000; certo_vigente -/
theorem r_R00094 : esitoAl ⟨0, [⟨5000, 0, [(300, 19990308)]⟩]⟩ ⟨0, 5000, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00095: Basilicata legge 1999 n. 7, rinvio a 097G0043 art 2200; certo_vigente -/
theorem r_R00095 : esitoAl ⟨0, [⟨2200, 20060403, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00096: Basilicata legge 1999 n. 7, rinvio a 097G0043 art 2700; certo_vigente -/
theorem r_R00096 : esitoAl ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00097: Basilicata legge 1999 n. 7, rinvio a 097G0043 art 2900; certo_vigente -/
theorem r_R00097 : esitoAl ⟨0, [⟨2900, 20060403, []⟩]⟩ ⟨0, 2900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00098: Basilicata legge 1999 n. 7, rinvio a 097G0043 art 2000; certo_vigente -/
theorem r_R00098 : esitoAl ⟨0, [⟨2000, 20060403, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00099: Basilicata legge 1999 n. 7, rinvio a 097G0043 art 2800; certo_vigente -/
theorem r_R00099 : esitoAl ⟨0, [⟨2800, 20060403, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00100: Basilicata legge 1999 n. 7, rinvio a 097G0043 art 1700; certo_vigente -/
theorem r_R00100 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00101: Basilicata legge 1999 n. 7, rinvio a 097G0043 art 1300; certo_vigente -/
theorem r_R00101 : esitoAl ⟨0, [⟨1300, 20060403, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00102: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 14800; certo_vigente -/
theorem r_R00102 : esitoAl ⟨0, [⟨14800, 20040122, []⟩]⟩ ⟨0, 14800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00103: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 14800; certo_vigente -/
theorem r_R00103 : esitoAl ⟨0, [⟨14800, 20040122, []⟩]⟩ ⟨0, 14800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00104: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 15000; certo_vigente -/
theorem r_R00104 : esitoAl ⟨0, [⟨15000, 20040122, []⟩]⟩ ⟨0, 15000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00105: Basilicata legge 1999 n. 7, rinvio a 072U0003 art 900; certo_vigente -/
theorem r_R00105 : esitoAl ⟨0, [⟨900, 20040122, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00106: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 15000; certo_vigente -/
theorem r_R00106 : esitoAl ⟨0, [⟨15000, 20040122, []⟩]⟩ ⟨0, 15000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00107: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 15500; certo_vigente -/
theorem r_R00107 : esitoAl ⟨0, [⟨15500, 20060324, []⟩]⟩ ⟨0, 15500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00108: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 15500; certo_vigente -/
theorem r_R00108 : esitoAl ⟨0, [⟨15500, 20060324, []⟩]⟩ ⟨0, 15500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00109: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 15400; certo_vigente -/
theorem r_R00109 : esitoAl ⟨0, [⟨15400, 20060324, []⟩]⟩ ⟨0, 15400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00110: Basilicata legge 1999 n. 7, rinvio a 098G0159 art 15500; certo_vigente -/
theorem r_R00110 : esitoAl ⟨0, [⟨15500, 20060324, []⟩]⟩ ⟨0, 15500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00112: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00112 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00113: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 600; certo_vigente -/
theorem r_R00113 : esitoAl ⟨0, [⟨600, 20150914, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00114: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R00114 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00115: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00115 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00116: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00116 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00117: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00117 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00118: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00118 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00119: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00119 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00120: Basilicata legge 1998 n. 29, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00120 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00125: Basilicata legge 1996 n. 12, rinvio a 093G0067 art 1000; certo_vigente -/
theorem r_R00125 : esitoAl ⟨0, [⟨1000, 20010330, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00126: Basilicata legge 1996 n. 12, rinvio a 093G0067 art 4800; certo_vigente -/
theorem r_R00126 : esitoAl ⟨0, [⟨4800, 20010330, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00127: Basilicata legge 1996 n. 12, rinvio a 093G0067 art 5000; certo_vigente -/
theorem r_R00127 : esitoAl ⟨0, [⟨5000, 20010330, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00128: Basilicata legge 1995 n. 24, rinvio a 093G0067 art 1000; certo_vigente -/
theorem r_R00128 : esitoAl ⟨0, [⟨1000, 20010330, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00129: Basilicata legge 1993 n. 44, rinvio a 093G0067 art 800; certo_vigente -/
theorem r_R00129 : esitoAl ⟨0, [⟨800, 20010330, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00131: Basilicata legge 1986 n. 30, rinvio a 023U2440 art 800; certo_vigente -/
theorem r_R00131 : esitoAl ⟨0, [⟨800, 20010820, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00140: Provincia di Bolzano legge 2019 n. 10, rinvio a 095G0246 art 400; certo_storico -/
theorem r_R00140 : esitoAl ⟨0, [⟨400, 20180223, []⟩]⟩ ⟨0, 400, 0, 20191017⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00147: Calabria legge 1985 n. 17, rinvio a 075U0805 art 3500; certo_vigente -/
theorem r_R00147 : esitoAl ⟨0, [⟨3500, 20001229, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00157: Calabria legge 2000 n. 10, rinvio a 001G0272 art 700; certo_vigente -/
theorem r_R00157 : esitoAl ⟨0, [⟨700, 20240315, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00158: Calabria legge 1998 n. 10, rinvio a 095G0106 art 7700; certo_vigente -/
theorem r_R00158 : esitoAl ⟨0, [⟨7700, 20000818, []⟩]⟩ ⟨0, 7700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00159: Calabria legge 1996 n. 43, rinvio a 093G0067 art 700; certo_vigente -/
theorem r_R00159 : esitoAl ⟨0, [⟨700, 20010330, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00160: Calabria legge 1996 n. 7, rinvio a 099G0363 art 500; certo_vigente -/
theorem r_R00160 : esitoAl ⟨0, [⟨500, 20091027, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00161: Calabria legge 2005 n. 8, rinvio a 092G0550 art 1600; certo_vigente -/
theorem r_R00161 : esitoAl ⟨0, [⟨1600, 20140811, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00162: Calabria legge 2003 n. 20, rinvio a 097G0509 art 300; certo_vigente -/
theorem r_R00162 : esitoAl ⟨0, [⟨300, 20150914, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00163: Calabria legge 2002 n. 34, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00163 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00164: Calabria legge 2002 n. 34, rinvio a 098G0159 art 15200; certo_vigente -/
theorem r_R00164 : esitoAl ⟨0, [⟨15200, 20040122, []⟩]⟩ ⟨0, 15200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00170: Calabria legge 2000 n. 16, rinvio a 097G0043 art 1300; certo_vigente -/
theorem r_R00170 : esitoAl ⟨0, [⟨1300, 20060403, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00171: Calabria legge 2000 n. 16, rinvio a 097G0043 art 1200; certo_vigente -/
theorem r_R00171 : esitoAl ⟨0, [⟨1200, 20060403, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00172: Calabria legge 2000 n. 16, rinvio a 097G0043 art 700; certo_vigente -/
theorem r_R00172 : esitoAl ⟨0, [⟨700, 20060403, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00173: Calabria legge 2009 n. 41, rinvio a 002G0107 art 500; certo_vigente -/
theorem r_R00173 : esitoAl ⟨0, [⟨500, 20170306, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00174: Calabria legge 2009 n. 19, rinvio a 006G0184 art 9300; certo_vigente -/
theorem r_R00174 : esitoAl ⟨0, [⟨9300, 20160418, []⟩]⟩ ⟨0, 9300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00175: Calabria legge 2009 n. 18, rinvio a 005G0166 art 800; certo_vigente -/
theorem r_R00175 : esitoAl ⟨0, [⟨800, 20150818, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00177: Calabria legge 2008 n. 15, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R00177 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00178: Calabria legge 2007 n. 26, rinvio a 006G0184 art 700; certo_vigente -/
theorem r_R00178 : esitoAl ⟨0, [⟨700, 20160418, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00179: Calabria legge 2006 n. 7, rinvio a 099G0363 art 500; certo_vigente -/
theorem r_R00179 : esitoAl ⟨0, [⟨500, 20091027, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00181: Calabria legge 2010 n. 22, rinvio a 003G0297 art 7000; certo_vigente -/
theorem r_R00181 : esitoAl ⟨0, [⟨7000, 20150615, []⟩]⟩ ⟨0, 7000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00204: Campania legge 2000 n. 1, rinvio a 094G0356 art 300; certo_storico -/
theorem r_R00204 : esitoAl ⟨0, [⟨300, 19980331, []⟩]⟩ ⟨0, 300, 0, 20000107⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00213: Emilia-Romagna legge 2015 n. 14, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R00213 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00214: Emilia-Romagna legge 2015 n. 16, rinvio a 006G0171 art 17900; certo_vigente -/
theorem r_R00214 : esitoAl ⟨0, [⟨17900, 0, [(600, 20200903)]⟩]⟩ ⟨0, 17900, 600, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00219: Emilia-Romagna legge 1981 n. 30, rinvio a 001G0271 art 700; certo_vigente -/
theorem r_R00219 : esitoAl ⟨0, [⟨700, 20180403, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00254: Emilia-Romagna legge 2001 n. 21, rinvio a 099G0244 art 1300; certo_vigente -/
theorem r_R00254 : esitoAl ⟨0, [⟨1300, 20180521, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00255: Emilia-Romagna legge 2001 n. 21, rinvio a 099G0244 art 500; certo_vigente -/
theorem r_R00255 : esitoAl ⟨0, [⟨500, 20180521, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00256: Emilia-Romagna legge 2003 n. 20, rinvio a 002G0107 art 900; certo_vigente -/
theorem r_R00256 : esitoAl ⟨0, [⟨900, 20170306, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00257: Emilia-Romagna legge 2003 n. 20, rinvio a 002G0107 art 800; certo_vigente -/
theorem r_R00257 : esitoAl ⟨0, [⟨800, 20170306, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00258: Emilia-Romagna legge 2003 n. 20, rinvio a 002G0107 art 900; certo_vigente -/
theorem r_R00258 : esitoAl ⟨0, [⟨900, 20170306, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00259: Emilia-Romagna legge 2003 n. 20, rinvio a 002G0107 art 400; certo_vigente -/
theorem r_R00259 : esitoAl ⟨0, [⟨400, 20170306, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00260: Emilia-Romagna legge 2003 n. 26, rinvio a 099G0406 art 1400; certo_vigente -/
theorem r_R00260 : esitoAl ⟨0, [⟨1400, 20150626, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00261: Emilia-Romagna legge 2003 n. 26, rinvio a 099G0406 art 1400; certo_vigente -/
theorem r_R00261 : esitoAl ⟨0, [⟨1400, 20150626, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00262: Emilia-Romagna legge 2003 n. 26, rinvio a 099G0406 art 1400; certo_vigente -/
theorem r_R00262 : esitoAl ⟨0, [⟨1400, 20150626, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00266: Emilia-Romagna legge 2004 n. 11, rinvio a 003G0218 art 1100; certo_vigente -/
theorem r_R00266 : esitoAl ⟨0, [⟨1100, 20180810, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00267: Emilia-Romagna legge 2004 n. 11, rinvio a 003G0218 art 1900; certo_vigente -/
theorem r_R00267 : esitoAl ⟨0, [⟨1900, 20180810, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00268: Emilia-Romagna legge 2004 n. 11, rinvio a 003G0218 art 1300; certo_vigente -/
theorem r_R00268 : esitoAl ⟨0, [⟨1300, 20180810, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00269: Emilia-Romagna legge 2004 n. 11, rinvio a 003G0218 art 2300; certo_vigente -/
theorem r_R00269 : esitoAl ⟨0, [⟨2300, 20180810, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00270: Emilia-Romagna legge 2004 n. 26, rinvio a 011G0067 art 3700; certo_vigente -/
theorem r_R00270 : esitoAl ⟨0, [⟨3700, 20211108, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00271: Emilia-Romagna legge 2004 n. 26, rinvio a 011G0067 art 3700; certo_vigente -/
theorem r_R00271 : esitoAl ⟨0, [⟨3700, 20211108, []⟩]⟩ ⟨0, 3700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00273: Emilia-Romagna legge 2005 n. 1, rinvio a 098G0159 art 10800; certo_vigente -/
theorem r_R00273 : esitoAl ⟨0, [⟨10800, 20180102, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00274: Emilia-Romagna legge 2005 n. 1, rinvio a 099G0406 art 800; certo_vigente -/
theorem r_R00274 : esitoAl ⟨0, [⟨800, 20150626, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00275: Emilia-Romagna legge 2005 n. 1, rinvio a 098G0159 art 10800; certo_vigente -/
theorem r_R00275 : esitoAl ⟨0, [⟨10800, 20180102, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00300: Emilia-Romagna legge 2008 n. 4, rinvio a 025U0653 art 200; certo_vigente -/
theorem r_R00300 : esitoAl ⟨0, [⟨200, 20250407, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00301: Emilia-Romagna legge 2008 n. 10, rinvio a 006G0184 art 3300; certo_vigente -/
theorem r_R00301 : esitoAl ⟨0, [⟨3300, 20160418, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00302: Emilia-Romagna legge 2008 n. 10, rinvio a 006G0184 art 9000; certo_vigente -/
theorem r_R00302 : esitoAl ⟨0, [⟨9000, 20160418, []⟩]⟩ ⟨0, 9000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00308: Emilia-Romagna legge 2011 n. 21, rinvio a 001G0271 art 200; certo_vigente -/
theorem r_R00308 : esitoAl ⟨0, [⟨200, 20180403, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00309: Emilia-Romagna legge 2011 n. 21, rinvio a 001G0271 art 400; certo_vigente -/
theorem r_R00309 : esitoAl ⟨0, [⟨400, 20180403, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00310: Emilia-Romagna legge 2011 n. 21, rinvio a 001G0271 art 400; certo_vigente -/
theorem r_R00310 : esitoAl ⟨0, [⟨400, 20180403, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00311: Emilia-Romagna legge 2011 n. 21, rinvio a 001G0271 art 400; certo_vigente -/
theorem r_R00311 : esitoAl ⟨0, [⟨400, 20180403, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00312: Emilia-Romagna legge 2011 n. 21, rinvio a 001G0271 art 400; certo_vigente -/
theorem r_R00312 : esitoAl ⟨0, [⟨400, 20180403, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00313: Emilia-Romagna legge 2011 n. 23, rinvio a 000G0304 art 11300; certo_vigente -/
theorem r_R00313 : esitoAl ⟨0, [⟨11300, 20221223, []⟩]⟩ ⟨0, 11300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00320: Friuli-Venezia Giulia legge 2021 n. 3, rinvio a 15G00143 art 400; certo_vigente -/
theorem r_R00320 : esitoAl ⟨0, [⟨400, 0, [(302, 20260807)]⟩]⟩ ⟨0, 400, 302, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00321: Friuli-Venezia Giulia legge 2016 n. 14, rinvio a 006G0171 art 18002; certo_vigente -/
theorem r_R00321 : esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00322: Friuli-Venezia Giulia legge 2015 n. 20, rinvio a 069U1164 art 1500; certo_vigente -/
theorem r_R00322 : esitoAl ⟨0, [⟨1500, 20210202, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00323: Friuli-Venezia Giulia legge 2015 n. 20, rinvio a 006G0171 art 18002; certo_vigente -/
theorem r_R00323 : esitoAl ⟨0, [⟨18002, 20200903, []⟩]⟩ ⟨0, 18002, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00324: Friuli-Venezia Giulia legge 2015 n. 19, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R00324 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00325: Friuli-Venezia Giulia legge 2013 n. 6, rinvio a 006G0184 art 24000; certo_vigente -/
theorem r_R00325 : esitoAl ⟨0, [⟨24000, 20160418, []⟩]⟩ ⟨0, 24000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00326: Friuli-Venezia Giulia legge 2012 n. 19, rinvio a 099G0406 art 2100; certo_vigente -/
theorem r_R00326 : esitoAl ⟨0, [⟨2100, 20150626, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00327: Friuli-Venezia Giulia legge 2011 n. 3, rinvio a 005G0206 art 4200; certo_vigente -/
theorem r_R00327 : esitoAl ⟨0, [⟨4200, 20211108, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00328: Friuli-Venezia Giulia legge 2010 n. 22, rinvio a 098G0173 art 700; certo_vigente -/
theorem r_R00328 : esitoAl ⟨0, [⟨700, 20251127, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00329: Friuli-Venezia Giulia legge 2010 n. 17, rinvio a 001G0271 art 600; certo_vigente -/
theorem r_R00329 : esitoAl ⟨0, [⟨600, 20180403, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00330: Friuli-Venezia Giulia legge 2010 n. 17, rinvio a 006G0184 art 1400; certo_vigente -/
theorem r_R00330 : esitoAl ⟨0, [⟨1400, 20160418, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00331: Friuli-Venezia Giulia legge 2009 n. 24, rinvio a 000G0304 art 11300; certo_vigente -/
theorem r_R00331 : esitoAl ⟨0, [⟨11300, 20221223, []⟩]⟩ ⟨0, 11300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00332: Friuli-Venezia Giulia legge 2009 n. 13, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00332 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00333: Friuli-Venezia Giulia legge 2009 n. 12, rinvio a 006G0184 art 13400; certo_vigente -/
theorem r_R00333 : esitoAl ⟨0, [⟨13400, 20160418, []⟩]⟩ ⟨0, 13400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00334: Friuli-Venezia Giulia legge 2009 n. 11, rinvio a 005G0087 art 700; certo_vigente -/
theorem r_R00334 : esitoAl ⟨0, [⟨700, 20100629, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00335: Friuli-Venezia Giulia legge 2008 n. 16, rinvio a 005G0087 art 500; certo_vigente -/
theorem r_R00335 : esitoAl ⟨0, [⟨500, 20100629, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00336: Friuli-Venezia Giulia legge 2008 n. 9, rinvio a 002G0107 art 300; certo_vigente -/
theorem r_R00336 : esitoAl ⟨0, [⟨300, 20170306, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00337: Friuli-Venezia Giulia legge 2008 n. 6, rinvio a 092G0146 art 100; certo_vigente -/
theorem r_R00337 : esitoAl ⟨0, [⟨100, 20171215, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00338: Friuli-Venezia Giulia legge 2007 n. 9, rinvio a 003G0218 art 1900; certo_vigente -/
theorem r_R00338 : esitoAl ⟨0, [⟨1900, 20180810, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00339: Friuli-Venezia Giulia legge 2006 n. 24, rinvio a 099G0424 art 700; certo_vigente -/
theorem r_R00339 : esitoAl ⟨0, [⟨700, 20100813, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00340: Friuli-Venezia Giulia legge 2006 n. 24, rinvio a 004G0209 art 500; certo_vigente -/
theorem r_R00340 : esitoAl ⟨0, [⟨500, 20100813, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00341: Friuli-Venezia Giulia legge 2006 n. 19, rinvio a 006G0184 art 15300; certo_vigente -/
theorem r_R00341 : esitoAl ⟨0, [⟨15300, 20160418, []⟩]⟩ ⟨0, 15300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00342: Friuli-Venezia Giulia legge 2006 n. 19, rinvio a 003G0218 art 8500; certo_vigente -/
theorem r_R00342 : esitoAl ⟨0, [⟨8500, 20180810, []⟩]⟩ ⟨0, 8500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00343: Friuli-Venezia Giulia legge 2006 n. 2, rinvio a 005G0221 art 5500; certo_vigente -/
theorem r_R00343 : esitoAl ⟨0, [⟨5500, 20210202, []⟩]⟩ ⟨0, 5500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00344: Friuli-Venezia Giulia legge 2005 n. 18, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00344 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00345: Friuli-Venezia Giulia legge 2004 n. 15, rinvio a 006G0184 art 1400; certo_vigente -/
theorem r_R00345 : esitoAl ⟨0, [⟨1400, 20160418, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00346: Friuli-Venezia Giulia legge 2004 n. 10, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00346 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00347: Friuli-Venezia Giulia legge 2004 n. 4, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00347 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00348: Friuli-Venezia Giulia legge 2004 n. 1, rinvio a 000G0304 art 11300; certo_vigente -/
theorem r_R00348 : esitoAl ⟨0, [⟨11300, 20221223, []⟩]⟩ ⟨0, 11300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00349: Friuli-Venezia Giulia legge 2004 n. 1, rinvio a 000G0304 art 11300; certo_vigente -/
theorem r_R00349 : esitoAl ⟨0, [⟨11300, 20221223, []⟩]⟩ ⟨0, 11300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00350: Friuli-Venezia Giulia legge 2003 n. 14, rinvio a 002G0220 art 1900; certo_vigente -/
theorem r_R00350 : esitoAl ⟨0, [⟨1900, 20060412, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00351: Friuli-Venezia Giulia legge 2002 n. 21, rinvio a 092G0146 art 200; certo_vigente -/
theorem r_R00351 : esitoAl ⟨0, [⟨200, 20171215, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00352: Friuli-Venezia Giulia legge 2002 n. 16, rinvio a 099G0224 art 4400; certo_vigente -/
theorem r_R00352 : esitoAl ⟨0, [⟨4400, 20060403, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00353: Friuli-Venezia Giulia legge 2002 n. 12, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00353 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00354: Friuli-Venezia Giulia legge 2000 n. 2, rinvio a 099G0224 art 1900; certo_vigente -/
theorem r_R00354 : esitoAl ⟨0, [⟨1900, 20060403, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00355: Friuli-Venezia Giulia legge 2000 n. 2, rinvio a 098G0143 art 2500; certo_vigente -/
theorem r_R00355 : esitoAl ⟨0, [⟨2500, 0, [(700, 20120807)]⟩]⟩ ⟨0, 2500, 700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00356: Friuli-Venezia Giulia legge 1999 n. 9, rinvio a 091G0301 art 600; certo_vigente -/
theorem r_R00356 : esitoAl ⟨0, [⟨600, 19990817, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00357: Friuli-Venezia Giulia legge 1981 n. 52, rinvio a 056U0303 art 4800; certo_vigente -/
theorem r_R00357 : esitoAl ⟨0, [⟨4800, 20080409, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00451: Lombardia legge 2003 n. 4, rinvio a 097G0490 art 4600; certo_storico -/
theorem r_R00451 : esitoAl ⟨0, [⟨4600, 20010306, []⟩]⟩ ⟨0, 4600, 0, 20030414⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00655: Veneto legge 2013 n. 4, rinvio a 097G0043 art 600; certo_storico -/
theorem r_R00655 : esitoAl ⟨0, [⟨600, 20060403, []⟩]⟩ ⟨0, 600, 0, 20130405⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00656: Veneto legge 2013 n. 4, rinvio a 097G0043 art 1700; certo_storico -/
theorem r_R00656 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20130405⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00680: Lombardia legge 2009 n. 1, rinvio a 097G0043 art 1700; certo_storico -/
theorem r_R00680 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20090129⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00681: Lombardia legge 2009 n. 4, rinvio a 072U0003 art 900; certo_storico -/
theorem r_R00681 : esitoAl ⟨0, [⟨900, 20040122, []⟩]⟩ ⟨0, 900, 0, 20090310⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00700: Lazio legge 2021 n. 14, rinvio a 098G0173 art 500; certo_vigente -/
theorem r_R00700 : esitoAl ⟨0, [⟨500, 20251127, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00701: Lazio legge 2020 n. 5, rinvio a 005G0206 art 200; certo_vigente -/
theorem r_R00701 : esitoAl ⟨0, [⟨200, 20211108, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00702: Lazio legge 2020 n. 5, rinvio a 003G0090 art 1600; certo_vigente -/
theorem r_R00702 : esitoAl ⟨0, [⟨1600, 20240325, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00703: Lazio legge 2016 n. 13, rinvio a 005G0206 art 4100; certo_vigente -/
theorem r_R00703 : esitoAl ⟨0, [⟨4100, 20211108, []⟩]⟩ ⟨0, 4100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00704: Lazio legge 2016 n. 12, rinvio a 003G0218 art 400; certo_vigente -/
theorem r_R00704 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00705: Lazio legge 2015 n. 17, rinvio a 097G0314 art 700; certo_vigente -/
theorem r_R00705 : esitoAl ⟨0, [⟨700, 20241230, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00706: Lazio legge 2014 n. 7, rinvio a 005G0221 art 5400; certo_vigente -/
theorem r_R00706 : esitoAl ⟨0, [⟨5400, 20210202, []⟩]⟩ ⟨0, 5400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00707: Lazio legge 2013 n. 4, rinvio a 006G0184 art 3300; certo_vigente -/
theorem r_R00707 : esitoAl ⟨0, [⟨3300, 20160418, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00708: Lazio legge 2012 n. 11, rinvio a 011G0234 art 3200; certo_vigente -/
theorem r_R00708 : esitoAl ⟨0, [⟨3200, 0, [(1700, 20141223)]⟩]⟩ ⟨0, 3200, 1700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00709: Lazio legge 2012 n. 7, rinvio a 006G0184 art 10800; certo_vigente -/
theorem r_R00709 : esitoAl ⟨0, [⟨10800, 20160418, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00710: Lazio legge 2011 n. 19, rinvio a 006G0184 art 15300; certo_vigente -/
theorem r_R00710 : esitoAl ⟨0, [⟨15300, 20160418, []⟩]⟩ ⟨0, 15300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00711: Lazio legge 2011 n. 20, rinvio a 011G0234 art 3200; certo_vigente -/
theorem r_R00711 : esitoAl ⟨0, [⟨3200, 0, [(1700, 20141223)]⟩]⟩ ⟨0, 3200, 1700, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00712: Lazio legge 2011 n. 15, rinvio a 000G0304 art 11300; certo_vigente -/
theorem r_R00712 : esitoAl ⟨0, [⟨11300, 20221223, []⟩]⟩ ⟨0, 11300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00713: Lazio legge 2010 n. 3, rinvio a 003G0218 art 2000; certo_vigente -/
theorem r_R00713 : esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00714: Lazio legge 2008 n. 31, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R00714 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00715: Lazio legge 2008 n. 31, rinvio a 006G0184 art 11800; certo_vigente -/
theorem r_R00715 : esitoAl ⟨0, [⟨11800, 20160418, []⟩]⟩ ⟨0, 11800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00716: Lazio legge 2004 n. 21, rinvio a 095G0234 art 2700; certo_vigente -/
theorem r_R00716 : esitoAl ⟨0, [⟨2700, 20200731, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00717: Lazio legge 2004 n. 21, rinvio a 000G0236 art 500; certo_vigente -/
theorem r_R00717 : esitoAl ⟨0, [⟨500, 20200731, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00718: Lazio legge 2003 n. 5, rinvio a 001G0509 art 3500; certo_vigente -/
theorem r_R00718 : esitoAl ⟨0, [⟨3500, 0, [(900, 20221223)]⟩]⟩ ⟨0, 3500, 900, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00719: Lazio legge 2002 n. 25, rinvio a 098G0159 art 15300; certo_vigente -/
theorem r_R00719 : esitoAl ⟨0, [⟨15300, 20040122, []⟩]⟩ ⟨0, 15300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00720: Lazio legge 2002 n. 21, rinvio a 097G0508 art 1000; certo_vigente -/
theorem r_R00720 : esitoAl ⟨0, [⟨1000, 20150914, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00721: Lazio legge 2002 n. 16, rinvio a 094G0610 art 2000; certo_vigente -/
theorem r_R00721 : esitoAl ⟨0, [⟨2000, 20080409, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00722: Lazio legge 2002 n. 10, rinvio a 094G0291 art 33300; certo_vigente -/
theorem r_R00722 : esitoAl ⟨0, [⟨33300, 20060203, []⟩]⟩ ⟨0, 33300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00723: Lazio legge 2001 n. 35, rinvio a 095G0172 art 1200; certo_vigente -/
theorem r_R00723 : esitoAl ⟨0, [⟨1200, 20060412, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00724: Lazio legge 1999 n. 7, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00724 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00725: Lazio legge 1998 n. 45, rinvio a 097G0043 art 1100; certo_vigente -/
theorem r_R00725 : esitoAl ⟨0, [⟨1100, 20060403, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00726: Lazio legge 1998 n. 42, rinvio a 097G0043 art 700; certo_vigente -/
theorem r_R00726 : esitoAl ⟨0, [⟨700, 20060403, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00727: Lazio legge 1998 n. 30, rinvio a 095G0172 art 1200; certo_vigente -/
theorem r_R00727 : esitoAl ⟨0, [⟨1200, 20060412, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00728: Lazio legge 1998 n. 27, rinvio a 088G0452 art 100; certo_vigente -/
theorem r_R00728 : esitoAl ⟨0, [⟨100, 20080116, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00729: Lazio legge 1998 n. 27, rinvio a 097G0043 art 1900; certo_vigente -/
theorem r_R00729 : esitoAl ⟨0, [⟨1900, 20060403, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00730: Lazio legge 1998 n. 26, rinvio a 093G0067 art 6200; certo_vigente -/
theorem r_R00730 : esitoAl ⟨0, [⟨6200, 20010330, []⟩]⟩ ⟨0, 6200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00731: Lazio legge 1997 n. 12, rinvio a 093G0067 art 5800; certo_vigente -/
theorem r_R00731 : esitoAl ⟨0, [⟨5800, 20010330, []⟩]⟩ ⟨0, 5800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00732: Lazio legge 1997 n. 9, rinvio a 075U0805 art 3500; certo_vigente -/
theorem r_R00732 : esitoAl ⟨0, [⟨3500, 20001229, []⟩]⟩ ⟨0, 3500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00733: Lazio legge 1996 n. 59, rinvio a 095G0106 art 3300; certo_vigente -/
theorem r_R00733 : esitoAl ⟨0, [⟨3300, 20000818, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00734: Lazio legge 1996 n. 38, rinvio a 093G0067 art 4200; certo_vigente -/
theorem r_R00734 : esitoAl ⟨0, [⟨4200, 20010330, []⟩]⟩ ⟨0, 4200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00735: Lazio legge 1996 n. 20, rinvio a 093G0020 art 200; certo_vigente -/
theorem r_R00735 : esitoAl ⟨0, [⟨200, 20050819, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00736: Lazio legge 1996 n. 20, rinvio a 093G0020 art 500; certo_vigente -/
theorem r_R00736 : esitoAl ⟨0, [⟨500, 20050819, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00737: Lazio legge 1996 n. 20, rinvio a 093G0020 art 600; certo_vigente -/
theorem r_R00737 : esitoAl ⟨0, [⟨600, 20050819, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00738: Lazio legge 1996 n. 20, rinvio a 093G0020 art 500; certo_vigente -/
theorem r_R00738 : esitoAl ⟨0, [⟨500, 20050819, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00739: Lazio legge 1996 n. 20, rinvio a 093G0020 art 500; certo_vigente -/
theorem r_R00739 : esitoAl ⟨0, [⟨500, 20050819, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00740: Lazio legge 1996 n. 20, rinvio a 093G0020 art 500; certo_vigente -/
theorem r_R00740 : esitoAl ⟨0, [⟨500, 20050819, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00741: Lazio legge 1996 n. 20, rinvio a 093G0020 art 900; certo_vigente -/
theorem r_R00741 : esitoAl ⟨0, [⟨900, 20050819, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00742: Lazio legge 1996 n. 20, rinvio a 093G0020 art 400; certo_vigente -/
theorem r_R00742 : esitoAl ⟨0, [⟨400, 20050819, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00743: Lazio legge 1995 n. 59, rinvio a 077U0616 art 8200; certo_vigente -/
theorem r_R00743 : esitoAl ⟨0, [⟨8200, 20080326, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00744: Lazio legge 1995 n. 19, rinvio a 093G0067 art 7100; certo_vigente -/
theorem r_R00744 : esitoAl ⟨0, [⟨7100, 20010330, []⟩]⟩ ⟨0, 7100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00745: Lazio legge 1993 n. 25, rinvio a 091G0460 art 2800; certo_vigente -/
theorem r_R00745 : esitoAl ⟨0, [⟨2800, 19931224, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00746: Lazio legge 1993 n. 25, rinvio a 091G0460 art 2800; certo_vigente -/
theorem r_R00746 : esitoAl ⟨0, [⟨2800, 19931224, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00747: Lazio legge 1992 n. 36, rinvio a 079U0421 art 1400; certo_vigente -/
theorem r_R00747 : esitoAl ⟨0, [⟨1400, 19950225, []⟩]⟩ ⟨0, 1400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00748: Lazio legge 1991 n. 31, rinvio a 072U0003 art 900; certo_vigente -/
theorem r_R00748 : esitoAl ⟨0, [⟨900, 20040122, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00749: Lazio legge 1990 n. 18, rinvio a 082U0546 art 100; certo_vigente -/
theorem r_R00749 : esitoAl ⟨0, [⟨100, 20080806, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00750: Lazio legge 1982 n. 20, rinvio a 078U0843 art 500; certo_vigente -/
theorem r_R00750 : esitoAl ⟨0, [⟨500, 19950225, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00751: Lazio legge 1981 n. 15, rinvio a 078U0843 art 500; certo_vigente -/
theorem r_R00751 : esitoAl ⟨0, [⟨500, 19950225, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00752: Lazio legge 1980 n. 76, rinvio a 056U0303 art 4800; certo_vigente -/
theorem r_R00752 : esitoAl ⟨0, [⟨4800, 20080409, []⟩]⟩ ⟨0, 4800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00753: Lazio legge 1980 n. 76, rinvio a 056U0303 art 3300; certo_vigente -/
theorem r_R00753 : esitoAl ⟨0, [⟨3300, 20080409, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00754: Lazio legge 1980 n. 76, rinvio a 056U0303 art 3300; certo_vigente -/
theorem r_R00754 : esitoAl ⟨0, [⟨3300, 20080409, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00755: Lazio legge 1980 n. 48, rinvio a 078U0843 art 500; certo_vigente -/
theorem r_R00755 : esitoAl ⟨0, [⟨500, 19950225, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00756: Lazio legge 1979 n. 15, rinvio a 055U0987 art 6200; certo_vigente -/
theorem r_R00756 : esitoAl ⟨0, [⟨6200, 20080806, []⟩]⟩ ⟨0, 6200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00757: Lazio legge 1978 n. 19, rinvio a 064U0185 art 9600; certo_vigente -/
theorem r_R00757 : esitoAl ⟨0, [⟨9600, 19950317, []⟩]⟩ ⟨0, 9600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00758: Lazio legge 1975 n. 71, rinvio a 057U0003 art 38000; certo_vigente -/
theorem r_R00758 : esitoAl ⟨0, [⟨38000, 19940418, []⟩]⟩ ⟨0, 38000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00759: Lazio legge 1974 n. 46, rinvio a 063U0930 art 600; certo_vigente -/
theorem r_R00759 : esitoAl ⟨0, [⟨600, 20100408, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00760: Lazio legge 1974 n. 46, rinvio a 055U0987 art 500; certo_vigente -/
theorem r_R00760 : esitoAl ⟨0, [⟨500, 20080806, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00762: Lombardia legge 2017 n. 15, rinvio a 005G0220 art 1200; certo_vigente -/
theorem r_R00762 : esitoAl ⟨0, [⟨1200, 20220805, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00763: Lombardia legge 2017 n. 15, rinvio a 005G0159 art 400; certo_vigente -/
theorem r_R00763 : esitoAl ⟨0, [⟨400, 20220805, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00764: Lombardia legge 2017 n. 15, rinvio a 096G0657 art 1100; certo_vigente -/
theorem r_R00764 : esitoAl ⟨0, [⟨1100, 20220805, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00777: Lombardia legge 2007 n. 33, rinvio a 006G0184 art 12500; certo_vigente -/
theorem r_R00777 : esitoAl ⟨0, [⟨12500, 20160418, []⟩]⟩ ⟨0, 12500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00778: Lombardia legge 2007 n. 33, rinvio a 006G0184 art 3300; certo_vigente -/
theorem r_R00778 : esitoAl ⟨0, [⟨3300, 20160418, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00787: Lombardia legge 2000 n. 2, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00787 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00793: Marche legge 2018 n. 33, rinvio a 003G0206 art 500; certo_vigente -/
theorem r_R00793 : esitoAl ⟨0, [⟨500, 20211108, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00794: Marche legge 2014 n. 12, rinvio a 005G0221 art 1900; certo_vigente -/
theorem r_R00794 : esitoAl ⟨0, [⟨1900, 20210202, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00795: Marche legge 2013 n. 49, rinvio a 006G0184 art 12800; certo_vigente -/
theorem r_R00795 : esitoAl ⟨0, [⟨12800, 20160418, []⟩]⟩ ⟨0, 12800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00796: Marche legge 2013 n. 7, rinvio a 006G0184 art 17200; certo_vigente -/
theorem r_R00796 : esitoAl ⟨0, [⟨17200, 20160418, []⟩]⟩ ⟨0, 17200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00797: Marche legge 2012 n. 45, rinvio a 006G0184 art 12800; certo_vigente -/
theorem r_R00797 : esitoAl ⟨0, [⟨12800, 20160418, []⟩]⟩ ⟨0, 12800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00798: Marche legge 2011 n. 28, rinvio a 006G0184 art 12800; certo_vigente -/
theorem r_R00798 : esitoAl ⟨0, [⟨12800, 20160418, []⟩]⟩ ⟨0, 12800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00799: Marche legge 2011 n. 10, rinvio a 006G0184 art 2600; certo_vigente -/
theorem r_R00799 : esitoAl ⟨0, [⟨2600, 20160418, []⟩]⟩ ⟨0, 2600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00800: Marche legge 2011 n. 7, rinvio a 098G0173 art 900; certo_vigente -/
theorem r_R00800 : esitoAl ⟨0, [⟨900, 20251127, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00801: Marche legge 2010 n. 20, rinvio a 006G0184 art 12800; certo_vigente -/
theorem r_R00801 : esitoAl ⟨0, [⟨12800, 20160418, []⟩]⟩ ⟨0, 12800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00802: Marche legge 2010 n. 16, rinvio a 003G0206 art 500; certo_vigente -/
theorem r_R00802 : esitoAl ⟨0, [⟨500, 20211108, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00803: Marche legge 2009 n. 31, rinvio a 006G0184 art 12800; certo_vigente -/
theorem r_R00803 : esitoAl ⟨0, [⟨12800, 20160418, []⟩]⟩ ⟨0, 12800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00804: Marche legge 2009 n. 24, rinvio a 003G0206 art 500; certo_vigente -/
theorem r_R00804 : esitoAl ⟨0, [⟨500, 20211108, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00805: Marche legge 2008 n. 37, rinvio a 006G0184 art 9200; certo_vigente -/
theorem r_R00805 : esitoAl ⟨0, [⟨9200, 20160418, []⟩]⟩ ⟨0, 9200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00806: Marche legge 2008 n. 30, rinvio a 006G0184 art 1900; certo_vigente -/
theorem r_R00806 : esitoAl ⟨0, [⟨1900, 20160418, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00807: Marche legge 2007 n. 19, rinvio a 006G0184 art 12800; certo_vigente -/
theorem r_R00807 : esitoAl ⟨0, [⟨12800, 20160418, []⟩]⟩ ⟨0, 12800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00808: Marche legge 2007 n. 2, rinvio a 006G0184 art 12800; certo_vigente -/
theorem r_R00808 : esitoAl ⟨0, [⟨12800, 20160418, []⟩]⟩ ⟨0, 12800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00809: Marche legge 2006 n. 9, rinvio a 091G0431 art 300; certo_vigente -/
theorem r_R00809 : esitoAl ⟨0, [⟨300, 20110523, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00810: Marche legge 2006 n. 5, rinvio a 001G0074 art 200; certo_vigente -/
theorem r_R00810 : esitoAl ⟨0, [⟨200, 20230223, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00811: Marche legge 2005 n. 2, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00811 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00812: Marche legge 2005 n. 2, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00812 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00813: Marche legge 2004 n. 18, rinvio a 099G0406 art 1800; certo_vigente -/
theorem r_R00813 : esitoAl ⟨0, [⟨1800, 20150626, []⟩]⟩ ⟨0, 1800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00814: Marche legge 2004 n. 18, rinvio a 098G0159 art 10800; certo_vigente -/
theorem r_R00814 : esitoAl ⟨0, [⟨10800, 20180102, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00815: Marche legge 2000 n. 21, rinvio a 094G0610 art 200; certo_vigente -/
theorem r_R00815 : esitoAl ⟨0, [⟨200, 20080409, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00816: Marche legge 1998 n. 47, rinvio a 055U0620 art 500; certo_vigente -/
theorem r_R00816 : esitoAl ⟨0, [⟨500, 20101213, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00817: Marche legge 1997 n. 71, rinvio a 097G0043 art 2700; certo_vigente -/
theorem r_R00817 : esitoAl ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00818: Marche legge 1997 n. 60, rinvio a 093G0067 art 4500; certo_vigente -/
theorem r_R00818 : esitoAl ⟨0, [⟨4500, 20010330, []⟩]⟩ ⟨0, 4500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00819: Marche legge 1988 n. 19, rinvio a 065U0342 art 1800; certo_vigente -/
theorem r_R00819 : esitoAl ⟨0, [⟨1800, 20080806, []⟩]⟩ ⟨0, 1800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00820: Marche legge 1988 n. 19, rinvio a 065U0342 art 900; certo_vigente -/
theorem r_R00820 : esitoAl ⟨0, [⟨900, 20080806, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00821: Marche legge 1984 n. 20, rinvio a 006G0184 art 8400; certo_vigente -/
theorem r_R00821 : esitoAl ⟨0, [⟨8400, 20160418, []⟩]⟩ ⟨0, 8400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00822: Marche legge 1973 n. 5, rinvio a 023U2440 art 3600; certo_vigente -/
theorem r_R00822 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00823: Marche legge 1973 n. 5, rinvio a 023U2440 art 3600; certo_vigente -/
theorem r_R00823 : esitoAl ⟨0, [⟨3600, 20160512, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00825: Molise legge 2014 n. 11, rinvio a 001G0429 art 2500; certo_vigente -/
theorem r_R00825 : esitoAl ⟨0, [⟨2500, 20161125, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00826: Molise legge 2013 n. 10, rinvio a 006G0184 art 3300; certo_vigente -/
theorem r_R00826 : esitoAl ⟨0, [⟨3300, 20160418, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00827: Molise legge 2012 n. 2, rinvio a 006G0184 art 12200; certo_vigente -/
theorem r_R00827 : esitoAl ⟨0, [⟨12200, 20160418, []⟩]⟩ ⟨0, 12200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00828: Molise legge 2012 n. 2, rinvio a 006G0184 art 12200; certo_vigente -/
theorem r_R00828 : esitoAl ⟨0, [⟨12200, 20160418, []⟩]⟩ ⟨0, 12200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00829: Molise legge 2010 n. 13, rinvio a 095G0612 art 200; certo_vigente -/
theorem r_R00829 : esitoAl ⟨0, [⟨200, 0, [(4200, 20120807)]⟩]⟩ ⟨0, 200, 4200, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00831: Molise legge 2009 n. 1, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R00831 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00832: Molise legge 2009 n. 1, rinvio a 006G0184 art 13200; certo_vigente -/
theorem r_R00832 : esitoAl ⟨0, [⟨13200, 20160418, []⟩]⟩ ⟨0, 13200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00839: Molise legge 2005 n. 38, rinvio a 095G0246 art 800; certo_vigente -/
theorem r_R00839 : esitoAl ⟨0, [⟨800, 20180223, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00840: Molise legge 2003 n. 25, rinvio a 097G0043 art 600; certo_vigente -/
theorem r_R00840 : esitoAl ⟨0, [⟨600, 20060403, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00841: Molise legge 2003 n. 25, rinvio a 097G0043 art 1700; certo_vigente -/
theorem r_R00841 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00842: Molise legge 2003 n. 25, rinvio a 097G0043 art 2200; certo_vigente -/
theorem r_R00842 : esitoAl ⟨0, [⟨2200, 20060403, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00843: Molise legge 2003 n. 25, rinvio a 097G0043 art 2000; certo_vigente -/
theorem r_R00843 : esitoAl ⟨0, [⟨2000, 20060403, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00844: Molise legge 2003 n. 25, rinvio a 097G0043 art 2100; certo_vigente -/
theorem r_R00844 : esitoAl ⟨0, [⟨2100, 20060403, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00845: Molise legge 2003 n. 25, rinvio a 097G0043 art 1300; certo_vigente -/
theorem r_R00845 : esitoAl ⟨0, [⟨1300, 20060403, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00846: Molise legge 2003 n. 25, rinvio a 097G0043 art 1300; certo_vigente -/
theorem r_R00846 : esitoAl ⟨0, [⟨1300, 20060403, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00847: Molise legge 2003 n. 25, rinvio a 097G0043 art 1300; certo_vigente -/
theorem r_R00847 : esitoAl ⟨0, [⟨1300, 20060403, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00848: Molise legge 2003 n. 25, rinvio a 097G0043 art 2300; certo_vigente -/
theorem r_R00848 : esitoAl ⟨0, [⟨2300, 20060403, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00849: Molise legge 2003 n. 25, rinvio a 097G0043 art 2700; certo_vigente -/
theorem r_R00849 : esitoAl ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00850: Molise legge 2003 n. 25, rinvio a 097G0043 art 2700; certo_vigente -/
theorem r_R00850 : esitoAl ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00851: Molise legge 2003 n. 25, rinvio a 097G0043 art 2700; certo_vigente -/
theorem r_R00851 : esitoAl ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00852: Molise legge 2003 n. 25, rinvio a 097G0043 art 2700; certo_vigente -/
theorem r_R00852 : esitoAl ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00853: Molise legge 2003 n. 25, rinvio a 097G0043 art 2800; certo_vigente -/
theorem r_R00853 : esitoAl ⟨0, [⟨2800, 20060403, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00854: Molise legge 2003 n. 25, rinvio a 097G0043 art 1700; certo_vigente -/
theorem r_R00854 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00855: Molise legge 2003 n. 25, rinvio a 097G0043 art 1700; certo_vigente -/
theorem r_R00855 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00856: Molise legge 2003 n. 25, rinvio a 097G0043 art 1700; certo_vigente -/
theorem r_R00856 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00857: Molise legge 2003 n. 15, rinvio a 001G0049 art 5100; certo_vigente -/
theorem r_R00857 : esitoAl ⟨0, [⟨5100, 20050307, []⟩]⟩ ⟨0, 5100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00858: Molise legge 2002 n. 31, rinvio a 093G0020 art 800; certo_vigente -/
theorem r_R00858 : esitoAl ⟨0, [⟨800, 20050819, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00859: Molise legge 2002 n. 4, rinvio a 000G0119 art 3200; certo_vigente -/
theorem r_R00859 : esitoAl ⟨0, [⟨3200, 20140810, []⟩]⟩ ⟨0, 3200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00860: Molise legge 2002 n. 4, rinvio a 000G0119 art 1000; certo_vigente -/
theorem r_R00860 : esitoAl ⟨0, [⟨1000, 20140810, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00861: Molise legge 2002 n. 4, rinvio a 097G0314 art 700; certo_vigente -/
theorem r_R00861 : esitoAl ⟨0, [⟨700, 20241230, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00862: Molise legge 2002 n. 1, rinvio a 000G0119 art 800; certo_vigente -/
theorem r_R00862 : esitoAl ⟨0, [⟨800, 20140810, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00863: Molise legge 2001 n. 6, rinvio a 097G0509 art 1200; certo_vigente -/
theorem r_R00863 : esitoAl ⟨0, [⟨1200, 20150914, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00864: Molise legge 2001 n. 6, rinvio a 097G0509 art 1000; certo_vigente -/
theorem r_R00864 : esitoAl ⟨0, [⟨1000, 20150914, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00865: Molise legge 2001 n. 6, rinvio a 097G0509 art 1200; certo_vigente -/
theorem r_R00865 : esitoAl ⟨0, [⟨1200, 20150914, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00866: Molise legge 2001 n. 6, rinvio a 097G0509 art 1200; certo_vigente -/
theorem r_R00866 : esitoAl ⟨0, [⟨1200, 20150914, []⟩]⟩ ⟨0, 1200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00867: Molise legge 2000 n. 27, rinvio a 098G0173 art 400; certo_vigente -/
theorem r_R00867 : esitoAl ⟨0, [⟨400, 20251127, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00868: Molise legge 2000 n. 27, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00868 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00869: Molise legge 2000 n. 27, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00869 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00870: Molise legge 2000 n. 10, rinvio a 098G0159 art 10800; certo_vigente -/
theorem r_R00870 : esitoAl ⟨0, [⟨10800, 20180102, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00871: Molise legge 1999 n. 34, rinvio a 098G0159 art 14800; certo_vigente -/
theorem r_R00871 : esitoAl ⟨0, [⟨14800, 20040122, []⟩]⟩ ⟨0, 14800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00872: Molise legge 1999 n. 34, rinvio a 072U0003 art 900; certo_vigente -/
theorem r_R00872 : esitoAl ⟨0, [⟨900, 20040122, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00873: Molise legge 1999 n. 34, rinvio a 098G0159 art 15400; certo_vigente -/
theorem r_R00873 : esitoAl ⟨0, [⟨15400, 20060324, []⟩]⟩ ⟨0, 15400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00874: Molise legge 1999 n. 27, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00874 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00875: Molise legge 1999 n. 27, rinvio a 097G0508 art 1100; certo_vigente -/
theorem r_R00875 : esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00876: Molise legge 1999 n. 27, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00876 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00877: Molise legge 1999 n. 27, rinvio a 097G0508 art 300; certo_vigente -/
theorem r_R00877 : esitoAl ⟨0, [⟨300, 20150914, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00878: Molise legge 1999 n. 27, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00878 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00879: Molise legge 1999 n. 27, rinvio a 097G0508 art 600; certo_vigente -/
theorem r_R00879 : esitoAl ⟨0, [⟨600, 20150914, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00880: Molise legge 1999 n. 27, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R00880 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00881: Molise legge 1999 n. 27, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R00881 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00882: Molise legge 1999 n. 27, rinvio a 097G0508 art 1100; certo_vigente -/
theorem r_R00882 : esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00883: Molise legge 1999 n. 27, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R00883 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00884: Molise legge 1999 n. 27, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00884 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00885: Molise legge 1999 n. 27, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00885 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00886: Molise legge 1999 n. 27, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00886 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00887: Molise legge 1999 n. 27, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00887 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00888: Molise legge 1999 n. 27, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R00888 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00890: Molise legge 1997 n. 7, rinvio a 093G0067 art 5700; certo_vigente -/
theorem r_R00890 : esitoAl ⟨0, [⟨5700, 20010330, []⟩]⟩ ⟨0, 5700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00891: Molise legge 1997 n. 2, rinvio a 093G0067 art 700; certo_vigente -/
theorem r_R00891 : esitoAl ⟨0, [⟨700, 20010330, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00892: Molise legge 1997 n. 2, rinvio a 093G0067 art 300; certo_vigente -/
theorem r_R00892 : esitoAl ⟨0, [⟨300, 20010330, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00893: Molise legge 1996 n. 32, rinvio a 095G0146 art 900; certo_vigente -/
theorem r_R00893 : esitoAl ⟨0, [⟨900, 20050906, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00894: Molise legge 1996 n. 32, rinvio a 091G0431 art 400; certo_vigente -/
theorem r_R00894 : esitoAl ⟨0, [⟨400, 20110523, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00895: Molise legge 1996 n. 31, rinvio a 093G0020 art 800; certo_vigente -/
theorem r_R00895 : esitoAl ⟨0, [⟨800, 20050819, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00896: Molise legge 1996 n. 31, rinvio a 093G0020 art 400; certo_vigente -/
theorem r_R00896 : esitoAl ⟨0, [⟨400, 20050819, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00897: Molise legge 1996 n. 31, rinvio a 093G0020 art 900; certo_vigente -/
theorem r_R00897 : esitoAl ⟨0, [⟨900, 20050819, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00898: Molise legge 1994 n. 16, rinvio a 077U0616 art 8200; certo_vigente -/
theorem r_R00898 : esitoAl ⟨0, [⟨8200, 20080326, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00899: Molise legge 1994 n. 16, rinvio a 077U0616 art 8200; certo_vigente -/
theorem r_R00899 : esitoAl ⟨0, [⟨8200, 20080326, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00900: Molise legge 1994 n. 10, rinvio a 093G0067 art 800; certo_vigente -/
theorem r_R00900 : esitoAl ⟨0, [⟨800, 20010330, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00902: Molise legge 1988 n. 24, rinvio a 087U0268 art 800; certo_vigente -/
theorem r_R00902 : esitoAl ⟨0, [⟨800, 20120404, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00903: Molise legge 1988 n. 20, rinvio a 080U0382 art 8000; certo_vigente -/
theorem r_R00903 : esitoAl ⟨0, [⟨8000, 19891130, []⟩]⟩ ⟨0, 8000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00905: Molise legge 1980 n. 37, rinvio a 063U1409 art 3000; certo_vigente -/
theorem r_R00905 : esitoAl ⟨0, [⟨3000, 19991029, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00906: Molise legge 1979 n. 19, rinvio a 023U0422 art 1900; certo_vigente -/
theorem r_R00906 : esitoAl ⟨0, [⟨1900, 19991221, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00907: Molise legge 1979 n. 19, rinvio a 021U1688 art 100; certo_vigente -/
theorem r_R00907 : esitoAl ⟨0, [⟨100, 20080806, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00908: Molise legge 1979 n. 19, rinvio a 021U1688 art 100; certo_vigente -/
theorem r_R00908 : esitoAl ⟨0, [⟨100, 20080806, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00909: Piemonte legge 2014 n. 19, rinvio a 006G0184 art 3000; certo_vigente -/
theorem r_R00909 : esitoAl ⟨0, [⟨3000, 20160418, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00910: Piemonte legge 2012 n. 4, rinvio a 003G0218 art 2000; certo_vigente -/
theorem r_R00910 : esitoAl ⟨0, [⟨2000, 20180810, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00911: Piemonte legge 2009 n. 25, rinvio a 005G0206 art 4600; certo_vigente -/
theorem r_R00911 : esitoAl ⟨0, [⟨4600, 20211108, []⟩]⟩ ⟨0, 4600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00912: Piemonte legge 2008 n. 2, rinvio a 005G0200 art 5000; certo_vigente -/
theorem r_R00912 : esitoAl ⟨0, [⟨5000, 20120806, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00913: Piemonte legge 2007 n. 9, rinvio a 000G0304 art 11300; certo_vigente -/
theorem r_R00913 : esitoAl ⟨0, [⟨11300, 20221223, []⟩]⟩ ⟨0, 11300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00914: Piemonte legge 2005 n. 17, rinvio a 004G0051 art 2200; certo_vigente -/
theorem r_R00914 : esitoAl ⟨0, [⟨2200, 20161114, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00915: Piemonte legge 2003 n. 6, rinvio a 099G0224 art 100; certo_vigente -/
theorem r_R00915 : esitoAl ⟨0, [⟨100, 20060403, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00916: Piemonte legge 2002 n. 20, rinvio a 099G0224 art 2300; certo_vigente -/
theorem r_R00916 : esitoAl ⟨0, [⟨2300, 20060403, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00917: Piemonte legge 2001 n. 33, rinvio a 13G00138 art 300; certo_vigente -/
theorem r_R00917 : esitoAl ⟨0, [⟨300, 0, [(300, 20231213)]⟩]⟩ ⟨0, 300, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00918: Piemonte legge 2000 n. 44, rinvio a 098G0500 art 600; certo_vigente -/
theorem r_R00918 : esitoAl ⟨0, [⟨600, 20100907, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00919: Piemonte legge 2000 n. 44, rinvio a 099G0224 art 4000; certo_vigente -/
theorem r_R00919 : esitoAl ⟨0, [⟨4000, 20060403, []⟩]⟩ ⟨0, 4000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00920: Piemonte legge 2000 n. 4, rinvio a 098G0173 art 600; certo_vigente -/
theorem r_R00920 : esitoAl ⟨0, [⟨600, 20251127, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00921: Piemonte legge 2000 n. 1, rinvio a 095G0172 art 2400; certo_vigente -/
theorem r_R00921 : esitoAl ⟨0, [⟨2400, 20060412, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00922: Piemonte legge 1996 n. 34, rinvio a 093G0067 art 2500; certo_vigente -/
theorem r_R00922 : esitoAl ⟨0, [⟨2500, 20010330, []⟩]⟩ ⟨0, 2500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00923: Piemonte legge 1996 n. 22, rinvio a 001G0074 art 200; certo_vigente -/
theorem r_R00923 : esitoAl ⟨0, [⟨200, 20230223, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00924: Piemonte legge 1996 n. 22, rinvio a 099G0224 art 4400; certo_vigente -/
theorem r_R00924 : esitoAl ⟨0, [⟨4400, 20060403, []⟩]⟩ ⟨0, 4400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00925: Piemonte legge 1994 n. 43, rinvio a 093G0067 art 700; certo_vigente -/
theorem r_R00925 : esitoAl ⟨0, [⟨700, 20010330, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00926: Piemonte legge 1993 n. 45, rinvio a 093G0067 art 500; certo_vigente -/
theorem r_R00926 : esitoAl ⟨0, [⟨500, 20010330, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00927: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 400; certo_vigente -/
theorem r_R00927 : esitoAl ⟨0, [⟨400, 19990817, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00928: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 1700; certo_vigente -/
theorem r_R00928 : esitoAl ⟨0, [⟨1700, 19990817, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00929: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 1500; certo_vigente -/
theorem r_R00929 : esitoAl ⟨0, [⟨1500, 19990817, []⟩]⟩ ⟨0, 1500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00930: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 900; certo_vigente -/
theorem r_R00930 : esitoAl ⟨0, [⟨900, 19990817, []⟩]⟩ ⟨0, 900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00931: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 400; certo_vigente -/
theorem r_R00931 : esitoAl ⟨0, [⟨400, 19990817, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00932: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 1000; certo_vigente -/
theorem r_R00932 : esitoAl ⟨0, [⟨1000, 19990817, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00933: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 1900; certo_vigente -/
theorem r_R00933 : esitoAl ⟨0, [⟨1900, 19990817, []⟩]⟩ ⟨0, 1900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00934: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 1700; certo_vigente -/
theorem r_R00934 : esitoAl ⟨0, [⟨1700, 19990817, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00935: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 1800; certo_vigente -/
theorem r_R00935 : esitoAl ⟨0, [⟨1800, 19990817, []⟩]⟩ ⟨0, 1800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00936: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 600; certo_vigente -/
theorem r_R00936 : esitoAl ⟨0, [⟨600, 19990817, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00937: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 2100; certo_vigente -/
theorem r_R00937 : esitoAl ⟨0, [⟨2100, 19990817, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00938: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 2100; certo_vigente -/
theorem r_R00938 : esitoAl ⟨0, [⟨2100, 19990817, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00939: Piemonte legge 1992 n. 32, rinvio a 088G0228 art 2100; certo_vigente -/
theorem r_R00939 : esitoAl ⟨0, [⟨2100, 19990817, []⟩]⟩ ⟨0, 2100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00940: Piemonte legge 1989 n. 20, rinvio a 040U1357 art 2300; certo_vigente -/
theorem r_R00940 : esitoAl ⟨0, [⟨2300, 20250407, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00941: Piemonte legge 1987 n. 55, rinvio a 064U0185 art 9600; certo_vigente -/
theorem r_R00941 : esitoAl ⟨0, [⟨9600, 19950317, []⟩]⟩ ⟨0, 9600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00942: Piemonte legge 1980 n. 50, rinvio a 077U0616 art 8200; certo_vigente -/
theorem r_R00942 : esitoAl ⟨0, [⟨8200, 20080326, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00943: Piemonte legge 1980 n. 50, rinvio a 077U0616 art 8200; certo_vigente -/
theorem r_R00943 : esitoAl ⟨0, [⟨8200, 20080326, []⟩]⟩ ⟨0, 8200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00944: Piemonte legge 1978 n. 63, rinvio a 005G0221 art 5000; certo_vigente -/
theorem r_R00944 : esitoAl ⟨0, [⟨5000, 20210202, []⟩]⟩ ⟨0, 5000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00946: Puglia legge 2017 n. 4, rinvio a 005G0221 art 100; certo_vigente -/
theorem r_R00946 : esitoAl ⟨0, [⟨100, 20210202, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00947: Puglia legge 2015 n. 17, rinvio a 097G0099 art 2000; certo_vigente -/
theorem r_R00947 : esitoAl ⟨0, [⟨2000, 20251110, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00948: Puglia legge 2015 n. 17, rinvio a 006G0184 art 15300; certo_vigente -/
theorem r_R00948 : esitoAl ⟨0, [⟨15300, 20160418, []⟩]⟩ ⟨0, 15300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00951: Puglia legge 2012 n. 40, rinvio a 001G0271 art 200; certo_vigente -/
theorem r_R00951 : esitoAl ⟨0, [⟨200, 20180403, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00952: Puglia legge 2011 n. 9, rinvio a 006G0171 art 14800; certo_vigente -/
theorem r_R00952 : esitoAl ⟨0, [⟨14800, 20111229, []⟩]⟩ ⟨0, 14800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00953: Puglia legge 2009 n. 28, rinvio a 002G0107 art 300; certo_vigente -/
theorem r_R00953 : esitoAl ⟨0, [⟨300, 20170306, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00954: Puglia legge 2008 n. 6, rinvio a 099G0406 art 1800; certo_vigente -/
theorem r_R00954 : esitoAl ⟨0, [⟨1800, 20150626, []⟩]⟩ ⟨0, 1800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00955: Puglia legge 2008 n. 6, rinvio a 098G0500 art 200; certo_vigente -/
theorem r_R00955 : esitoAl ⟨0, [⟨200, 20100907, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00956: Puglia legge 2008 n. 8, rinvio a 004G0051 art 2200; certo_vigente -/
theorem r_R00956 : esitoAl ⟨0, [⟨2200, 20161114, []⟩]⟩ ⟨0, 2200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00957: Puglia legge 2007 n. 40, rinvio a 099G0363 art 600; certo_vigente -/
theorem r_R00957 : esitoAl ⟨0, [⟨600, 0, [(300, 20091027)]⟩]⟩ ⟨0, 600, 300, 20261208⟩ = .commaGiaAbrogato := by decide +kernel

/-- R00958: Puglia legge 2006 n. 22, rinvio a 098G0500 art 200; certo_vigente -/
theorem r_R00958 : esitoAl ⟨0, [⟨200, 20100907, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00959: Puglia legge 2004 n. 2, rinvio a 003G0205 art 2000; certo_vigente -/
theorem r_R00959 : esitoAl ⟨0, [⟨2000, 20150715, []⟩]⟩ ⟨0, 2000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00960: Puglia legge 2001 n. 31, rinvio a 055U0854 art 2400; certo_vigente -/
theorem r_R00960 : esitoAl ⟨0, [⟨2400, 20080806, []⟩]⟩ ⟨0, 2400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00961: Puglia legge 2001 n. 31, rinvio a 055U0854 art 2300; certo_vigente -/
theorem r_R00961 : esitoAl ⟨0, [⟨2300, 20080806, []⟩]⟩ ⟨0, 2300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00962: Puglia legge 2001 n. 6, rinvio a 097G0043 art 3000; certo_vigente -/
theorem r_R00962 : esitoAl ⟨0, [⟨3000, 20060403, []⟩]⟩ ⟨0, 3000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00963: Puglia legge 2000 n. 13, rinvio a 098G0173 art 400; certo_vigente -/
theorem r_R00963 : esitoAl ⟨0, [⟨400, 20251127, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00964: Puglia legge 2000 n. 13, rinvio a 098G0173 art 500; certo_vigente -/
theorem r_R00964 : esitoAl ⟨0, [⟨500, 20251127, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00965: Puglia legge 2000 n. 13, rinvio a 098G0173 art 600; certo_vigente -/
theorem r_R00965 : esitoAl ⟨0, [⟨600, 20251127, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00966: Puglia legge 2000 n. 13, rinvio a 098G0500 art 100; certo_vigente -/
theorem r_R00966 : esitoAl ⟨0, [⟨100, 20100907, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00967: Puglia legge 2000 n. 13, rinvio a 098G0500 art 600; certo_vigente -/
theorem r_R00967 : esitoAl ⟨0, [⟨600, 20100907, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00968: Puglia legge 2000 n. 14, rinvio a 098G0500 art 500; certo_vigente -/
theorem r_R00968 : esitoAl ⟨0, [⟨500, 20100907, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00970: Puglia legge 1996 n. 30, rinvio a 093G0067 art 100; certo_vigente -/
theorem r_R00970 : esitoAl ⟨0, [⟨100, 20010330, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R00972: Puglia legge 1985 n. 51, rinvio a 084U0887 art 1600; certo_vigente -/
theorem r_R00972 : esitoAl ⟨0, [⟨1600, 19851023, []⟩]⟩ ⟨0, 1600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01209: Valle d'Aosta legge 2014 n. 13, rinvio a 010G0226 art 17600; certo_vigente -/
theorem r_R01209 : esitoAl ⟨0, [⟨17600, 20160418, []⟩]⟩ ⟨0, 17600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01210: Valle d'Aosta legge 2014 n. 13, rinvio a 010G0226 art 17600; certo_vigente -/
theorem r_R01210 : esitoAl ⟨0, [⟨17600, 20160418, []⟩]⟩ ⟨0, 17600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01211: Valle d'Aosta legge 2014 n. 13, rinvio a 010G0226 art 17600; certo_vigente -/
theorem r_R01211 : esitoAl ⟨0, [⟨17600, 20160418, []⟩]⟩ ⟨0, 17600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01212: Valle d'Aosta legge 2013 n. 8, rinvio a 006G0184 art 3300; certo_vigente -/
theorem r_R01212 : esitoAl ⟨0, [⟨3300, 20160418, []⟩]⟩ ⟨0, 3300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01213: Valle d'Aosta legge 2011 n. 36, rinvio a 006G0184 art 12500; certo_vigente -/
theorem r_R01213 : esitoAl ⟨0, [⟨12500, 20160418, []⟩]⟩ ⟨0, 12500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01214: Valle d'Aosta legge 2009 n. 47, rinvio a 003G0218 art 400; certo_vigente -/
theorem r_R01214 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01215: Valle d'Aosta legge 2006 n. 29, rinvio a 003G0218 art 400; certo_vigente -/
theorem r_R01215 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01216: Valle d'Aosta legge 2003 n. 2, rinvio a 003G0218 art 400; certo_vigente -/
theorem r_R01216 : esitoAl ⟨0, [⟨400, 20180810, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01217: Valle d'Aosta legge 2001 n. 26, rinvio a 005G0206 art 1300; certo_vigente -/
theorem r_R01217 : esitoAl ⟨0, [⟨1300, 20211108, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01218: Valle d'Aosta legge 2001 n. 8, rinvio a 095G0246 art 300; certo_vigente -/
theorem r_R01218 : esitoAl ⟨0, [⟨300, 20180223, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01219: Valle d'Aosta legge 2000 n. 19, rinvio a 094G0610 art 400; certo_vigente -/
theorem r_R01219 : esitoAl ⟨0, [⟨400, 20080409, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01220: Valle d'Aosta legge 1997 n. 27, rinvio a 063U1409 art 3600; certo_vigente -/
theorem r_R01220 : esitoAl ⟨0, [⟨3600, 19991029, []⟩]⟩ ⟨0, 3600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01221: Valle d'Aosta legge 1995 n. 33, rinvio a 093G0067 art 7100; certo_vigente -/
theorem r_R01221 : esitoAl ⟨0, [⟨7100, 20010330, []⟩]⟩ ⟨0, 7100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01222: Valle d'Aosta legge 1993 n. 68, rinvio a 094G0291 art 34800; certo_vigente -/
theorem r_R01222 : esitoAl ⟨0, [⟨34800, 20060203, []⟩]⟩ ⟨0, 34800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01223: Valle d'Aosta legge 1982 n. 70, rinvio a 064U0185 art 8900; certo_vigente -/
theorem r_R01223 : esitoAl ⟨0, [⟨8900, 19950317, []⟩]⟩ ⟨0, 8900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01224: Veneto legge 2015 n. 8, rinvio a 006G0184 art 300; certo_vigente -/
theorem r_R01224 : esitoAl ⟨0, [⟨300, 20160418, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01225: Veneto legge 2015 n. 6, rinvio a 006G0184 art 5900; certo_vigente -/
theorem r_R01225 : esitoAl ⟨0, [⟨5900, 20160418, []⟩]⟩ ⟨0, 5900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01226: Veneto legge 2013 n. 20, rinvio a 095G0234 art 1006; certo_vigente -/
theorem r_R01226 : esitoAl ⟨0, [⟨1006, 20200731, []⟩]⟩ ⟨0, 1006, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01227: Veneto legge 2013 n. 14, rinvio a 006G0176 art 100; certo_vigente -/
theorem r_R01227 : esitoAl ⟨0, [⟨100, 20170703, []⟩]⟩ ⟨0, 100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01229: Veneto legge 2013 n. 2, rinvio a 025U0653 art 200; certo_vigente -/
theorem r_R01229 : esitoAl ⟨0, [⟨200, 20250407, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01230: Veneto legge 2011 n. 17, rinvio a 010G0089 art 26100; certo_vigente -/
theorem r_R01230 : esitoAl ⟨0, [⟨26100, 20120224, []⟩]⟩ ⟨0, 26100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01231: Veneto legge 2010 n. 11, rinvio a 003G0218 art 300; certo_vigente -/
theorem r_R01231 : esitoAl ⟨0, [⟨300, 20180810, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01232: Veneto legge 2010 n. 11, rinvio a 006G0184 art 16500; certo_vigente -/
theorem r_R01232 : esitoAl ⟨0, [⟨16500, 20160418, []⟩]⟩ ⟨0, 16500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01233: Veneto legge 2009 n. 3, rinvio a 097G0508 art 600; certo_vigente -/
theorem r_R01233 : esitoAl ⟨0, [⟨600, 20150914, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01234: Veneto legge 2009 n. 3, rinvio a 097G0508 art 600; certo_vigente -/
theorem r_R01234 : esitoAl ⟨0, [⟨600, 20150914, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01235: Veneto legge 2009 n. 3, rinvio a 003G0297 art 4900; certo_vigente -/
theorem r_R01235 : esitoAl ⟨0, [⟨4900, 20110914, []⟩]⟩ ⟨0, 4900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01236: Veneto legge 2009 n. 3, rinvio a 003G0297 art 4900; certo_vigente -/
theorem r_R01236 : esitoAl ⟨0, [⟨4900, 20110914, []⟩]⟩ ⟨0, 4900, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01237: Veneto legge 2005 n. 5, rinvio a 000G0311 art 200; certo_vigente -/
theorem r_R01237 : esitoAl ⟨0, [⟨200, 20161212, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01238: Veneto legge 2004 n. 1, rinvio a 097G0043 art 1700; certo_vigente -/
theorem r_R01238 : esitoAl ⟨0, [⟨1700, 20060403, []⟩]⟩ ⟨0, 1700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01239: Veneto legge 2003 n. 40, rinvio a 001G0272 art 2600; certo_vigente -/
theorem r_R01239 : esitoAl ⟨0, [⟨2600, 20050527, []⟩]⟩ ⟨0, 2600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01240: Veneto legge 2003 n. 40, rinvio a 001G0272 art 2800; certo_vigente -/
theorem r_R01240 : esitoAl ⟨0, [⟨2800, 20050527, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01241: Veneto legge 2003 n. 40, rinvio a 001G0272 art 2800; certo_vigente -/
theorem r_R01241 : esitoAl ⟨0, [⟨2800, 20050527, []⟩]⟩ ⟨0, 2800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01242: Veneto legge 2002 n. 33, rinvio a 091G0431 art 400; certo_vigente -/
theorem r_R01242 : esitoAl ⟨0, [⟨400, 20110523, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01243: Veneto legge 2001 n. 31, rinvio a 099G0244 art 302; certo_vigente -/
theorem r_R01243 : esitoAl ⟨0, [⟨302, 20180521, []⟩]⟩ ⟨0, 302, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01244: Veneto legge 2001 n. 31, rinvio a 099G0244 art 500; certo_vigente -/
theorem r_R01244 : esitoAl ⟨0, [⟨500, 20180521, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01245: Veneto legge 2001 n. 31, rinvio a 099G0244 art 500; certo_vigente -/
theorem r_R01245 : esitoAl ⟨0, [⟨500, 20180521, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01246: Veneto legge 2001 n. 31, rinvio a 099G0244 art 500; certo_vigente -/
theorem r_R01246 : esitoAl ⟨0, [⟨500, 20180521, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01247: Veneto legge 2001 n. 31, rinvio a 099G0244 art 500; certo_vigente -/
theorem r_R01247 : esitoAl ⟨0, [⟨500, 20180521, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01248: Veneto legge 2001 n. 11, rinvio a 099G0406 art 1300; certo_vigente -/
theorem r_R01248 : esitoAl ⟨0, [⟨1300, 20150626, []⟩]⟩ ⟨0, 1300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01249: Veneto legge 2001 n. 11, rinvio a 099G0406 art 500; certo_vigente -/
theorem r_R01249 : esitoAl ⟨0, [⟨500, 20150626, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01250: Veneto legge 2001 n. 11, rinvio a 099G0406 art 800; certo_vigente -/
theorem r_R01250 : esitoAl ⟨0, [⟨800, 20150626, []⟩]⟩ ⟨0, 800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01251: Veneto legge 2001 n. 11, rinvio a 098G0159 art 10800; certo_vigente -/
theorem r_R01251 : esitoAl ⟨0, [⟨10800, 20180102, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01252: Veneto legge 2001 n. 11, rinvio a 098G0159 art 10800; certo_vigente -/
theorem r_R01252 : esitoAl ⟨0, [⟨10800, 20180102, []⟩]⟩ ⟨0, 10800, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01253: Veneto legge 2001 n. 11, rinvio a 098G0159 art 15000; certo_vigente -/
theorem r_R01253 : esitoAl ⟨0, [⟨15000, 20040122, []⟩]⟩ ⟨0, 15000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01254: Veneto legge 2001 n. 11, rinvio a 098G0159 art 15500; certo_vigente -/
theorem r_R01254 : esitoAl ⟨0, [⟨15500, 20060324, []⟩]⟩ ⟨0, 15500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01255: Veneto legge 2001 n. 11, rinvio a 098G0159 art 15000; certo_vigente -/
theorem r_R01255 : esitoAl ⟨0, [⟨15000, 20040122, []⟩]⟩ ⟨0, 15000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01256: Veneto legge 2001 n. 11, rinvio a 098G0159 art 15000; certo_vigente -/
theorem r_R01256 : esitoAl ⟨0, [⟨15000, 20040122, []⟩]⟩ ⟨0, 15000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01257: Veneto legge 2001 n. 5, rinvio a 099G0244 art 500; certo_vigente -/
theorem r_R01257 : esitoAl ⟨0, [⟨500, 20180521, []⟩]⟩ ⟨0, 500, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01258: Veneto legge 2000 n. 16, rinvio a 042U0929 art 200; certo_vigente -/
theorem r_R01258 : esitoAl ⟨0, [⟨200, 20050210, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01259: Veneto legge 2000 n. 16, rinvio a 042U0929 art 200; certo_vigente -/
theorem r_R01259 : esitoAl ⟨0, [⟨200, 20050210, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01260: Veneto legge 2000 n. 5, rinvio a 098G0159 art 15200; certo_vigente -/
theorem r_R01260 : esitoAl ⟨0, [⟨15200, 20040122, []⟩]⟩ ⟨0, 15200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01261: Veneto legge 2000 n. 1, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R01261 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01262: Veneto legge 1999 n. 10, rinvio a 097G0043 art 2700; certo_vigente -/
theorem r_R01262 : esitoAl ⟨0, [⟨2700, 20060403, []⟩]⟩ ⟨0, 2700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01263: Veneto legge 1998 n. 31, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R01263 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01264: Veneto legge 1998 n. 31, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R01264 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01265: Veneto legge 1998 n. 31, rinvio a 097G0508 art 300; certo_vigente -/
theorem r_R01265 : esitoAl ⟨0, [⟨300, 20150914, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01266: Veneto legge 1998 n. 31, rinvio a 097G0508 art 300; certo_vigente -/
theorem r_R01266 : esitoAl ⟨0, [⟨300, 20150914, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01267: Veneto legge 1998 n. 31, rinvio a 097G0508 art 300; certo_vigente -/
theorem r_R01267 : esitoAl ⟨0, [⟨300, 20150914, []⟩]⟩ ⟨0, 300, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01268: Veneto legge 1998 n. 31, rinvio a 097G0508 art 1000; certo_vigente -/
theorem r_R01268 : esitoAl ⟨0, [⟨1000, 20150914, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01269: Veneto legge 1998 n. 31, rinvio a 097G0508 art 1000; certo_vigente -/
theorem r_R01269 : esitoAl ⟨0, [⟨1000, 20150914, []⟩]⟩ ⟨0, 1000, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01270: Veneto legge 1998 n. 31, rinvio a 097G0508 art 1100; certo_vigente -/
theorem r_R01270 : esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01271: Veneto legge 1998 n. 31, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R01271 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01272: Veneto legge 1998 n. 31, rinvio a 097G0508 art 1100; certo_vigente -/
theorem r_R01272 : esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01273: Veneto legge 1998 n. 31, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R01273 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01274: Veneto legge 1998 n. 31, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R01274 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01275: Veneto legge 1998 n. 31, rinvio a 097G0508 art 200; certo_vigente -/
theorem r_R01275 : esitoAl ⟨0, [⟨200, 20150914, []⟩]⟩ ⟨0, 200, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01276: Veneto legge 1998 n. 31, rinvio a 097G0508 art 1100; certo_vigente -/
theorem r_R01276 : esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01277: Veneto legge 1998 n. 31, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R01277 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01278: Veneto legge 1998 n. 31, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R01278 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01279: Veneto legge 1998 n. 31, rinvio a 097G0508 art 600; certo_vigente -/
theorem r_R01279 : esitoAl ⟨0, [⟨600, 20150914, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01280: Veneto legge 1998 n. 31, rinvio a 097G0508 art 600; certo_vigente -/
theorem r_R01280 : esitoAl ⟨0, [⟨600, 20150914, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01281: Veneto legge 1998 n. 31, rinvio a 097G0508 art 600; certo_vigente -/
theorem r_R01281 : esitoAl ⟨0, [⟨600, 20150914, []⟩]⟩ ⟨0, 600, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01282: Veneto legge 1998 n. 31, rinvio a 097G0508 art 1100; certo_vigente -/
theorem r_R01282 : esitoAl ⟨0, [⟨1100, 20150914, []⟩]⟩ ⟨0, 1100, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01283: Veneto legge 1998 n. 31, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R01283 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01284: Veneto legge 1998 n. 31, rinvio a 097G0508 art 400; certo_vigente -/
theorem r_R01284 : esitoAl ⟨0, [⟨400, 20150914, []⟩]⟩ ⟨0, 400, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

/-- R01285: Veneto legge 1998 n. 31, rinvio a 097G0508 art 700; certo_vigente -/
theorem r_R01285 : esitoAl ⟨0, [⟨700, 20150914, []⟩]⟩ ⟨0, 700, 0, 20261208⟩ = .articoloGiaAbrogato := by decide +kernel

end Dvns.Reperti
