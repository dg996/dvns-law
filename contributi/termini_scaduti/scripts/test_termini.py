"""Test di aggiudica.py e della regola dei termini scaduti in componi.py.

Uso: python3 -m unittest discover -s contributi/termini_scaduti/scripts -p 'test_*.py'
"""
import csv
import json
import os
import subprocess
import sys
import tempfile
import unittest

QUI = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(QUI, "../../verifica_probabili/scripts"))
import componi  # noqa: E402

TESTA = "n\ttermine\tpubblicazione\tobbligo_futuro\torigine\tverdetto\tcitazione\tnota\n"
LETTORI = ("astra", "glm54", "grok47", "neon")


def riga(n, verdetto, origine="questo_atto", obbligo="si"):
    return f"{n}\t2000-01-01\t2000-02-01\t{obbligo}\t{origine}\t{verdetto}\tentro il 1 gennaio 2000\tnota {n}\n"


def tsv(colonne, righe):
    p = os.path.join(tempfile.mkdtemp(), "c.tsv")
    with open(p, "w", encoding="utf-8") as f:
        f.write("\t".join(colonne) + "\n" + "".join("\t".join(r) + "\n" for r in righe))
    return p


COL_REIT = ["id", "decreto_precedente", "gu_precedente", "fatto_salvo_da", "pagina_precedente"]
COL_PREC = ["id", "pagina_precedente", "in_vigore_dal", "esito", "nota"]
PAGINA = "https://www.normattiva.it/uri-res/N2Ls?urn:x"


