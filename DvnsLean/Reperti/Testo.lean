import DvnsLean.Storico
import DvnsLean.Testo
set_option maxRecDepth 100000
namespace Dvns.Reperti
open Dvns Dvns.Testo

/-- E00773: legge 1988-07-26 n. 291, art_1__para_1: termine gia' scaduto alla pubblicazione -/
theorem r_E00773 : scadutoAllaPubblicazione 19880630 19880727 = true := by decide +kernel

/-- E00774: decreto 2006-02-07 n. 112, art_3__para_3: termine gia' scaduto alla pubblicazione -/
theorem r_E00774 : scadutoAllaPubblicazione 20060228 20060322 = true := by decide +kernel

/-- E00775: decreto 1992-09-01 n. 465, art_2__para_1: termine gia' scaduto alla pubblicazione -/
theorem r_E00775 : scadutoAllaPubblicazione 19921020 19921201 = true := by decide +kernel

/-- E00776: decreto-legge 1994-09-23 n. 547, art_3__para_3: termine gia' scaduto alla pubblicazione -/
theorem r_E00776 : scadutoAllaPubblicazione 19940630 19940924 = true := by decide +kernel

/-- E00777: decreto-legge 1990-04-27 n. 90, art_13__para_5: termine gia' scaduto alla pubblicazione -/
theorem r_E00777 : scadutoAllaPubblicazione 19900228 19900430 = true := by decide +kernel

/-- E00778: legge 1951-10-13 n. 1086, None: termine gia' scaduto alla pubblicazione -/
theorem r_E00778 : scadutoAllaPubblicazione 19511010 19511022 = true := by decide +kernel

/-- E00779: decreto-legge 1977-07-01 n. 351, None: termine gia' scaduto alla pubblicazione -/
theorem r_E00779 : scadutoAllaPubblicazione 19770630 19770702 = true := by decide +kernel

/-- E00780: decreto del presidente del consiglio dei ministri 1992-06-05 n. 473, art_3__para_1: termine gia' scaduto alla pubblicazione -/
theorem r_E00780 : scadutoAllaPubblicazione 19920930 19921205 = true := by decide +kernel

/-- E00781: decreto-legge 1995-02-08 n. 32, art_9__para_1: termine gia' scaduto alla pubblicazione -/
theorem r_E00781 : scadutoAllaPubblicazione 19940731 19950209 = true := by decide +kernel

/-- E00782: decreto-legge 1995-02-08 n. 32, art_10__para_4: termine gia' scaduto alla pubblicazione -/
theorem r_E00782 : scadutoAllaPubblicazione 19941231 19950209 = true := by decide +kernel

/-- E00785: decreto 1987-07-20 n. 345, None: termine gia' scaduto alla pubblicazione -/
theorem r_E00785 : scadutoAllaPubblicazione 19870730 19870824 = true := by decide +kernel

/-- E00786: decreto legislativo 2019-05-14 n. 57, art_48__para_2: termine gia' scaduto alla pubblicazione -/
theorem r_E00786 : scadutoAllaPubblicazione 20190616 20190625 = true := by decide +kernel

/-- E00790: decreto del presidente del consiglio dei ministri 2020-12-30 n. 196, art_3__para_1: termine gia' scaduto alla pubblicazione -/
theorem r_E00790 : scadutoAllaPubblicazione 20210401 20211117 = true := by decide +kernel

/-- E00791: decreto 2019-11-12 n. 144, art_4__para_4: termine gia' scaduto alla pubblicazione -/
theorem r_E00791 : scadutoAllaPubblicazione 20191210 20191216 = true := by decide +kernel

/-- E00793: decreto legislativo 1993-12-07 n. 517, art_13__para_1: termine gia' scaduto alla pubblicazione -/
theorem r_E00793 : scadutoAllaPubblicazione 19930830 19931215 = true := by decide +kernel

/-- E00794: decreto-legge 1996-10-01 n. 510, art_4__para_27: termine gia' scaduto alla pubblicazione -/
theorem r_E00794 : scadutoAllaPubblicazione 19950915 19961002 = true := by decide +kernel

/-- E00797: legge 1994-01-05 n. 37, art_6__para_2: termine gia' scaduto alla pubblicazione -/
theorem r_E00797 : scadutoAllaPubblicazione 19931230 19940119 = true := by decide +kernel

/-- E00801: decreto del presidente della repubblica 1951-03-22 n. 172, None: parola ripetuta -/
theorem r_E00801 : 3 ∈ ripetute ["deviando", "a", "sud", "con", "con", "un", "angolo", "di"] := by decide +kernel

/-- E00803: regio decreto 1884-10-23 n. 2736, None: parola ripetuta -/
theorem r_E00803 : 3 ∈ ripetute ["sono", "determinati", "da", "una", "una", "pianta", "speciale", "che"] := by decide +kernel

/-- E00805: decreto del presidente della repubblica 1962-09-07 n. 1540, None: parola ripetuta -/
theorem r_E00805 : 3 ∈ ripetute ["traduttori", "ed", "interpreti", "di", "di", "ammissione", "col", "quali"] := by decide +kernel

/-- E00807: legge 1974-08-14 n. 346, None: parola ripetuta -/
theorem r_E00807 : 3 ∈ ripetute ["sono", "sostituite", "con", "le", "le", "parole", "pagata", "per"] := by decide +kernel

/-- E00810: decreto del presidente della repubblica 1952-10-26 n. 1951, None: parola ripetuta -/
theorem r_E00810 : 3 ∈ ripetute ["di", "gavorrano", "provincia", "di", "di", "grosseto"] := by decide +kernel

