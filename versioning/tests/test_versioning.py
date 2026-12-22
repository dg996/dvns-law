"""Test automatici per la pipeline di versioning e diff Akoma Ntoso."""

from __future__ import annotations

import base64
import gzip
import json
import tempfile
import unittest
from pathlib import Path

from versioning.diff_engine import (
    StoredNode,
    build_act_history,
    build_inverse_index,
    compute_node_hash,
    compute_word_diff,
)
from versioning.extract_akn import (
    VersionIndexEntry,
    deduplicate_and_sort_versions,
    parse_act_reference,
    parse_akn_bytes,
    read_xml_bytes,
    strip_editorial_markers,
)
from versioning.pipeline import (
    init_sqlite,
    load_into_sqlite,
    query_commit_timeline,
    query_inverse_view,
    run_pipeline,
    verify_sqlite,
)

SAMPLE_XML_V1 = b"""<?xml version="1.0" encoding="UTF-8"?>
<akomaNtoso xmlns="http://docs.oasis-open.org/legaldocml/ns/akn/3.0">
  <act name="monovigente">
    <meta>
      <identification source="#source">
        <FRBRWork><FRBRuri value="/akn/it/act/legge/stato/2024-12-30/207"/></FRBRWork>
        <FRBRExpression><FRBRdate date="2025-01-01" name=""/></FRBRExpression>
      </identification>
      <lifecycle source="#source">
        <eventRef date="2024-12-31" eId="eventRef_0" source="ro1"/>
      </lifecycle>
      <references source="#source">
        <original eId="ro1" href="/akn/it/act/legge/stato/2024-12-30/207/!main" showAs="Originale"/>
      </references>
    </meta>
    <body>
      <article eId="art_1">
        <num>Art. 1.</num>
        <heading>Disposizioni generali</heading>
        <paragraph eId="art_1__para_1">
          <num>1.</num>
          <content><p>Il contributo massimo e pari a 100 euro per ciascun beneficiario.</p></content>
          <mod><quotedStructure><article eId="art_quoted_99"><num>Art. 99.</num><paragraph eId="art_quoted_99__para_1"><content><p>Testo citato da ignorare.</p></content></paragraph></article></quotedStructure></mod>
        </paragraph>
        <paragraph eId="art_1__para_2">
          <num>2.</num>
          <content><p>La domanda si presenta entro il 30 giugno.</p></content>
        </paragraph>
      </article>
    </body>
    <attachments>
      <attachment>
        <doc name="Allegato A-art. 1">
          <mainBody>
            <paragraph><content><p>Art. 1. (Ambito) Testo iniziale dell'allegato.</p></content></paragraph>
            <paragraph><content><p>--------------- AGGIORNAMENTO (1) Nota editoriale da escludere.</p></content></paragraph>
          </mainBody>
        </doc>
      </attachment>
    </attachments>
  </act>
</akomaNtoso>
"""

SAMPLE_XML_V2 = b"""<?xml version="1.0" encoding="UTF-8"?>
<akomaNtoso xmlns="http://docs.oasis-open.org/legaldocml/ns/akn/3.0">
  <act name="monovigente">
    <meta>
      <identification source="#source">
        <FRBRWork><FRBRuri value="/akn/it/act/legge/stato/2024-12-30/207"/></FRBRWork>
        <FRBRExpression><FRBRdate date="2025-03-01" name=""/></FRBRExpression>
      </identification>
      <lifecycle source="#source">
        <eventRef date="2024-12-31" eId="eventRef_0" source="ro1"/>
        <eventRef date="2025-02-28" eId="eventRef_1" source="rp1"/>
      </lifecycle>
      <analysis source="#source">
        <passiveModifications>
          <textualMod eId="pmod_1" type="substitution">
            <source href="/akn/it/act/DECRETO-LEGGE/stato/2025-02-28/19/!main"/>
            <destination href="#art_1__para_1"/>
            <new><p>Il contributo massimo e pari a 250 euro per ciascun beneficiario.</p></new>
          </textualMod>
        </passiveModifications>
      </analysis>
      <references source="#source">
        <original eId="ro1" href="/akn/it/act/legge/stato/2024-12-30/207/!main" showAs="Originale"/>
        <passiveRef eId="rp1" href="/akn/it/act/DECRETO-LEGGE/stato/2025-02-28/19/!main" showAs=""/>
      </references>
    </meta>
    <body>
      <article eId="art_1">
        <num>Art. 1.</num>
        <heading>Disposizioni generali</heading>
        <paragraph eId="art_1__para_1">
          <num>1.</num>
          <content><p>Il contributo massimo e pari a 250 euro per ciascun beneficiario residente.</p></content>
        </paragraph>
        <paragraph eId="art_1__para_3">
          <num>3.</num>
          <content><p>Nuovo comma aggiunto dal decreto.</p></content>
        </paragraph>
      </article>
    </body>
    <attachments>
      <attachment>
        <doc name="Allegato A-art. 1">
          <mainBody>
            <paragraph><content><p>Art. 1. (Ambito) Testo aggiornato dell'allegato.</p></content></paragraph>
          </mainBody>
        </doc>
      </attachment>
    </attachments>
  </act>
</akomaNtoso>
"""