class Aggiudica(unittest.TestCase):
    def prepara(self, verdetti, termine="2000-01-01", data_gu="2000-02-01", righe_extra=None,
                atto="DECRETO-LEGGE 15 gennaio 2000, n. 1", righe_lettore=None):
        """verdetti: {id: (v_astra, v_glm54, v_grok47, v_neon)}; ogni lettore ha n = posizione nell'elenco."""
        d = tempfile.mkdtemp()
        lavoro, risposte = os.path.join(d, "lavoro"), os.path.join(d, "risposte")
        os.makedirs(lavoro)
        ids = sorted(verdetti)
        ordine = {x: {str(n): i for n, i in enumerate(ids, 1)} for x in LETTORI}
        casi = {i: {"link": f"https://x/{i}", "atto": atto, "gu": "(GU)", "data_gu": data_gu, "dove": "",
                     "frase": f"frase {i}", "termine_segnalato": termine} for i in ids}
        with open(os.path.join(lavoro, "ordine.json"), "w", encoding="utf-8") as f:
            json.dump({"ordine": ordine, "casi": casi}, f)
        for k, x in enumerate(LETTORI):
            os.makedirs(os.path.join(risposte, x))
            corpo = "".join((righe_lettore or {}).get((x, i)) or riga(n, verdetti[i][k]) for n, i in enumerate(ids, 1))
            corpo += (righe_extra or {}).get(x, "")
            with open(os.path.join(risposte, x, f"{x}_1.tsv"), "w", encoding="utf-8") as f:
                f.write(TESTA + corpo)
        return lavoro, risposte, os.path.join(d, "out.tsv")

    def esegui(self, lavoro, risposte, out, reiterazione=None, precedente=None, extra=None):
        file = [reiterazione or self.reiterazione([]), precedente or self.precedente([])] if extra is None else extra
        return subprocess.run([sys.executable, os.path.join(QUI, "aggiudica.py"), lavoro, risposte, out] + file,
                              capture_output=True, text=True)

    def reiterazione(self, righe):
        return tsv(COL_REIT, [(i, "D.L. precedente", g, "L. di conversione", PAGINA) for i, g in righe])

    def test_file_di_controllo_obbligatori(self):
        a = self.prepara({"E1": ("errore",) * 4})
        for file in ([], [self.reiterazione([])], [tsv(["id", "gu_precedente"], []), self.precedente([])]):
            with self.subTest(file=len(file)):
                self.assertNotEqual(self.esegui(*a, extra=file).returncode, 0)
                self.assertFalse(os.path.exists(a[2]))

    def test_date_non_valide(self):
        for termine, data_gu in (("", "2000-02-01"), ("01-01-2000", "2000-02-01"), ("2000-01-01", "")):
            with self.subTest(termine=termine, data_gu=data_gu):
                a = self.prepara({"E1": ("errore",) * 4}, termine=termine, data_gu=data_gu)
                self.assertNotEqual(self.esegui(*a).returncode, 0)
                self.assertFalse(os.path.exists(a[2]))

    def test_colonne_incoerenti_non_fanno_errore(self):
        for obbligo, origine in (("no", "questo_atto"), ("si", "decreto_convertito")):
            with self.subTest(obbligo=obbligo, origine=origine):
                a = self.prepara({"E1": ("errore",) * 4},
                                 righe_lettore={("glm54", "E1"): riga(1, "errore", origine, obbligo)})
                self.assertEqual(self.esegui(*a).returncode, 0)
                self.assertEqual(self.esiti(a[2]), {"E1": "discorde"})

    def test_reiterazione(self):
        a = self.prepara({"E1": ("errore",) * 4, "E2": ("errore",) * 4, "E3": ("non_errore",) * 4})
        r = self.esegui(*a, self.reiterazione([("E1", "1999-12-01"), ("E3", "1999-12-01")]))
        self.assertEqual(r.returncode, 0, r.stderr)
        # Solo un «errore» diventa reiterazione_possibile; un non_errore resta tale.
        self.assertEqual(self.esiti(a[2]), {"E1": "reiterazione_possibile", "E2": "errore", "E3": "non_errore"})

    def precedente(self, righe, pagina=PAGINA, dal="1999-01-01"):
        return tsv(COL_PREC, [(i, pagina, dal, e, n) for i, e, n in righe])

    def test_un_id_in_tutti_e_due_i_file(self):
        a = self.prepara({"E1": ("errore", "errore", "errore", "non_decidibile")})
        r = self.esegui(*a, self.reiterazione([("E1", "1999-12-01")]), self.precedente([("E1", "errore", "x")]))
        self.assertNotEqual(r.returncode, 0)
        self.assertFalse(os.path.exists(a[2]))

    def test_testo_precedente_senza_fonte(self):
        for kw in ({"pagina": ""}, {"pagina": "https://altro/sito"}, {"dal": ""}):
            with self.subTest(**kw):
                a = self.prepara({"E1": ("errore", "errore", "errore", "non_decidibile")})
                self.assertNotEqual(self.esegui(*a, precedente=self.precedente([("E1", "errore", "x")], **kw)).returncode, 0)
                self.assertFalse(os.path.exists(a[2]))

    def test_testo_precedente(self):
        a = self.prepara({"E1": ("errore", "errore", "errore", "non_decidibile"),
                          "E2": ("non_decidibile", "errore", "non_decidibile", "non_decidibile")})
        r = self.esegui(*a, precedente=self.precedente([("E1", "errore", "vista"), ("E2", "non_errore", "vista")]))
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertEqual(self.esiti(a[2]), {"E1": "errore", "E2": "non_errore"})
        with open(a[2], encoding="utf-8") as f:
            self.assertEqual({x["id"]: x["controllo"] for x in csv.DictReader(f, delimiter="\t")},
                             {"E1": "vista", "E2": "vista"})

    def test_testo_precedente_si_ferma(self):
        casi = {
            # Non cambia un caso su cui i quattro sono d'accordo.
            "caso concorde": ({"E1": ("non_errore",) * 4}, "2000-01-01", [("E1", "errore", "x")]),
            "errore concorde": ({"E1": ("errore",) * 4}, "2000-01-01", [("E1", "non_errore", "x")]),
            "esito fuori elenco": ({"E1": ("errore", "errore", "errore", "non_decidibile")}, "2000-01-01",
                                   [("E1", "discorde", "x")]),
            "nota vuota": ({"E1": ("errore", "errore", "errore", "non_decidibile")}, "2000-01-01", [("E1", "errore", " ")]),
            "termine dopo la Gazzetta": ({"E1": ("errore", "errore", "errore", "non_decidibile")}, "2000-03-01",
                                         [("E1", "errore", "x")]),
        }
        for nome, (verdetti, termine, righe) in casi.items():
            with self.subTest(nome):
                a = self.prepara(verdetti, termine=termine)
                self.assertNotEqual(self.esegui(*a, precedente=self.precedente(righe)).returncode, 0, nome)
                self.assertFalse(os.path.exists(a[2]), nome)

    def test_reiterazione_si_ferma(self):
        casi = [(r, "DECRETO-LEGGE 15 gennaio 2000, n. 1") for r in
                ([("E1", "2000-01-01")], [("E9", "1999-12-01")], [("E1", "1999-12-01")] * 2, [("E1", "01-12-1999")])]
        casi.append(([("E1", "1999-12-01")], "DECRETO 15 gennaio 2000, n. 1"))  # non è un decreto-legge
        for righe, atto in casi:
            with self.subTest(righe=righe, atto=atto):
                a = self.prepara({"E1": ("errore",) * 4}, atto=atto)
                self.assertNotEqual(self.esegui(*a, self.reiterazione(righe)).returncode, 0)
                self.assertFalse(os.path.exists(a[2]))
        a = self.prepara({"E1": ("errore",) * 4})
        vuota = tsv(COL_REIT, [("E1", "D.L.", "1999-12-01", "", PAGINA)])  # manca la legge che fa salvi gli effetti
        self.assertNotEqual(self.esegui(*a, vuota).returncode, 0)

    def esiti(self, out):
        with open(out, encoding="utf-8") as f:
            return {r["id"]: r["esito_caso"] for r in csv.DictReader(f, delimiter="\t")}

    def test_quattro_errore_date_giuste(self):
        a = self.prepara({"E1": ("errore",) * 4})
        self.assertEqual(self.esegui(*a).returncode, 0)
        self.assertEqual(self.esiti(a[2]), {"E1": "errore"})

    def test_quattro_errore_ma_termine_dopo_la_gazzetta(self):
        a = self.prepara({"E1": ("errore",) * 4}, termine="2000-03-01")
        self.assertEqual(self.esegui(*a).returncode, 0)
        self.assertEqual(self.esiti(a[2]), {"E1": "discorde"})

    def test_quattro_non_errore(self):
        a = self.prepara({"E1": ("non_errore",) * 4})
        self.assertEqual(self.esegui(*a).returncode, 0)
        self.assertEqual(self.esiti(a[2]), {"E1": "non_errore"})

    def test_tre_su_quattro_resta_discorde(self):
        a = self.prepara({"E1": ("errore", "errore", "errore", "non_decidibile"),
                          "E2": ("non_errore", "non_errore", "errore", "non_errore")})
        self.assertEqual(self.esegui(*a).returncode, 0)
        self.assertEqual(self.esiti(a[2]), {"E1": "discorde", "E2": "discorde"})

    def test_blocco_di_codice_ignorato(self):
        a = self.prepara({"E1": ("errore",) * 4})
        p = os.path.join(a[1], "neon", "neon_1.tsv")
        with open(p, encoding="utf-8") as f:
            t = f.read()
        with open(p, "w", encoding="utf-8") as f:
            f.write("```tsv\n" + t + "```\n")
        self.assertEqual(self.esegui(*a).returncode, 0)
        self.assertEqual(self.esiti(a[2]), {"E1": "errore"})

    def test_si_ferma(self):
        casi = {
            "caso mancante": self.prepara({"E1": ("errore",) * 4, "E2": ("errore",) * 4}),
            "valore fuori elenco": self.prepara({"E1": ("errore", "errore", "errore", "forse")}),
            "numero ripetuto": self.prepara({"E1": ("errore",) * 4}, righe_extra={"astra": riga(1, "errore")}),
            "numero sconosciuto": self.prepara({"E1": ("errore",) * 4}, righe_extra={"glm54": riga(9, "errore")}),
        }
        # «caso mancante»: si toglie la riga di E2 a un lettore.
        p = os.path.join(casi["caso mancante"][1], "grok47", "grok47_1.tsv")
        with open(p, encoding="utf-8") as f:
            righe = f.readlines()
        with open(p, "w", encoding="utf-8") as f:
            f.writelines(righe[:-1])
        for nome, a in casi.items():
            with self.subTest(nome):
                r = self.esegui(*a)
                self.assertNotEqual(r.returncode, 0, nome)
                self.assertFalse(os.path.exists(a[2]), nome)