/-- E00812: decreto del presidente della repubblica 1961-09-13 n. 1145, None: parola ripetuta -/
theorem r_E00812 : 3 ∈ ripetute ["degli", "studi", "per", "la", "la", "laurea", "in", "matematica"] := by decide +kernel

/-- E00813: decreto del presidente della repubblica 1950-07-28 n. 709, art_1__para_709: parola ripetuta -/
theorem r_E00813 : 3 ∈ ripetute ["maiella", "nel", "comune", "di", "di", "sant'antonio", "abate", "napoli"] := by decide +kernel

/-- E00816: decreto del presidente della repubblica 1954-10-26 n. 1294, None: parola ripetuta -/
theorem r_E00816 : 3 ∈ ripetute ["ha", "sede", "presso", "la", "la", "clinica", "medica", "il"] := by decide +kernel

/-- E00821: decreto del presidente della repubblica 1966-01-27 n. 84, None: parola ripetuta -/
theorem r_E00821 : 3 ∈ ripetute ["dello", "statuto", "siciliano", "in", "in", "materia", "di", "credito"] := by decide +kernel

/-- E00823: decreto legislativo 2000-02-18 n. 47, art_4__para_3: parola ripetuta -/
theorem r_E00823 : 3 ∈ ripetute ["lire", "e'", "maggiorato", "per", "per", "un", "periodo", "transitorio"] := by decide +kernel

/-- E00825: legge 1965-07-21 n. 903, None: parola ripetuta -/
theorem r_E00825 : 3 ∈ ripetute ["al", "secondo", "comma", "una", "una", "percentuale", "non", "inferiore"] := by decide +kernel

/-- E00826: decreto del presidente della repubblica 1974-05-31 n. 416, None: parola ripetuta -/
theorem r_E00826 : 3 ∈ ripetute ["presidente", "in", "caso", "di", "di", "sua", "assenza", "o"] := by decide +kernel

/-- E00827: decreto del presidente della repubblica 1991-02-12 n. 171, art_2__para_1: parola ripetuta -/
theorem r_E00827 : 3 ∈ ripetute ["ivi", "compreso", "l'onere", "per", "per", "gli", "anni", "1988"] := by decide +kernel

/-- E00829: decreto del presidente della repubblica 1961-10-17 n. 1217, None: parola ripetuta -/
theorem r_E00829 : 3 ∈ ripetute ["di", "perfezionamento", "consistente", "in", "in", "contributo", "originale", "di"] := by decide +kernel

/-- E00830: decreto del presidente della repubblica 1952-12-18 n. 3631, None: parola ripetuta -/
theorem r_E00830 : 3 ∈ ripetute ["applicazione", "dell'articolo", "8", "della", "della", "legge", "21", "ottobre"] := by decide +kernel

/-- E00831: decreto legislativo 2006-04-05 n. 160, art_19__para_1: parola ripetuta -/
theorem r_E00831 : 3 ∈ ripetute ["delle", "stesse", "funzioni", "per", "per", "un", "periodo", "stabilito"] := by decide +kernel

/-- E00832: decreto del presidente della repubblica 1987-05-20 n. 270, art_68__para_3: parola ripetuta -/
theorem r_E00832 : 3 ∈ ripetute ["assicurare", "la", "presenza", "di", "di", "tutti", "i", "componenti"] := by decide +kernel

/-- E00835: decreto legislativo 1948-03-25 n. 195, None: parola ripetuta -/
theorem r_E00835 : 3 ∈ ripetute ["con", "decreto", "motivato", "il", "il", "rimborso", "anticipato", "dei"] := by decide +kernel

/-- E00836: decreto del presidente della repubblica 1962-10-27 n. 2056, None: parola ripetuta -/
theorem r_E00836 : 3 ∈ ripetute ["in", "congedo", "all'atto", "della", "della", "presentazione", "al", "sindaco"] := by decide +kernel

/-- E00840: decreto-legge 1995-10-02 n. 415, art_5__para_1: parola ripetuta -/
theorem r_E00840 : 3 ∈ ripetute ["comma", "3", "dopo", "le", "le", "parole", "31", "dicembre"] := by decide +kernel

/-- E00842: decreto legislativo del capo provvisorio dello stato 1947-05-02 n. 499, None: parola ripetuta -/
theorem r_E00842 : 3 ∈ ripetute ["didattici", "e'", "attribuile", "lo", "lo", "stipendio", "massimo", "del"] := by decide +kernel

/-- E00845: legge 1952-02-23 n. 93, None: parola ripetuta -/
theorem r_E00845 : 3 ∈ ripetute ["disposizioni", "in", "vigore", "in", "in", "favore", "dei", "combattenti"] := by decide +kernel

/-- E00847: decreto legislativo 2021-02-28 n. 36, art_29__para_1: parola ripetuta -/
theorem r_E00847 : 3 ∈ ripetute ["proprie", "attivita'", "istituzionali", "di", "di", "volontari", "che", "mettono"] := by decide +kernel

/-- E00849: decreto del presidente della repubblica 2002-05-30 n. 115, art_302__para_1: parola ripetuta -/
theorem r_E00849 : 3 ∈ ripetute ["disposizioni", "di", "attuazione", "del", "del", "codice", "di", "procedura"] := by decide +kernel

/-- E00851: legge 1965-05-26 n. 595, None: parola ripetuta -/
theorem r_E00851 : 2 ∈ ripetute ["-", "cementi", "per", "per", "sbarramenti", "di", "ritenuta"] := by decide +kernel

/-- E00853: legge 2001-10-18 n. 383, art_8__para_4: parola ripetuta -/
theorem r_E00853 : 3 ∈ ripetute ["o", "nei", "modi", "di", "di", "cui", "al", "decreto"] := by decide +kernel