class VersioningPipelineTests(unittest.TestCase):
    def test_parse_akn_excludes_quoted_and_resolves_metadata(self) -> None:
        v1 = parse_akn_bytes(SAMPLE_XML_V1)
        keys = [n.node_key for n in v1.nodes]
        self.assertIn("art_1", keys)
        self.assertIn("art_1__para_1", keys)
        self.assertIn("art_1__para_2", keys)
        self.assertIn("att:allegato_a_art_1", keys)
        # Articoli citati dentro <quotedStructure> devono essere esclusi
        self.assertNotIn("art_quoted_99", keys)
        # Nota AGGIORNAMENTO esclusa dal testo normativo e conteggiata a parte
        self.assertEqual(v1.editorial_notes_count, 1)

        v2 = parse_akn_bytes(SAMPLE_XML_V2)
        self.assertEqual(len(v2.events), 2)
        self.assertEqual(v2.events[1].source_label, "D.L. 28/02/2025, n. 19")
        self.assertEqual(len(v2.textual_mods), 1)
        self.assertEqual(v2.textual_mods[0].mod_type, "substitution")

    def test_base64_gzip_xml_fallback(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            p = Path(tmp) / "encoded.xml.gz"
            with gzip.open(p, "wb") as gz:
                gz.write(base64.b64encode(SAMPLE_XML_V1))
            raw = read_xml_bytes(p)
            self.assertTrue(raw.startswith(b"<?xml"))
            parsed = parse_akn_bytes(raw)
            self.assertGreaterEqual(len(parsed.nodes), 3)

    def test_deduplicate_and_sort_versions(self) -> None:
        entries = [
            VersionIndexEntry("X", "VIGENZA_2025-03-01_V2", "p2", "sha2", False, "2025-03-01", 2, "", "", "", "", "", "", ""),
            VersionIndexEntry("X", "ORIGINALE_V0", "p0", "sha0", True, None, 0, "", "", "", "", "", "", ""),
            VersionIndexEntry("X", "VIGENZA_2025-03-01_V0", "p2_dup", "sha2", False, "2025-03-01", 999999, "", "", "", "", "", "", ""),
            VersionIndexEntry("X", "ORIGINALE_V0", "p0", "sha0", True, None, 0, "", "", "", "", "", "", ""),
        ]
        ordered = deduplicate_and_sort_versions(entries)
        self.assertEqual([e.tag for e in ordered], ["ORIGINALE_V0", "VIGENZA_2025-03-01_V2"])

    def test_word_diff_and_content_addressed_sqlite(self) -> None:
        hunks, w_add, w_del = compute_word_diff("contributo pari a 100 euro", "contributo pari a 250 euro netti")
        self.assertEqual(w_del, 1)
        self.assertEqual(w_add, 2)
        self.assertTrue(any(op == "del" and "100" in txt for op, txt in hunks))
        self.assertTrue(any(op == "ins" and "250" in txt for op, txt in hunks))

        h1 = compute_node_hash("paragraph", "1.", "", "testo identico")
        h2 = compute_node_hash("paragraph", "1.", "", "testo identico")
        self.assertEqual(h1, h2)

        e1 = VersionIndexEntry("24G00229", "ORIGINALE_V0", "p1", "sha1", True, None, 0, "", "", "", "Manovra 2025", "LEGGE", "2024-12-30", "2024-12-31")
        e2 = VersionIndexEntry("24G00229", "VIGENZA_2025-03-01_V1", "p2", "sha2", False, "2025-03-01", 1, "", "", "", "Manovra 2025", "LEGGE", "2024-12-30", "2024-12-31")
        node_store: dict[str, StoredNode] = {}
        res = build_act_history("24G00229", [(e1, parse_akn_bytes(SAMPLE_XML_V1)), (e2, parse_akn_bytes(SAMPLE_XML_V2))], node_store)

        self.assertEqual(len(res.commits), 2)
        mod_commit = res.commits[1]
        self.assertEqual(mod_commit.commit_type, "modification")
        self.assertEqual(mod_commit.nodes_added, 1)
        self.assertEqual(mod_commit.nodes_removed, 1)
        self.assertEqual(mod_commit.nodes_modified, 2)  # art_1__para_1 + att:allegato_a_art_1
        self.assertEqual(len(mod_commit.sources), 1)
        self.assertEqual(mod_commit.sources[0].source_label, "D.L. 28/02/2025, n. 19")

        inv = build_inverse_index([res])
        self.assertIn("/akn/it/act/decreto_legge/stato/2025-02-28/19", inv)

        with tempfile.TemporaryDirectory() as tmp:
            db_path = Path(tmp) / "test.sqlite"
            conn = init_sqlite(db_path)
            load_into_sqlite(conn, [res], node_store)
            timeline = query_commit_timeline(conn, "24G00229", limit=5)
            self.assertEqual(len(timeline), 2)
            self.assertEqual(timeline[0]["commit_type"], "modification")

            inv_rows = query_inverse_view(conn, "/akn/it/act/decreto_legge/stato/2025-02-28/19")
            self.assertEqual(len(inv_rows), 1)
            self.assertEqual(inv_rows[0]["act_codice"], "24G00229")
            conn.close()

    def test_parse_act_reference_formats(self) -> None:
        urn, label, key = parse_act_reference("/akn/it/act/DECRETO-LEGGE/stato/2026-11-30/220/!main")
        self.assertEqual(urn, "/akn/it/act/decreto_legge/stato/2026-11-30/220")
        self.assertEqual(label, "D.L. 30/11/2026, n. 220")
        self.assertEqual(key, ("DECRETO_LEGGE", "2026-11-30", "220"))

    def test_generated_reports_if_present(self) -> None:
        base_dir = Path(__file__).resolve().parent.parent
        report_path = base_dir / "mvp_report.json"
        samples_path = base_dir / "mvp_samples.json"
        if report_path.exists():
            rep = json.loads(report_path.read_text(encoding="utf-8"))
            self.assertEqual(rep["acts_count"], 11)
            self.assertEqual(len(rep["acts"]), 11)
            self.assertGreater(rep["totals"]["commits_total"], 100)
            self.assertGreater(rep["totals"]["dedup_ratio"], 10.0)
        if samples_path.exists():
            smp = json.loads(samples_path.read_text(encoding="utf-8"))
            self.assertEqual(len(smp["commit_diff_examples"]), 3)
            self.assertEqual(len(smp["inverse_view_examples"]), 2)


class EditorialMarkerTests(unittest.TestCase):
    def test_strips_double_markers_and_keeps_single_parentheses(self) -> None:
        self.assertEqual(
            strip_editorial_markers("limite del ((70 per cento)) del costo"),
            "limite del 70 per cento del costo",
        )
        self.assertEqual(
            strip_editorial_markers("lettera (a), comma (1) e (omissis) ((nuovo (b) testo))"),
            "lettera (a), comma (1) e (omissis) nuovo (b) testo",
        )
        self.assertEqual(strip_editorial_markers("art. 3, lettera b)"), "art. 3, lettera b)")
        self.assertEqual(strip_editorial_markers("art. 3 (b))"), "art. 3 (b))")
        self.assertEqual(strip_editorial_markers(""), "")

    def test_unbalanced_markers_and_punctuation_spacing(self) -> None:
        self.assertEqual(strip_editorial_markers("testo finale))"), "testo finale")
        self.assertEqual(strip_editorial_markers("((testo iniziale"), "testo iniziale")
        self.assertEqual(strip_editorial_markers("primo)) e ((secondo"), "primo e secondo")
        self.assertEqual(
            strip_editorial_markers("articoli 583, ((primo comma,)) secondo comma ((e terzo comma)) , e 585"),
            "articoli 583, primo comma, secondo comma e terzo comma, e 585",
        )
        self.assertEqual(strip_editorial_markers("a (( b )) ; c"), "a b; c")

    def test_marker_shift_produces_no_diff(self) -> None:
        v1 = _marker_xml("2025-01-01", "articoli 583, ((primo comma,)) secondo comma e terzo comma, e 585.", False)
        v2 = _marker_xml("2025-03-01", "articoli 583, primo comma, secondo comma ((e terzo comma,)) e 585.", True)
        p1, p2 = parse_akn_bytes(v1), parse_akn_bytes(v2)
        n1 = next(n for n in p1.nodes if n.node_key.endswith("para_1"))
        n2 = next(n for n in p2.nodes if n.node_key.endswith("para_1"))
        self.assertEqual(n1.text, n2.text)
        self.assertNotIn("((", n1.text)
        self.assertEqual(
            compute_node_hash(n1.node_type, n1.num, n1.heading, n1.text),
            compute_node_hash(n2.node_type, n2.num, n2.heading, n2.text),
        )

        e1 = VersionIndexEntry("24G00229", "ORIGINALE_V0", "p1", "sha1", True, None, 0, "", "", "", "Manovra 2025", "LEGGE", "2024-12-30", "2024-12-31")
        e2 = VersionIndexEntry("24G00229", "VIGENZA_2025-03-01_V1", "p2", "sha2", False, "2025-03-01", 1, "", "", "", "Manovra 2025", "LEGGE", "2024-12-30", "2024-12-31")
        node_store: dict[str, StoredNode] = {}
        res = build_act_history("24G00229", [(e1, p1), (e2, p2)], node_store)
        self.assertEqual(len(res.commits), 2)
        commit = res.commits[1]
        self.assertEqual(commit.commit_type, "metadata_only")
        self.assertEqual(commit.nodes_modified + commit.nodes_added + commit.nodes_removed, 0)




class ProductionPipelineTests(unittest.TestCase):
    def _build_mini_corpus(self, root: Path, *, include_corrupt: bool = False) -> Path:
        (root / "nm").mkdir(parents=True, exist_ok=True)
        store = root / "store" / "normattiva"
        (store / "24G00229").mkdir(parents=True, exist_ok=True)
        (store / "24G00229" / "ORIGINALE_V0.xml").write_bytes(SAMPLE_XML_V1)
        (store / "24G00229" / "VIGENZA_2025-03-01_V1.xml").write_bytes(SAMPLE_XML_V2)

        rows = [
            {
                "codice": "24G00229",
                "tag": "ORIGINALE_V0",
                "storage_path": "normattiva/24G00229/ORIGINALE_V0.xml",
                "sha256": "sha_229_v0",
                "urn": "urn:nir:stato:legge:2024-12-30;207",
                "eli": "eli/id/2024/12/31/24G00229/ORIGINAL",
                "frbr": "/akn/it/act/legge/stato/2024-12-30/207",
                "titolo": "Legge di Bilancio 2025",
                "tipo": "LEGGE",
                "data": "2024-12-30",
                "gu_date": "2024-12-31",
            },
            {
                "codice": "24G00229",
                "tag": "VIGENZA_2025-03-01_V1",
                "storage_path": "normattiva/24G00229/VIGENZA_2025-03-01_V1.xml",
                "sha256": "sha_229_v1",
                "urn": "urn:nir:stato:legge:2024-12-30;207",
                "eli": "eli/id/2024/12/31/24G00229/VIGENZA",
                "frbr": "/akn/it/act/legge/stato/2024-12-30/207",
                "titolo": "Legge di Bilancio 2025",
                "tipo": "LEGGE",
                "data": "2024-12-30",
                "gu_date": "2024-12-31",
            },
        ]

        if include_corrupt:
            (store / "99G00001").mkdir(parents=True, exist_ok=True)
            (store / "99G00001" / "ORIGINALE_V0.xml.gz").write_bytes(b"not-a-valid-gzip-stream")
            rows.append(
                {
                    "codice": "99G00001",
                    "tag": "ORIGINALE_V0",
                    "storage_path": "normattiva/99G00001/ORIGINALE_V0.xml.gz",
                    "sha256": "sha_bad_v0",
                    "urn": "urn:nir:stato:legge:2025-01-01;1",
                    "eli": "",
                    "frbr": "/akn/it/act/legge/stato/2025-01-01/1",
                    "titolo": "Atto con XML corrotto",
                    "tipo": "LEGGE",
                    "data": "2025-01-01",
                    "gu_date": "2025-01-02",
                }
            )

        with (root / "nm" / "versioni.jsonl").open("w", encoding="utf-8") as fh:
            for r in rows:
                fh.write(json.dumps(r, ensure_ascii=False) + "\n")
        return root

    def test_law_current_nodes_stores_only_latest_version(self) -> None:
        e1 = VersionIndexEntry("24G00229", "ORIGINALE_V0", "p1", "sha1", True, None, 0, "", "", "", "Manovra 2025", "LEGGE", "2024-12-30", "2024-12-31")
        e2 = VersionIndexEntry("24G00229", "VIGENZA_2025-03-01_V1", "p2", "sha2", False, "2025-03-01", 1, "", "", "", "Manovra 2025", "LEGGE", "2024-12-30", "2024-12-31")
        node_store: dict[str, StoredNode] = {}
        p1, p2 = parse_akn_bytes(SAMPLE_XML_V1), parse_akn_bytes(SAMPLE_XML_V2)
        res = build_act_history("24G00229", [(e1, p1), (e2, p2)], node_store)

        with tempfile.TemporaryDirectory() as tmp:
            db_path = Path(tmp) / "curr.sqlite"
            conn = init_sqlite(db_path)
            load_into_sqlite(conn, [res], node_store)

            latest_vid = conn.execute(
                "SELECT id FROM law_versions WHERE act_codice = '24G00229' ORDER BY version_seq DESC LIMIT 1"
            ).fetchone()[0]
            curr_rows = conn.execute(
                "SELECT version_id, node_key FROM law_current_nodes WHERE act_codice = '24G00229'"
            ).fetchall()
            self.assertEqual(len(curr_rows), len(p2.nodes))
            self.assertTrue(all(r[0] == latest_vid for r in curr_rows))
            # Il comma 2 rimosso in V2 non deve comparire in law_current_nodes
            self.assertFalse(any("para_2" in r[1] for r in curr_rows))
            conn.close()

            vrep = verify_sqlite(db_path, expected_acts=1)
            self.assertTrue(vrep["passed"], vrep["failures"])

    def test_idempotent_resume_skips_completed_acts(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = self._build_mini_corpus(Path(tmp) / "corpus")
            db_path = Path(tmp) / "resume.sqlite"

            rep1 = run_pipeline(root, ["24G00229"], sqlite_out=db_path, workers=1, verbose=False)
            self.assertEqual(rep1["processed_ok"], 1)
            self.assertEqual(rep1["resumed_skipped"], 0)

            rep2 = run_pipeline(root, ["24G00229"], sqlite_out=db_path, workers=1, verbose=False)
            self.assertEqual(rep2["resumed_skipped"], 1)
            self.assertEqual(rep2["processed_ok"], 0)
            self.assertEqual(rep2["totals"]["commits_total"], 2)

            vrep = verify_sqlite(db_path, expected_acts=1)
            self.assertTrue(vrep["passed"], vrep["failures"])
            self.assertEqual(vrep["table_stats"]["law_acts"]["rows"], 1)
            self.assertEqual(vrep["table_stats"]["law_commits"]["rows"], 2)

    def test_corrupt_xml_logged_in_pipeline_errors_without_crashing(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = self._build_mini_corpus(Path(tmp) / "corpus", include_corrupt=True)
            db_path = Path(tmp) / "err.sqlite"

            rep = run_pipeline(root, None, sqlite_out=db_path, workers=2, verbose=False)
            self.assertEqual(rep["acts_count"], 2)
            self.assertEqual(rep["processed_ok"], 1)
            self.assertEqual(rep["processed_error"], 1)

            vrep = verify_sqlite(db_path, expected_acts=2)
            self.assertTrue(vrep["passed"], vrep["failures"])
            self.assertEqual(vrep["checks"]["coverage"]["acts_ok"], 1)
            self.assertEqual(vrep["checks"]["coverage"]["acts_error"], 1)
            self.assertEqual(vrep["checks"]["coverage"]["errors_total"], 1)
            self.assertEqual(vrep["checks"]["coverage"]["errors_by_type"][0]["stage"], "parse_xml")

    def test_verify_sqlite_catches_orphans_and_noop_diffs(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = self._build_mini_corpus(Path(tmp) / "corpus")
            db_path = Path(tmp) / "neg.sqlite"
            vrep_path = Path(tmp) / "verify_report.json"

            run_pipeline(root, ["24G00229"], sqlite_out=db_path, workers=1, verbose=False)
            clean = verify_sqlite(db_path, expected_acts=1, report_out=vrep_path)
            self.assertTrue(clean["passed"], clean["failures"])
            self.assertTrue(vrep_path.exists())
            self.assertIn("law_current_nodes", clean["table_stats"])

            # Inietta un nodo orfano e un diff modified con hash identici
            import sqlite3 as _sqlite3
            conn = _sqlite3.connect(str(db_path))
            conn.execute(
                "INSERT INTO law_nodes (node_hash, node_type, num, heading, text_body, char_len) VALUES ('orphan_h', 'paragraph', '99', '', 'orfano', 6)"
            )
            cid = conn.execute("SELECT id FROM law_commits WHERE commit_type = 'modification' LIMIT 1").fetchone()[0]
            existing_h = conn.execute("SELECT node_hash FROM law_current_nodes LIMIT 1").fetchone()[0]
            conn.execute(
                "INSERT INTO law_node_diffs (commit_id, act_codice, node_key, eid, node_type, change_type, old_node_hash, new_node_hash, word_diff, words_added, words_deleted) VALUES (?, '24G00229', 'k_noop', '', 'paragraph', 'modified', ?, ?, '[]', 0, 0)",
                (cid, existing_h, existing_h),
            )
            conn.commit()
            conn.close()

            broken = verify_sqlite(db_path, expected_acts=1)
            self.assertFalse(broken["passed"])
            self.assertFalse(broken["checks"]["zero_orphan_law_nodes"]["passed"])
            self.assertEqual(broken["checks"]["zero_orphan_law_nodes"]["orphan_nodes_count"], 1)
            self.assertFalse(broken["checks"]["zero_empty_modified_diffs"]["passed"])
            self.assertEqual(broken["checks"]["zero_empty_modified_diffs"]["empty_modified_count"], 1)


if __name__ == "__main__":
    unittest.main()


def _marker_xml(date: str, para_text: str, with_mod: bool) -> bytes:
    refs = '<original eId="ro1" href="/akn/it/act/legge/stato/2024-12-30/207/!main" showAs="Originale"/>'
    lifecycle = '<eventRef date="2024-12-31" eId="eventRef_0" source="ro1"/>'
    if with_mod:
        lifecycle += '<eventRef date="2025-02-28" eId="eventRef_1" source="rp1"/>'
        refs += '<passiveRef eId="rp1" href="/akn/it/act/DECRETO-LEGGE/stato/2025-02-28/19/!main" showAs=""/>'
    xml = f"""<?xml version="1.0" encoding="UTF-8"?>
<akomaNtoso xmlns="http://docs.oasis-open.org/legaldocml/ns/akn/3.0">
  <act name="monovigente">
    <meta>
      <identification source="#source">
        <FRBRWork><FRBRuri value="/akn/it/act/legge/stato/2024-12-30/207"/></FRBRWork>
        <FRBRExpression><FRBRdate date="{date}" name=""/></FRBRExpression>
      </identification>
      <lifecycle source="#source">{lifecycle}</lifecycle>
      <references source="#source">{refs}</references>
    </meta>
    <body>
      <article eId="art_1">
        <num>Art. 1.</num>
        <heading>Disposizioni generali</heading>
        <paragraph eId="art_1__para_1">
          <num>1.</num>
          <content><p>{para_text}</p></content>
        </paragraph>
      </article>
    </body>
  </act>
</akomaNtoso>
"""
    return xml.encode("utf-8")

