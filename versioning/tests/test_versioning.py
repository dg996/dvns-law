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
from versioning.pipeline import init_sqlite, load_into_sqlite, query_commit_timeline, query_inverse_view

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