/-- E00855: decreto del presidente della repubblica 1950-07-30 n. 1268, None: parola ripetuta -/
theorem r_E00855 : 3 ∈ ripetute ["distinti", "dei", "quali", "la", "la", "parte", "e'", "da"] := by decide +kernel

/-- E00856: regio decreto 1884-08-21 n. mccccvi, None: parola ripetuta -/
theorem r_E00856 : 3 ∈ ripetute ["novara", "e'", "eretto", "in", "in", "corpo", "morale", "ed"] := by decide +kernel

/-- E00859: decreto legislativo 1995-10-26 n. 504, art_48__para_1: parola ripetuta -/
theorem r_E00859 : 3 ∈ ripetute ["si", "applica", "all'esercente", "di", "di", "depositi", "di", "prodotti"] := by decide +kernel

/-- E00860: decreto legislativo 1995-10-26 n. 504, art_63__para_4: parola ripetuta -/
theorem r_E00860 : 3 ∈ ripetute ["versato", "nel", "periodo", "dal", "dal", "1°", "al", "16"] := by decide +kernel

/-- E00862: decreto del presidente della repubblica 1993-08-26 n. 412, art_5__para_6: parola ripetuta -/
theorem r_E00862 : 3 ∈ ripetute ["norma", "stessa", "per", "gli", "gli", "impianti", "termici", "di"] := by decide +kernel

/-- E00863: decreto 1999-03-17 n. 105, art_2__para_1: parola ripetuta -/
theorem r_E00863 : 3 ∈ ripetute ["sotto", "la", "vigilanza", "del", "del", "capo", "del", "circondario"] := by decide +kernel

/-- E00864: decreto 1998-09-10 n. 381, art_3__para_1: parola ripetuta -/
theorem r_E00864 : 3 ∈ ripetute ["mhz", "di", "intensita'", "di", "di", "intensita'", "di", "dell'onda"] := by decide +kernel

/-- E00866: decreto 1996-05-02 n. 358, art_18__para_1: parola ripetuta -/
theorem r_E00866 : 3 ∈ ripetute ["lo", "studio", "e", "la", "la", "ricerca", "in", "epidemiologia"] := by decide +kernel

/-- E00868: decreto del presidente della repubblica 1962-09-30 n. 2142, None: parola ripetuta -/
theorem r_E00868 : 1 ∈ ripetute ["49", "della", "della", "legge", "15", "giugno"] := by decide +kernel

/-- E00869: decreto del presidente della repubblica 1963-12-31 n. 2363, None: parola ripetuta -/
theorem r_E00869 : 3 ∈ ripetute ["ammessi", "i", "laureati", "in", "in", "medicina", "e", "chirurgia"] := by decide +kernel

/-- E00870: decreto-legge 1987-09-21 n. 387, art_3__para_21: parola ripetuta -/
theorem r_E00870 : 1 ∈ ripetute ["indennita'", "di", "di", "grado", "imbarco", "navigazione"] := by decide +kernel

/-- E00871: decreto del presidente della repubblica 1950-10-30 n. 1304, None: parola ripetuta -/
theorem r_E00871 : 3 ∈ ripetute ["scuola", "stessa", "periodi", "di", "di", "internato", "nei", "rispettivi"] := by decide +kernel

/-- E00872: decreto del presidente della repubblica 1978-10-31 n. 960, None: parola ripetuta -/
theorem r_E00872 : 3 ∈ ripetute ["nella", "dissertazione", "scritta", "in", "in", "argomento", "attinente", "la"] := by decide +kernel

/-- E00873: legge 1995-04-12 n. 126, art_1__para_1: parola ripetuta -/
theorem r_E00873 : 3 ∈ ripetute ["autorizzato", "a", "ratificare", "il", "il", "trattato", "tra", "la"] := by decide +kernel

/-- E00874: decreto del presidente della repubblica 1950-07-25 n. 518, None: parola ripetuta -/
theorem r_E00874 : 3 ∈ ripetute ["per", "la", "valorizzazione", "della", "della", "sila", "per", "i"] := by decide +kernel

/-- E00875: legge 1995-04-12 n. 128, art_1__para_1: parola ripetuta -/
theorem r_E00875 : 3 ∈ ripetute ["autorizzato", "a", "ratificare", "il", "il", "trattato", "di", "amicizia"] := by decide +kernel

/-- E00878: decreto del presidente della repubblica 1952-06-25 n. 982, None: parola ripetuta -/
theorem r_E00878 : 3 ∈ ripetute ["per", "una", "superficie", "di", "di", "ettari", "64.95.85", "specificamente"] := by decide +kernel

/-- E00879: legge 1999-05-17 n. 144, art_55__para_1: parola ripetuta -/
theorem r_E00879 : 3 ∈ ripetute ["via", "sperimentale", "per", "il", "il", "triennio", "1999-2001", "della"] := by decide +kernel

/-- E00880: decreto 1993-01-21 n. 43, art_6__para_1: parola ripetuta -/
theorem r_E00880 : 3 ∈ ripetute ["percentuale", "della", "velocita'", "di", "di", "cifra", "nominale", "riflessione"] := by decide +kernel

/-- E00882: decreto del presidente della repubblica 1963-10-30 n. 2404, None: parola ripetuta -/
theorem r_E00882 : 3 ∈ ripetute ["di", "strade", "ferrovie", "ed", "ed", "aeroporti", "ii"] := by decide +kernel

/-- E00884: legge 1989-12-01 n. 397, None: parola ripetuta -/
theorem r_E00884 : 3 ∈ ripetute ["della", "partecipazione", "italiana", "alla", "alla", "mfo", "effettuato", "a"] := by decide +kernel

