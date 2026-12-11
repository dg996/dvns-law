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


def riga(n, verdetto, origine="questo_atto"):
    return f"{n}\t2000-01-01\t2000-02-01\tsi\t{origine}\t{verdetto}\tentro il 1 gennaio 2000\tnota {n}\n"


class Aggiudica(unittest.TestCase):
    def prepara(self, verdetti, termine="2000-01-01", data_gu="2000-02-01", righe_extra=None):
        """verdetti: {id: (v_astra, v_glm54, v_grok47, v_neon)}; ogni lettore ha n = posizione nell'elenco."""
        d = tempfile.mkdtemp()
        lavoro, risposte = os.path.join(d, "lavoro"), os.path.join(d, "risposte")
        os.makedirs(lavoro)
        ids = sorted(verdetti)
        ordine = {x: {str(n): i for n, i in enumerate(ids, 1)} for x in LETTORI}
        casi = {i: {"link": f"https://x/{i}", "atto": "A", "gu": "(GU)", "data_gu": data_gu, "dove": "",
                     "frase": f"frase {i}", "termine_segnalato": termine} for i in ids}
        with open(os.path.join(lavoro, "ordine.json"), "w", encoding="utf-8") as f:
            json.dump({"ordine": ordine, "casi": casi}, f)
        for k, x in enumerate(LETTORI):
            os.makedirs(os.path.join(risposte, x))
            corpo = "".join(riga(n, verdetti[i][k]) for n, i in enumerate(ids, 1))
            corpo += (righe_extra or {}).get(x, "")
            with open(os.path.join(risposte, x, f"{x}_1.tsv"), "w", encoding="utf-8") as f:
                f.write(TESTA + corpo)
        return lavoro, risposte, os.path.join(d, "out.tsv")

    def esegui(self, lavoro, risposte, out, reiterazione=None, precedente=None):
        extra = [reiterazione or self.reiterazione([])] + ([precedente] if precedente else [])
        return subprocess.run([sys.executable, os.path.join(QUI, "aggiudica.py"), lavoro, risposte, out] + extra,
                              capture_output=True, text=True)

    def reiterazione(self, righe):
        p = os.path.join(tempfile.mkdtemp(), "r.tsv")
        with open(p, "w", encoding="utf-8") as f:
            f.write("id\tgu_precedente\n" + "".join(f"{i}\t{g}\n" for i, g in righe))
        return p

    def test_reiterazione(self):
        a = self.prepara({"E1": ("errore",) * 4, "E2": ("errore",) * 4, "E3": ("non_errore",) * 4})
        r = self.esegui(*a, self.reiterazione([("E1", "1999-12-01"), ("E3", "1999-12-01")]))
        self.assertEqual(r.returncode, 0, r.stderr)
        # Solo un «errore» diventa reiterazione_possibile; un non_errore resta tale.
        self.assertEqual(self.esiti(a[2]), {"E1": "reiterazione_possibile", "E2": "errore", "E3": "non_errore"})

    def precedente(self, righe):
        p = os.path.join(tempfile.mkdtemp(), "p.tsv")
        with open(p, "w", encoding="utf-8") as f:
            f.write("id\tesito\tnota\n" + "".join(f"{i}\t{e}\t{n}\n" for i, e, n in righe))
        return p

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
        for righe in ([("E1", "2000-01-01")], [("E9", "1999-12-01")], [("E1", "1999-12-01")] * 2):
            with self.subTest(righe=righe):
                a = self.prepara({"E1": ("errore",) * 4})
                self.assertNotEqual(self.esegui(*a, self.reiterazione(righe)).returncode, 0)
                self.assertFalse(os.path.exists(a[2]))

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
        self.esegui(*a)
        self.assertEqual(self.esiti(a[2]), {"E1": "non_errore"})

    def test_tre_su_quattro_resta_discorde(self):
        a = self.prepara({"E1": ("errore", "errore", "errore", "non_decidibile"),
                          "E2": ("non_errore", "non_errore", "errore", "non_errore")})
        self.esegui(*a)
        self.assertEqual(self.esiti(a[2]), {"E1": "discorde", "E2": "discorde"})

    def test_blocco_di_codice_ignorato(self):
        a = self.prepara({"E1": ("errore",) * 4})
        p = os.path.join(a[1], "neon", "neon_1.tsv")
        with open(p, encoding="utf-8") as f:
            t = f.read()
        with open(p, "w", encoding="utf-8") as f:
            f.write("```tsv\n" + t + "```\n")
        self.assertEqual(self.esegui(*a).returncode, 0)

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

    def scrivi(self, righe):
        d = tempfile.mkdtemp()
        p = os.path.join(d, "t.tsv")
        with open(p, "w", encoding="utf-8") as f:
            f.write("id\tesito_caso\n" + "".join(f"{i}\t{e}\n" for i, e in righe))
        return p

    def test_leggi_termini(self):
        per_id = {"E1": self.E, "E2": {"categoria": "parola_ripetuta"}}
        self.assertEqual(componi.leggi_termini(self.scrivi([("E1", "errore")]), per_id)["E1"]["esito_caso"], "errore")
        self.assertEqual(componi.leggi_termini(self.scrivi([("E1", "reiterazione_possibile")]), per_id)["E1"]
                         ["esito_caso"], "reiterazione_possibile")
        for righe in ([("E1", "errore"), ("E1", "errore")], [("E1", "forse")], [("E2", "errore")],
                      [("E9", "errore")]):
            with self.subTest(righe=righe), self.assertRaises(SystemExit):
                componi.leggi_termini(self.scrivi(righe), per_id)


if __name__ == "__main__":
    unittest.main()