class Gruppo(unittest.TestCase):
    def test_data_e_gruppo(self):
        sys.path.insert(0, QUI)
        import aggiudica
        self.assertEqual(aggiudica.data_atto("DECRETO 7 febbraio 2006, n. 112 Modalità"), "2006-02-07")
        self.assertEqual(aggiudica.data_atto("LEGGE 5 gennaio 1994, n. 37"), "1994-01-05")
        self.assertEqual(aggiudica.data_atto("senza data"), "")
        self.assertEqual(aggiudica.gruppo("1993-12-30", "1994-01-05"), "termine_prima_dell_atto")
        self.assertEqual(aggiudica.gruppo("2006-02-28", "2006-02-07"), "termine_tra_atto_e_gazzetta")
        self.assertEqual(aggiudica.gruppo("2006-02-28", ""), "")


class Componi(unittest.TestCase):
    E = {"categoria": "termine_scaduto_alla_pubblicazione"}

    def test_regola(self):
        p = componi.proposta_per
        self.assertEqual(p(self.E, "confermato", {}, {}, None, None, {"esito_caso": "errore"})[0], "certo")
        r = p(self.E, "confermato", {}, {}, None, None, {"esito_caso": "errore", "controllo": "vista"})
        self.assertEqual(r[0], "certo")
        self.assertIn("testo precedente", r[1])
        for caso in ("non_errore", "discorde", "reiterazione_possibile"):
            r = p(self.E, "confermato", {}, {}, None, None, {"esito_caso": caso})
            self.assertEqual(r[0], "probabile")
            self.assertIn(caso, r[1])
        self.assertEqual(p(self.E, "confermato", {}, {}, None, None, None)[0], "probabile")
        # Una lettura «errore» non salva un errore che non è più nel testo vigente.
        self.assertEqual(p(self.E, "non_confermato", {}, {}, None, None, {"esito_caso": "errore"})[0], "superato")

    COL = ["id", "esito_caso", "termine", "pubblicazione", "verdetto_astra", "verdetto_glm54", "verdetto_grok47",
           "verdetto_neon", "controllo"]

    def scrivi(self, righe):
        """righe: (id, esito) oppure (id, esito, {colonna: valore}); di base quattro «errore» e date giuste."""
        out = []
        for r in righe:
            d = {"termine": "2000-01-01", "pubblicazione": "2000-02-01", "controllo": "",
                 **{f"verdetto_{x}": "errore" for x in LETTORI}, **(r[2] if len(r) > 2 else {})}
            out.append([r[0], r[1]] + [d[c] for c in self.COL[2:]])
        return tsv(self.COL, out)

    def test_leggi_termini(self):
        per_id = {"E1": self.E, "E2": {"categoria": "parola_ripetuta"}}
        self.assertEqual(componi.leggi_termini(self.scrivi([("E1", "errore")]), per_id)["E1"]["esito_caso"], "errore")
        self.assertEqual(componi.leggi_termini(self.scrivi([("E1", "reiterazione_possibile")]), per_id)["E1"]
                         ["esito_caso"], "reiterazione_possibile")
        # Un errore con un lettore diverso passa solo con il controllo sul testo precedente.
        tre = {"verdetto_neon": "non_decidibile"}
        self.assertEqual(componi.leggi_termini(self.scrivi([("E1", "errore", {**tre, "controllo": "vista"})]), per_id)
                         ["E1"]["esito_caso"], "errore")
        for righe in ([("E1", "errore"), ("E1", "errore")], [("E1", "forse")], [("E2", "errore")],
                      [("E9", "errore")], [("E1", "errore", tre)], [("E1", "errore", {**tre, "controllo": " "})],
                      [("E1", "errore", {"termine": "2000-03-01"})], [("E1", "errore", {"pubblicazione": ""})]):
            with self.subTest(righe=righe), self.assertRaises(SystemExit):
                componi.leggi_termini(self.scrivi(righe), per_id)
        # Una tabella con le sole colonne id ed esito_caso non basta per un errore.
        with self.assertRaises(SystemExit):
            componi.leggi_termini(tsv(["id", "esito_caso"], [("E1", "errore")]), per_id)

if __name__ == "__main__":
    unittest.main()