/-- E00885: decreto legislativo 2000-08-18 n. 267, art_204__para_2: parola ripetuta -/
theorem r_E00885 : 3 ∈ ripetute ["mutui", "determinato", "periodicamente", "dal", "dal", "ministro", "dell'economia", "e"] := by decide +kernel

/-- E00886: decreto del presidente della repubblica 1955-12-06 n. 1174, None: parola ripetuta -/
theorem r_E00886 : 1 ∈ ripetute ["11", "alla", "alla", "fine", "e", "dal"] := by decide +kernel

/-- E00887: decreto del presidente della repubblica 2010-11-19 n. 251, art_4__para_1: parola ripetuta -/
theorem r_E00887 : 3 ∈ ripetute ["dell'indennita'", "di", "rischio", "dal", "dal", "1°", "gennaio", "2009"] := by decide +kernel

/-- E00888: decreto del presidente della repubblica 2010-11-19 n. 251, art_5__para_1: parola ripetuta -/
theorem r_E00888 : 3 ∈ ripetute ["mensili", "dell'indennita'", "mensile", "dal", "dal", "1°", "gennaio", "2009"] := by decide +kernel

/-- E00889: decreto del presidente della repubblica 1962-04-27 n. 1447, None: parola ripetuta -/
theorem r_E00889 : 3 ∈ ripetute ["un", "complesso", "parrocchiale", "in", "in", "comprensorio", "attualmente", "sprovvisto"] := by decide +kernel

/-- E00890: legge 1948-11-17 n. 1589, None: parola ripetuta -/
theorem r_E00890 : 3 ∈ ripetute ["assegnati", "ventitre", "consiglieri", "di", "di", "cui", "cinque", "per"] := by decide +kernel

/-- E00891: decreto del presidente della repubblica 1954-09-30 n. 1580, None: parola ripetuta -/
theorem r_E00891 : 3 ∈ ripetute ["ed", "ordinamento", "speciali", "che", "che", "assume", "la", "denominazione"] := by decide +kernel

/-- E00892: decreto legislativo 1992-04-30 n. 285, art_107__para_2: parola ripetuta -/
theorem r_E00892 : 3 ∈ ripetute ["e", "forestali", "e", "del", "del", "lavoro", "e", "delle"] := by decide +kernel

/-- E00898: decreto del presidente della repubblica 1955-08-31 n. 1216, art_1__para_1216: parola ripetuta -/
theorem r_E00898 : 3 ∈ ripetute ["accettare", "la", "donazione", "di", "di", "l"] := by decide +kernel

/-- E00899: regio decreto 1934-02-05 n. 772, art_3__para_22: parola ripetuta -/
theorem r_E00899 : 3 ∈ ripetute ["del", "delegato", "straordinario", "per", "per", "l'amministrazione", "della", "chiesa"] := by decide +kernel

/-- E00901: decreto del presidente della repubblica 1959-12-24 n. 1108, None: parola ripetuta -/
theorem r_E00901 : 3 ∈ ripetute ["rotoli", "per", "lamiere", "di", "di", "acciaio", "non", "placcati"] := by decide +kernel

/-- E00903: decreto del presidente della repubblica 1965-12-15 n. 1604, None: parola ripetuta -/
theorem r_E00903 : 3 ∈ ripetute ["una", "relazione", "tecnica", "un", "un", "elenco", "delle", "proprieta'"] := by decide +kernel

/-- E00906: decreto legislativo 1997-12-15 n. 446, art_5-bis__para_2: parola ripetuta -/
theorem r_E00906 : 3 ∈ ripetute ["deve", "essere", "comunicata", "con", "con", "la", "dichiarazione", "irap"] := by decide +kernel

/-- D001: data citata "art. 7 della legge 31 giugno 1912, n. 555" -/
theorem r_D001 : dataValida 31 6 1912 = false := by decide +kernel

/-- D002: data citata "31 novembre 1967, n. 1348" -/
theorem r_D002 : dataValida 31 11 1967 = false := by decide +kernel

/-- D003: data citata "decreto del Capo provvisorio dello stato n. 629 del 31 aprile 1947" -/
theorem r_D003 : dataValida 31 4 1947 = false := by decide +kernel

/-- D004: data citata "art. 4, comma 2, del decreto-legge 31 giugno 2005, n. 90" -/
theorem r_D004 : dataValida 31 6 2005 = false := by decide +kernel

/-- D005: data citata "decreto Luogotenenziale 31 novembre 1915, n. 1958" -/
theorem r_D005 : dataValida 31 11 1915 = false := by decide +kernel

/-- D006: data citata "art. 8 del decreto legislativo 31 febbraio 1947, n. 27" -/
theorem r_D006 : dataValida 31 2 1947 = false := by decide +kernel

/-- D007: data citata "articolo 20 del decreto legislativo 29 febbraio 1993, n. 29" -/
theorem r_D007 : dataValida 29 2 1993 = false := by decide +kernel

/-- D008: data citata "decreto legislativo 29 febbraio 1993, n. 29" -/
theorem r_D008 : dataValida 29 2 1993 = false := by decide +kernel

/-- D011: data citata "articolo 9 del decreto-legge 30 febbraio 1977, n. 19" -/
theorem r_D011 : dataValida 30 2 1977 = false := by decide +kernel

/-- D012: data citata "regio decreto 31 settembre 1938, n. 1652" -/
theorem r_D012 : dataValida 31 9 1938 = false := by decide +kernel

