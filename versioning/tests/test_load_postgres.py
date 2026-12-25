"""Test del caricamento su Postgres. Quello completo gira solo con psql e TEST_DATABASE_URL (un DB vuoto)."""

from __future__ import annotations

import os
import shutil
import sqlite3
import tempfile
import unittest
from pathlib import Path

from versioning import load_postgres as lp
from versioning.pipeline import SQLITE_SCHEMA

NASTY = "a\tb\nc\\d\r\\. \\N \"q\" \u00e8 \u20ac \x01\x02"


def make_db(path: Path) -> None:
    conn = sqlite3.connect(path)
    conn.executescript(SQLITE_SCHEMA)
    conn.execute("INSERT INTO law_acts (codice, titolo, data_atto) VALUES ('X', ?, '2001-02-03'), ('Y', '\\.', NULL)", (NASTY,))
    conn.execute("INSERT INTO law_versions (id, act_codice, tag, is_original, version_seq, xml_sha256) VALUES (7, 'X', 'O', 1, 0, 'h')")
    conn.execute("INSERT INTO law_nodes VALUES ('n1', 'paragraph', '1', '', ?, 5)", (NASTY,))
    conn.execute("INSERT INTO law_current_nodes VALUES ('X', 7, 'k', 'n1', '', 0)")
    conn.execute("INSERT INTO law_commits (id, commit_hash, act_codice, version_id, commit_type, summary) VALUES (9, 'c', 'X', 7, 'initial', 's')")
    conn.execute("INSERT INTO law_node_diffs (id, commit_id, act_codice, node_key, node_type, change_type, new_node_hash, word_diff)"
                 " VALUES (4, 9, 'X', 'k', 'paragraph', 'added', 'n1', ?)", ('[["+", "a\\nb \u00e8"]]',))
    conn.commit()
    conn.close()


class LoadPostgresTest(unittest.TestCase):
    def setUp(self) -> None:
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.db = Path(tmp.name) / "t.sqlite"
        make_db(self.db)

    def test_copy_line_escapes(self) -> None:
        self.assertEqual(lp.copy_line(("a\tb\\", None, 3, "")), "a\\tb\\\\\t\\N\t3\t\n")

    def test_password_not_in_command_and_decoded(self) -> None:
        env = lp.pg_env("postgresql://u.ref:p%40ss@h.example:6543/db?sslmode=require")
        self.assertEqual([env[k] for k in ("PGUSER", "PGPASSWORD", "PGHOST", "PGPORT", "PGDATABASE", "PGSSLMODE")],
                         ["u.ref", "p@ss", "h.example", "6543", "db", "require"])
        with self.assertRaises(lp.LoadError):
            lp.pg_env("https://h.example/db")

    def test_check_source_rejects_what_postgres_rejects(self) -> None:
        conn = sqlite3.connect(self.db)
        self.addCleanup(conn.close)
        self.assertEqual(lp.check_source(conn)["law_acts"], 2)
        for sql in ("UPDATE law_acts SET data_atto = '2001-02-30' WHERE codice = 'X'",
                    "UPDATE law_acts SET titolo = 'a' || char(0) || 'b' WHERE codice = 'X'",
                    "UPDATE law_node_diffs SET word_diff = '[broken'"):
            conn.execute(sql)
            with self.assertRaises(lp.LoadError, msg=sql):
                lp.check_source(conn)
            conn.rollback()

    @unittest.skipUnless(shutil.which("psql") and os.environ.get("TEST_DATABASE_URL"), "serve un Postgres di prova")
    def test_full_load(self) -> None:
        url = os.environ["TEST_DATABASE_URL"]
        for apply_migration in (True, False):  # il secondo giro non deve cambiare nulla
            report = lp.load(self.db, url, apply_migration=apply_migration)
            self.assertTrue(report["passed"], report)
            self.assertEqual(report["acts_compared"], 2)


if __name__ == "__main__":
    unittest.main()