/-- D013: data citata "art. 5 del R. decreto 31 settembre 1922, n. 1290" -/
theorem r_D013 : dataValida 31 9 1922 = false := by decide +kernel

/-- D014: data citata "R. decreto 31 novembre 1923, n. 2395" -/
theorem r_D014 : dataValida 31 11 1923 = false := by decide +kernel

/-- D015: data citata "29 febbraio 1922, n. 77" -/
theorem r_D015 : dataValida 29 2 1922 = false := by decide +kernel

/-- D016: data citata "decreto legislativo 29 febbraio 1993, n. 29" -/
theorem r_D016 : dataValida 29 2 1993 = false := by decide +kernel

/-- D017: data citata "decreto legislativo 29 febbraio 1993, n. 29" -/
theorem r_D017 : dataValida 29 2 1993 = false := by decide +kernel

/-- RD011: data citata "legge regionale 31 novembre 1993, n. 54" -/
theorem r_RD011 : dataValida 31 11 1993 = false := by decide +kernel

/-- RD012: data citata "art. 18 della legge 29 febbraio 1973, n. 835" -/
theorem r_RD012 : dataValida 29 2 1973 = false := by decide +kernel

/-- RD013: data citata "legge regionale 30 febbraio 2015, n. 3" -/
theorem r_RD013 : dataValida 30 2 2015 = false := by decide +kernel

/-- RD014: data citata "legge regionale 29 febbraio 1989, n. 6" -/
theorem r_RD014 : dataValida 29 2 1989 = false := by decide +kernel

/-- RD015: data citata "articolo 10 della legge 65 luglio 2002, n. 137" -/
theorem r_RD015 : dataValida 65 7 2002 = false := by decide +kernel

/-- RD016: data citata "legge regionale 31 giugno 1996, n. 6" -/
theorem r_RD016 : dataValida 31 6 1996 = false := by decide +kernel

/-- RD017: data citata "legge regionale 31 novembre 1977, n.36" -/
theorem r_RD017 : dataValida 31 11 1977 = false := by decide +kernel

/-- RD018: data citata "legge regionale 36 gennaio 2004, n. 1" -/
theorem r_RD018 : dataValida 36 1 2004 = false := by decide +kernel

/-- RD019: data citata "art. 30, comma 1, della L.R. 32 maggio 2011, n. 12" -/
theorem r_RD019 : dataValida 32 5 2011 = false := by decide +kernel

/-- RR019: Basilicata 2015_55: "di cui di cui" -/
theorem r_RR019 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR020: Basilicata 2009_43: "a a" -/
theorem r_RR020 : 0 ∈ ripetute ["a", "a"] := by decide +kernel

/-- RR021: Basilicata 2008_31: "in materia in materia" -/
theorem r_RR021 : 0 ∈ coppieRipetute ["in", "materia", "in", "materia"] := by decide +kernel

/-- RR022: Basilicata 1998_42: "modalità da modalità da" -/
theorem r_RR022 : 0 ∈ coppieRipetute ["modalità", "da", "modalità", "da"] := by decide +kernel

/-- RR023: Basilicata 1997_45: "del previsto del previsto" -/
theorem r_RR023 : 0 ∈ coppieRipetute ["del", "previsto", "del", "previsto"] := by decide +kernel

/-- RR024: Basilicata 1986_22: "casi in casi in" -/
theorem r_RR024 : 0 ∈ coppieRipetute ["casi", "in", "casi", "in"] := by decide +kernel

/-- RR025: Basilicata 1983_29: "i i" -/
theorem r_RR025 : 0 ∈ ripetute ["i", "i"] := by decide +kernel

/-- RR026: Basilicata 1983_25: "e e" -/
theorem r_RR026 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR027: Emilia-Romagna 2017_8: "enti di enti di" -/
theorem r_RR027 : 0 ∈ coppieRipetute ["enti", "di", "enti", "di"] := by decide +kernel

/-- RR028: Emilia-Romagna 2024_4: "ai sensi ai sensi" -/
theorem r_RR028 : 0 ∈ coppieRipetute ["ai", "sensi", "ai", "sensi"] := by decide +kernel

/-- RR029: Emilia-Romagna 2025_3: "di euro di euro" -/
theorem r_RR029 : 0 ∈ coppieRipetute ["di", "euro", "di", "euro"] := by decide +kernel

/-- RR030: Emilia-Romagna 1989_23: "al al" -/
theorem r_RR030 : 0 ∈ ripetute ["al", "al"] := by decide +kernel

/-- RR031: Emilia-Romagna 1992_30: "della della" -/
theorem r_RR031 : 0 ∈ ripetute ["della", "della"] := by decide +kernel

/-- RR032: Emilia-Romagna 1998_26: "o o" -/
theorem r_RR032 : 0 ∈ ripetute ["o", "o"] := by decide +kernel

/-- RR033: Friuli-Venezia Giulia 2023_16: "del bilancio del bilancio" -/
theorem r_RR033 : 0 ∈ coppieRipetute ["del", "bilancio", "del", "bilancio"] := by decide +kernel

/-- RR034: Friuli-Venezia Giulia 2017_45: "in complessivi in complessivi" -/
theorem r_RR034 : 0 ∈ coppieRipetute ["in", "complessivi", "in", "complessivi"] := by decide +kernel

/-- RR035: Friuli-Venezia Giulia 2016_24: "cui al cui al" -/
theorem r_RR035 : 0 ∈ coppieRipetute ["cui", "al", "cui", "al"] := by decide +kernel

/-- RR036: Friuli-Venezia Giulia 2012_26: "le parole le parole" -/
theorem r_RR036 : 0 ∈ coppieRipetute ["le", "parole", "le", "parole"] := by decide +kernel

/-- RR037: Friuli-Venezia Giulia 2012_26: "di inizio di inizio" -/
theorem r_RR037 : 0 ∈ coppieRipetute ["di", "inizio", "di", "inizio"] := by decide +kernel

/-- RR038: Friuli-Venezia Giulia 2012_14: "a a" -/
theorem r_RR038 : 0 ∈ ripetute ["a", "a"] := by decide +kernel

/-- RR039: Friuli-Venezia Giulia 2009_19: "di inizio di inizio" -/
theorem r_RR039 : 0 ∈ coppieRipetute ["di", "inizio", "di", "inizio"] := by decide +kernel

/-- RR040: Friuli-Venezia Giulia 2008_8: "di cui di cui" -/
theorem r_RR040 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR041: Friuli-Venezia Giulia 2006_12: "cui al cui al" -/
theorem r_RR041 : 0 ∈ coppieRipetute ["cui", "al", "cui", "al"] := by decide +kernel

/-- RR042: Friuli-Venezia Giulia 1992_20: "per per" -/
theorem r_RR042 : 0 ∈ ripetute ["per", "per"] := by decide +kernel

/-- RR043: Friuli-Venezia Giulia 1992_4: "per per" -/
theorem r_RR043 : 0 ∈ ripetute ["per", "per"] := by decide +kernel

/-- RR044: Friuli-Venezia Giulia 1984_30: "e e" -/
theorem r_RR044 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR045: Friuli-Venezia Giulia 1976_17: "o o" -/
theorem r_RR045 : 0 ∈ ripetute ["o", "o"] := by decide +kernel

/-- RR069: Lazio 2020_1: "di cui di cui" -/
theorem r_RR069 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR070: Lazio 2011_10: "al al" -/
theorem r_RR070 : 0 ∈ ripetute ["al", "al"] := by decide +kernel

/-- RR071: Lazio 1991_1: "ed integrata ed integrata" -/
theorem r_RR071 : 0 ∈ coppieRipetute ["ed", "integrata", "ed", "integrata"] := by decide +kernel

/-- RR072: Lazio 1989_47: "ai punti ai punti" -/
theorem r_RR072 : 0 ∈ coppieRipetute ["ai", "punti", "ai", "punti"] := by decide +kernel

/-- RR073: Lazio 1989_33: "finanziaria del finanziaria del" -/
theorem r_RR073 : 0 ∈ coppieRipetute ["finanziaria", "del", "finanziaria", "del"] := by decide +kernel

/-- RR074: Lazio 1988_69: "in in" -/
theorem r_RR074 : 0 ∈ ripetute ["in", "in"] := by decide +kernel

/-- RR075: Lazio 1987_40: "in in" -/
theorem r_RR075 : 0 ∈ ripetute ["in", "in"] := by decide +kernel

/-- RR076: Lazio 1983_59: "e e" -/
theorem r_RR076 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR077: Liguria 2009_38: "della della" -/
theorem r_RR077 : 0 ∈ ripetute ["della", "della"] := by decide +kernel

/-- RR078: Lombardia lr002022070600013: "alla missione alla missione" -/
theorem r_RR078 : 0 ∈ coppieRipetute ["alla", "missione", "alla", "missione"] := by decide +kernel

/-- RR079: Lombardia lr002011080300011: "a a" -/
theorem r_RR079 : 0 ∈ ripetute ["a", "a"] := by decide +kernel

/-- RR080: Lombardia lr002010020200005: "procedura di procedura di" -/
theorem r_RR080 : 0 ∈ coppieRipetute ["procedura", "di", "procedura", "di"] := by decide +kernel

/-- RR081: Lombardia lr002008120500031: "di di" -/
theorem r_RR081 : 0 ∈ ripetute ["di", "di"] := by decide +kernel

/-- RR082: Lombardia lr002008120500031: "nei nei" -/
theorem r_RR082 : 0 ∈ ripetute ["nei", "nei"] := by decide +kernel

/-- RR083: Lombardia lr002007071600016: "dalla dalla" -/
theorem r_RR083 : 0 ∈ ripetute ["dalla", "dalla"] := by decide +kernel

/-- RR084: Marche 1983_10: "della della" -/
theorem r_RR084 : 0 ∈ ripetute ["della", "della"] := by decide +kernel

/-- RR085: Marche 1983_10: "di di" -/
theorem r_RR085 : 0 ∈ ripetute ["di", "di"] := by decide +kernel

/-- RR086: Marche 1982_14: "la la" -/
theorem r_RR086 : 0 ∈ ripetute ["la", "la"] := by decide +kernel

/-- RR087: Marche 1979_34: "in in" -/
theorem r_RR087 : 0 ∈ ripetute ["in", "in"] := by decide +kernel

/-- RR088: Molise 2022_7: "dal seguente dal seguente" -/
theorem r_RR088 : 0 ∈ coppieRipetute ["dal", "seguente", "dal", "seguente"] := by decide +kernel

/-- RR089: Molise 2020_10: "e e" -/
theorem r_RR089 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR090: Molise 2014_21: "dei revisori dei revisori" -/
theorem r_RR090 : 0 ∈ coppieRipetute ["dei", "revisori", "dei", "revisori"] := by decide +kernel

/-- RR091: Molise 1999_38: "il il" -/
theorem r_RR091 : 0 ∈ ripetute ["il", "il"] := by decide +kernel

/-- RR092: Molise 1995_30: "della della" -/
theorem r_RR092 : 0 ∈ ripetute ["della", "della"] := by decide +kernel

/-- RR093: Molise 1980_12: "classi di classi di" -/
theorem r_RR093 : 0 ∈ coppieRipetute ["classi", "di", "classi", "di"] := by decide +kernel

/-- RR094: Piemonte 2021_10: "gli gli" -/
theorem r_RR094 : 0 ∈ ripetute ["gli", "gli"] := by decide +kernel

/-- RR095: Piemonte 2020_29: "delle delle" -/
theorem r_RR095 : 0 ∈ ripetute ["delle", "delle"] := by decide +kernel

/-- RR096: Piemonte 1992_16: "con con" -/
theorem r_RR096 : 0 ∈ ripetute ["con", "con"] := by decide +kernel

/-- RR097: Piemonte 1977_56: "delle delle" -/
theorem r_RR097 : 0 ∈ ripetute ["delle", "delle"] := by decide +kernel

/-- RR098: Puglia 2025_7: "nel sistema nel sistema" -/
theorem r_RR098 : 0 ∈ coppieRipetute ["nel", "sistema", "nel", "sistema"] := by decide +kernel

/-- RR099: Puglia 2025_7: "nel sistema nel sistema" -/
theorem r_RR099 : 0 ∈ coppieRipetute ["nel", "sistema", "nel", "sistema"] := by decide +kernel

/-- RR100: Puglia 2025_7: "nel sistema nel sistema" -/
theorem r_RR100 : 0 ∈ coppieRipetute ["nel", "sistema", "nel", "sistema"] := by decide +kernel

/-- RR101: Puglia 2025_7: "nel sistema nel sistema" -/
theorem r_RR101 : 0 ∈ coppieRipetute ["nel", "sistema", "nel", "sistema"] := by decide +kernel

/-- RR102: Puglia 2025_7: "nel sistema nel sistema" -/
theorem r_RR102 : 0 ∈ coppieRipetute ["nel", "sistema", "nel", "sistema"] := by decide +kernel

/-- RR103: Puglia 2021_51: "si si" -/
theorem r_RR103 : 0 ∈ ripetute ["si", "si"] := by decide +kernel

/-- RR104: Puglia 2019_52: "alla data alla data" -/
theorem r_RR104 : 0 ∈ coppieRipetute ["alla", "data", "alla", "data"] := by decide +kernel

/-- RR105: Puglia 2019_1: "a a" -/
theorem r_RR105 : 0 ∈ ripetute ["a", "a"] := by decide +kernel

/-- RR106: Puglia 2018_46: "di cui di cui" -/
theorem r_RR106 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR107: Puglia 2017_67: "le le" -/
theorem r_RR107 : 0 ∈ ripetute ["le", "le"] := by decide +kernel

/-- RR108: Puglia 2017_67: "le le" -/
theorem r_RR108 : 0 ∈ ripetute ["le", "le"] := by decide +kernel

/-- RR109: Puglia 2017_57: "della spesa della spesa" -/
theorem r_RR109 : 0 ∈ coppieRipetute ["della", "spesa", "della", "spesa"] := by decide +kernel

/-- RR110: Puglia 2016_13: "di cui di cui" -/
theorem r_RR110 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR111: Puglia 2014_10: "di cui di cui" -/
theorem r_RR111 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR112: Puglia 2013_19: "e e" -/
theorem r_RR112 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR113: Puglia 2009_14: "la la" -/
theorem r_RR113 : 0 ∈ ripetute ["la", "la"] := by decide +kernel

/-- RR114: Puglia 1997_16: "del del" -/
theorem r_RR114 : 0 ∈ ripetute ["del", "del"] := by decide +kernel

/-- RR115: Puglia 1997_16: "del del" -/
theorem r_RR115 : 0 ∈ ripetute ["del", "del"] := by decide +kernel

/-- RR116: Puglia 1997_16: "e e" -/
theorem r_RR116 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR117: Puglia 1996_11: "al raccordo al raccordo" -/
theorem r_RR117 : 0 ∈ coppieRipetute ["al", "raccordo", "al", "raccordo"] := by decide +kernel

/-- RR118: Puglia 1986_29: "a a" -/
theorem r_RR118 : 0 ∈ ripetute ["a", "a"] := by decide +kernel

/-- RR119: Puglia 1985_8: "la la" -/
theorem r_RR119 : 0 ∈ ripetute ["la", "la"] := by decide +kernel

/-- RR120: Sardegna 2022_22_LEGGE_REGIONALE_de9e1838: "e e" -/
theorem r_RR120 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR121: Sardegna 2021_17_LEGGE_REGIONALE_fb21a47a: "e e" -/
theorem r_RR121 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR122: Sardegna 2012_20_LEGGE_REGIONALE_e1c11281: "alle alle" -/
theorem r_RR122 : 0 ∈ ripetute ["alle", "alle"] := by decide +kernel

/-- RR123: Sardegna 2002_14_LEGGE_REGIONALE_24bd93b9: "che che" -/
theorem r_RR123 : 0 ∈ ripetute ["che", "che"] := by decide +kernel

/-- RR124: Sardegna 1973_39_LEGGE_REGIONALE_cc689488: "un un" -/
theorem r_RR124 : 0 ∈ ripetute ["un", "un"] := by decide +kernel

/-- RR125: Sardegna 1965_15_LEGGE_REGIONALE_d378d6e5: "in in" -/
theorem r_RR125 : 0 ∈ ripetute ["in", "in"] := by decide +kernel

/-- RR126: Toscana 2006-07-25_35: "e e" -/
theorem r_RR126 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR127: Toscana 2004-07-27_38: "il il" -/
theorem r_RR127 : 0 ∈ ripetute ["il", "il"] := by decide +kernel

/-- RR128: Toscana 2013-11-22_67: "di di" -/
theorem r_RR128 : 0 ∈ ripetute ["di", "di"] := by decide +kernel

/-- RR129: Toscana 2012-12-27_80: "ai flussi ai flussi" -/
theorem r_RR129 : 0 ∈ coppieRipetute ["ai", "flussi", "ai", "flussi"] := by decide +kernel

/-- RR130: Toscana 2012-12-27_77: "di cui di cui" -/
theorem r_RR130 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR131: Toscana 2011-12-27_68: "di cui di cui" -/
theorem r_RR131 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR132: Toscana 2010-12-29_65: "delle delle" -/
theorem r_RR132 : 0 ∈ ripetute ["delle", "delle"] := by decide +kernel

/-- RR133: Toscana 1984-12-31_74: "di di" -/
theorem r_RR133 : 0 ∈ ripetute ["di", "di"] := by decide +kernel

/-- RR134: Toscana 2000-03-17_24: "ai flussi ai flussi" -/
theorem r_RR134 : 0 ∈ coppieRipetute ["ai", "flussi", "ai", "flussi"] := by decide +kernel

/-- RR135: Toscana 2015-12-28_84: "della società della società" -/
theorem r_RR135 : 0 ∈ coppieRipetute ["della", "società", "della", "società"] := by decide +kernel

/-- RR136: Toscana 2017-12-28_81: "di cui di cui" -/
theorem r_RR136 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR137: Toscana 2018-07-24_41: "di cui di cui" -/
theorem r_RR137 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR138: Toscana 2019-07-17_44: "nel rispetto nel rispetto" -/
theorem r_RR138 : 0 ∈ coppieRipetute ["nel", "rispetto", "nel", "rispetto"] := by decide +kernel

/-- RR139: Toscana 2019-11-13_65: "per per" -/
theorem r_RR139 : 0 ∈ ripetute ["per", "per"] := by decide +kernel

/-- RR140: Toscana 2020-01-03_2: "e e" -/
theorem r_RR140 : 0 ∈ ripetute ["e", "e"] := by decide +kernel

/-- RR141: Toscana 2021-06-15_19: "di cui di cui" -/
theorem r_RR141 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR142: Toscana 2023-07-03_25: "di cui di cui" -/
theorem r_RR142 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR143: Toscana 2024-10-09_38: "di euro di euro" -/
theorem r_RR143 : 0 ∈ coppieRipetute ["di", "euro", "di", "euro"] := by decide +kernel

/-- RR144: Toscana 2025-05-07_23: "di euro di euro" -/
theorem r_RR144 : 0 ∈ coppieRipetute ["di", "euro", "di", "euro"] := by decide +kernel

/-- RR145: Toscana 2026-07-31_19: "a a" -/
theorem r_RR145 : 0 ∈ ripetute ["a", "a"] := by decide +kernel

/-- RR146: Umbria 1980_lr1980-77.xml: "le le" -/
theorem r_RR146 : 0 ∈ ripetute ["le", "le"] := by decide +kernel

/-- RR147: Umbria 1985_lr1985-23.xml: "ai ai" -/
theorem r_RR147 : 0 ∈ ripetute ["ai", "ai"] := by decide +kernel

/-- RR148: Umbria 1987_104609: "le le" -/
theorem r_RR148 : 0 ∈ ripetute ["le", "le"] := by decide +kernel

/-- RR149: Umbria 1989_109351: "da parte da parte" -/
theorem r_RR149 : 0 ∈ coppieRipetute ["da", "parte", "da", "parte"] := by decide +kernel

/-- RR150: Umbria 1990_112539: "a a" -/
theorem r_RR150 : 0 ∈ ripetute ["a", "a"] := by decide +kernel

/-- RR151: Umbria 2006_25327: "o o" -/
theorem r_RR151 : 0 ∈ ripetute ["o", "o"] := by decide +kernel

/-- RR152: Umbria 2013_70298: "di di" -/
theorem r_RR152 : 0 ∈ ripetute ["di", "di"] := by decide +kernel

/-- RR153: Umbria 2014_70056: "della della" -/
theorem r_RR153 : 0 ∈ ripetute ["della", "della"] := by decide +kernel

/-- RR154: Valle d'Aosta 2006_33: "per il per il" -/
theorem r_RR154 : 0 ∈ coppieRipetute ["per", "il", "per", "il"] := by decide +kernel

/-- RR155: Valle d'Aosta 1993_69: "di cui di cui" -/
theorem r_RR155 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

/-- RR156: Veneto 2021_19: "del decreto del decreto" -/
theorem r_RR156 : 0 ∈ coppieRipetute ["del", "decreto", "del", "decreto"] := by decide +kernel

/-- RR157: Veneto 2018_15: "materia di materia di" -/
theorem r_RR157 : 0 ∈ coppieRipetute ["materia", "di", "materia", "di"] := by decide +kernel

/-- RR158: Veneto 2018_15: "materia di materia di" -/
theorem r_RR158 : 0 ∈ coppieRipetute ["materia", "di", "materia", "di"] := by decide +kernel

/-- RR159: Veneto 2014_26: "della legge della legge" -/
theorem r_RR159 : 0 ∈ coppieRipetute ["della", "legge", "della", "legge"] := by decide +kernel

/-- RR160: Veneto 2013_24: "il giorno il giorno" -/
theorem r_RR160 : 0 ∈ coppieRipetute ["il", "giorno", "il", "giorno"] := by decide +kernel

/-- RR161: Veneto 2003_2: "di cui di cui" -/
theorem r_RR161 : 0 ∈ coppieRipetute ["di", "cui", "di", "cui"] := by decide +kernel

end Dvns.Reperti
