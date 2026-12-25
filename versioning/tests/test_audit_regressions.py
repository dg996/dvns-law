"""Test di regressione per i casi emersi nell'audit del 22/12/2026 sui campioni reali del corpus."""

from __future__ import annotations

import json
import sqlite3
import tempfile
import unittest
from pathlib import Path

from versioning.check_text_coverage import coverage_of
from versioning.diff_engine import (
    CommitSourceRecord,
    StoredNode,
    build_act_history,
    build_commit_summary,
    compute_effective_date,
    compute_node_hash,
    compute_word_diff,
    is_repeal_text,
)
from versioning.extract_akn import (
    VersionIndexEntry,
    build_act_codice_lookup,
    clean_node_text,
    deduplicate_and_sort_versions,
    load_act_versions,
    parse_akn_bytes,
    _valid_date,
    act_identity,
    parse_version_tag,
    split_act_ids,
    strip_editorial_markers,
)
from versioning.pipeline import init_sqlite, load_into_sqlite, run_pipeline, verify_sqlite

NS = 'xmlns="http://docs.oasis-open.org/legaldocml/ns/akn/3.0"'


def _xml(body: str, *, lifecycle: str = "", refs: str = "", analysis: str = "", attachments: str = "") -> bytes:
    return f"""<?xml version="1.0" encoding="UTF-8"?>
<akomaNtoso {NS}><act name="x"><meta>
<identification source="#s"><FRBRWork><FRBRuri value="/akn/it/act/legge/stato/2020-01-01/1"/></FRBRWork></identification>
<lifecycle source="#s"><eventRef date="2020-01-02" eId="e0" source="#ro1"/>{lifecycle}</lifecycle>
{analysis}
<references source="#s"><original eId="ro1" href="/akn/it/act/legge/stato/2020-01-01/1/!main" showAs="Originale"/>{refs}</references>
</meta><body>{body}</body>{attachments}</act></akomaNtoso>""".encode("utf-8")


def _art(text: str, *, num: str = "Art. 1.", heading: str = "Oggetto", eid: str = "art_1", extra: str = "") -> str:
    return (
        f'<article eId="{eid}"><num>{num}</num><heading>{heading}</heading>'
        f'<paragraph eId="{eid}__para_1"><num>1.</num><content><p>{text}</p></content></paragraph>{extra}</article>'
    )


def _entry(tag: str, vigenza: str | None, seq: int) -> VersionIndexEntry:
    return VersionIndexEntry(
        "20G00001", tag, f"p{seq}", f"sha{seq}", vigenza is None, vigenza, seq, "", "", "", "Atto di prova", "LEGGE",
        "2020-01-01", "2020-01-02",
    )


def _history(*xmls: bytes, vigenze: list[str | None] | None = None, snapshot: bool = False):
    vigenze = vigenze or [None] + [f"202{i}-06-01" for i in range(1, len(xmls))]
    pairs = []
    for i, x in enumerate(xmls):
        num = 0 if snapshot else i
        tag = "ORIGINALE_V0" if vigenze[i] is None else f"VIGENZA_{vigenze[i]}_V{num}"
        pairs.append((_entry(tag, vigenze[i], parse_version_tag(tag)[2]), parse_akn_bytes(x)))
    store: dict[str, StoredNode] = {}
    return build_act_history("20G00001", pairs, store), store


class NormalizationTests(unittest.TestCase):
    def test_whitespace_only_change_is_not_a_diff(self) -> None:
        # Campione 5: "forestali[+ +], d'intesa" e campione 11: "l[- -]'European"
        res, _ = _history(_xml(_art("Il Ministro forestali, d'intesa con la Conferenza")),
                          _xml(_art("Il Ministro forestali , d'intesa  con la\u00a0Conferenza")))
        self.assertEqual(res.commits[1].commit_type, "metadata_only")
        self.assertEqual(strip_editorial_markers("forestali , d'intesa"), "forestali, d'intesa")
        self.assertEqual(
            compute_node_hash("point", "", "", "con l'European Group"),
            compute_node_hash("point", "", "", "con l 'European Group"),
        )

    def test_markers_in_num_do_not_change_hash(self) -> None:
        res, _ = _history(_xml(_art("Testo.", num="((Art. 2-bis.", eid="art_2-bis")),
                          _xml(_art("Testo.", num="Art. 2-bis.", eid="art_2-bis")))
        self.assertEqual(res.commits[1].commit_type, "metadata_only")

    def test_trailing_note_anchors_removed(self) -> None:
        # Campione 19 "[+(+]24[+)+]", campione 1 "[+ 355+]", campione 4 "[+ 22+]"
        self.assertEqual(clean_node_text("fatte salve le ipotesi dell'uso civico. ((24))"), "fatte salve le ipotesi dell'uso civico.")
        self.assertEqual(clean_node_text("fatte salve le ipotesi dell'uso civico. (24)"), "fatte salve le ipotesi dell'uso civico.")
        self.assertEqual(clean_node_text("salvo che siano marito e moglie. 355"), "salvo che siano marito e moglie.")
        self.assertEqual(clean_node_text("a decorrere dall'anno 2026. 22"), "a decorrere dall'anno 2026.")
        # Abbreviazioni e numeri veri restano
        self.assertEqual(clean_node_text("di cui alla tabella n. 5"), "di cui alla tabella n. 5")
        self.assertEqual(clean_node_text("ai sensi dell'art. 3"), "ai sensi dell'art. 3")
        self.assertEqual(clean_node_text("e' fissato in euro 100"), "e' fissato in euro 100")

    def test_note_all_art_removed(self) -> None:
        # Campione 18
        self.assertEqual(
            clean_node_text("Nota all'art. 3: - Per il riferimento all'art. 3, commi 2-bis e 3, si veda la nota all'art. 1."),
            "",
        )

    def test_authorial_note_excluded(self) -> None:
        p = parse_akn_bytes(_xml(_art('Testo del comma<authorialNote><p>nota 24</p></authorialNote> finale.')))
        para = next(n for n in p.nodes if n.node_key == "art_1__para_1")
        self.assertEqual(para.text, "Testo del comma finale.")

    def test_multi_paragraph_aggiornamento_excluded_from_attachment(self) -> None:
        att = """<attachments><attachment><doc name="codice-art. 294"><mainBody>
<paragraph><content><p>Art. 294. (Pluralita' di adottati) E' ammessa l'adozione di piu' persone.</p></content></paragraph>
<paragraph><content><p>--------------- AGGIORNAMENTO (355)</p></content></paragraph>
<paragraph><content><p>Il D.L. 23 ottobre 2026, n. 193 ha disposto (con l'art. 5, comma 1) che la presente modifica si applica dal 2027.</p></content></paragraph>
</mainBody></doc></attachment></attachments>"""
        p = parse_akn_bytes(_xml("", attachments=att))
        doc = next(n for n in p.nodes if n.node_type == "attachment_doc")
        self.assertNotIn("ha disposto", doc.text)
        self.assertNotIn("AGGIORNAMENTO", doc.text)

    def test_points_directly_under_article_are_extracted(self) -> None:
        body = ('<article eId="art_1"><num>Art. 1</num><list><point eId="art_1__point_a"><num>a)</num>'
                '<content><p>testo lettera a</p></content></point></list></article>')
        p = parse_akn_bytes(_xml(body))
        self.assertIn(("art_1__point_a", "testo lettera a"), [(n.node_key, n.text) for n in p.nodes])

    def test_body_without_articles_is_kept(self) -> None:
        p = parse_akn_bytes(_xml("<hcontainer><content><p>Vittorio Emanuele III dispone quanto segue.</p></content></hcontainer>"))
        self.assertEqual([(n.node_key, n.text) for n in p.nodes], [("body_text", "Vittorio Emanuele III dispone quanto segue.")])

    def test_aggiornamento_notes_inside_body_nodes_removed(self) -> None:
        # Run v3, Q19: 14.234 nodi con note AGGIORNAMENTO nel corpo dell'atto o in coda agli allegati
        self.assertEqual(clean_node_text(
            "partire. 1 ------------ AGGIORNAMENTO (1) La Corte Costituzionale ha dichiarato"), "partire.")
        self.assertEqual(clean_node_text(
            "secondo comma. 171 --------------- AGGIORNAMENTO (113a) Il D.L. 14 marzo 2005"), "secondo comma.")
        self.assertEqual(clean_node_text("cita l'AGGIORNAMENTO del catasto"), "cita l'AGGIORNAMENTO del catasto")
        # Run v4b, residui di Q19: minuscolo dopo i trattini, lettera maiuscola, avvertenza sulle note
        self.assertEqual(clean_node_text(
            "non riconoscibili. --------------- Aggiornamento (89) Il D.L. 13 giugno 2023"), "non riconoscibili.")
        self.assertEqual(clean_node_text("annuale. ---------------- AGGIORNAMENTO (15A) Il D.P.R."), "annuale.")
        self.assertEqual(clean_node_text(
            "n. 537. Avvertenza: Il testo delle note qui pubblicato e' stato redatto"), "n. 537.")
        legit = "addestramento e aggiornamento (di seguito istituti di istruzione) di cui"
        self.assertEqual(clean_node_text(legit), legit)
        nota = "<paragraph><content><p>--------------- AGGIORNAMENTO (28) La L. 30 dicembre 1991, n. 413 ha disposto.</p></content></paragraph>"
        p = parse_akn_bytes(_xml(_art("Testo del comma.") .replace("</article>", nota + "</article>")))
        self.assertEqual([n.text for n in p.nodes if n.node_type == "paragraph"], ["Testo del comma."])

    def test_trailing_note_anchor_sequences_removed(self) -> None:
        # Run v3, campione 9: "comma 6. (65) 91" -> "comma 6. (65) (91)" era l'unico cambiamento
        self.assertEqual(clean_node_text("fissate dal comma 6. (65) 91"), "fissate dal comma 6.")
        self.assertEqual(clean_node_text("fissate dal comma 6. (65) (91)"), "fissate dal comma 6.")
        self.assertEqual(clean_node_text("ai sensi dell'art. 3"), "ai sensi dell'art. 3")

    def test_regexes_stay_linear_on_adversarial_text(self) -> None:
        # Run v4: _TRAILING_NOTE_ANCHOR_RE andava in backtracking esponenziale sulle tabelle numeriche
        # di 001G0509 ("cap. 7421) 51129 51129 51646 - - 3 Legge n.") e bloccava tutti i worker
        import re as _re
        import time as _time

        import versioning.diff_engine as _de
        import versioning.extract_akn as _ea

        grok = "Fondo incentivi alle imprese cap. 7421) " + "51129 " * 300 + "- - 3 Legge n. "
        t0 = _time.perf_counter()
        self.assertEqual(clean_node_text(grok), clean_node_text(grok))
        p = parse_akn_bytes(_xml(_art(grok * 20)))
        self.assertEqual(len(p.nodes), 2)
        self.assertLess(_time.perf_counter() - t0, 2.0)

        units = ["51129 ", "1 ", "(1) ", "((", "))", ". ", "1.", "--- ", "'", "  ", " ,", "( ", "x" * 200 + ". "]
        for mod in (_ea, _de):
            for name, pat in vars(mod).items():
                if not isinstance(pat, _re.Pattern):
                    continue
                for u in units:
                    for tail in ("", " -", ". 12"):
                        text = "parola. " + u * 3000 + tail
                        t0 = _time.perf_counter()
                        pat.search(text)
                        pat.sub("", text)
                        self.assertLess(_time.perf_counter() - t0, 0.5, f"{mod.__name__}.{name} lenta su {u!r}")

    def test_html_error_page_is_an_error_not_an_empty_act(self) -> None:
        with self.assertRaises(ValueError):
            parse_akn_bytes(b"<html><body>Servizio non disponibile</body></html>")
        with self.assertRaises(ValueError):
            parse_akn_bytes(f"<akomaNtoso {NS}/>".encode())

    def test_truncated_xml_is_flagged_as_recovered(self) -> None:
        x = _xml(_art("testo comma uno")).decode()[:-60].encode()
        p = parse_akn_bytes(x)
        self.assertTrue(p.recovered)
        self.assertTrue(p.recover_error)
        self.assertFalse(parse_akn_bytes(_xml(_art("ok"))).recovered)


class DiffTests(unittest.TestCase):
    def test_heading_change_is_visible(self) -> None:
        res, _ = _history(_xml(_art("Testo.", heading="Oggetto")), _xml(_art("Testo.", heading="Oggetto e finalita")))
        d = next(d for d in res.commits[1].diffs if d.node_key == "art_1")
        self.assertEqual(d.change_type, "modified")
        self.assertEqual(d.meta_diff, {"heading": ["Oggetto", "Oggetto e finalita"]})

    def test_full_repeal_is_one_block(self) -> None:
        # Campioni 6, 7, 9, 10, 12, 14, 15, 16
        old = "Per le precedenze nelle funzioni Pubbliche della Colonia Eritrea si segue l'ordine indicato nelle categorie seguenti."
        new = "((PROVVEDIMENTO ABROGATO DAL D.LGS. 13 DICEMBRE 2010, N. 212))"
        hunks, _, _ = compute_word_diff(old, strip_editorial_markers(new))
        self.assertEqual([h[0] for h in hunks], ["del", "ins"])
        res, _ = _history(_xml(_art(old)), _xml(_art(new)))
        commit = res.commits[1]
        self.assertEqual(commit.commit_type, "repeal")
        self.assertTrue(commit.summary.startswith("Abrogato 1 comma"))

    def test_small_edits_stay_word_level(self) -> None:
        hunks, w_add, w_del = compute_word_diff("contributo pari a 100 euro", "contributo pari a 250 euro netti")
        self.assertEqual((w_add, w_del), (2, 1))
        self.assertIn(["del", "100 "], hunks)

    def test_summary_grammar(self) -> None:
        from versioning.diff_engine import NodeDiffRecord

        def d(ct: str, nt: str) -> NodeDiffRecord:
            return NodeDiffRecord("k", "", nt, ct, None, None, None, 0, 0)

        diffs = [d("modified", "article"), d("added", "article")] + [d("added", "paragraph")] * 19
        srcs = [CommitSourceRecord(f"/u{i}", None, f"L. {i}", None, "lifecycle_delta") for i in range(3)]
        s = build_commit_summary("modification", 30, diffs, srcs)
        self.assertEqual(s, "Modificato 1 articolo; aggiunti 1 articolo e 19 commi (L. 0, L. 1 e 1 altro)")
        letters = [d("repealed", "point"), d("added", "point"), d("added", "point"), d("modified", "point"),
                   d("modified", "paragraph")]
        self.assertEqual(build_commit_summary("modification", 30, letters, []),
                         "Abrogata 1 lettera; modificati 1 comma e 1 lettera; aggiunte 2 lettere")


class SourceTests(unittest.TestCase):
    def test_effective_date_and_confidence_for_snapshot_versions(self) -> None:
        # Campione 7: ORIGINALE + snapshot 2026-01-07 con eventi 1904 e 2010
        lc = ('<eventRef date="1904-06-04" eId="e1" source="#rp1"/>'
              '<eventRef date="2010-12-15" eId="e2" source="#rp2"/>')
        refs = ('<passiveRef eId="rp1" href="/akn/it/act/regio_decreto/stato/1904-04-24/200/!main"/>'
                '<passiveRef eId="rp2" href="/akn/it/act/decreto_legislativo/stato/2010-12-13/212/!main"/>')
        res, _ = _history(_xml(_art("Testo originale.")), _xml(_art("Testo cambiato."), lifecycle=lc, refs=refs),
                          vigenze=[None, "2026-01-07"], snapshot=True)
        c = res.commits[1]
        self.assertEqual(c.vigenza_date, "2026-01-07")
        self.assertEqual((c.effective_date, c.date_precision), ("2010-12-15", "gazzetta"))
        self.assertEqual({s.confidence for s in c.sources}, {"medium"})

    def test_textual_mod_local_href_resolved_and_not_reattributed(self) -> None:
        refs = '<passiveRef eId="rp1" href="/akn/it/act/decreto_legge/stato/2021-03-01/5/!main"/>'
        mod = ('<analysis source="#s"><passiveModifications><textualMod eId="m1" type="substitution">'
               '<source href="#rp1"/><destination href="#art_1__para_1"/></textualMod></passiveModifications></analysis>')
        lc = '<eventRef date="2021-03-01" eId="e1" source="#rp1"/>'
        v1 = _xml(_art("Testo uno."))
        v2 = _xml(_art("Testo due."), lifecycle=lc, refs=refs, analysis=mod)
        v3 = _xml(_art("Testo tre."), lifecycle=lc, refs=refs, analysis=mod)
        res, _ = _history(v1, v2, v3, vigenze=[None, "2021-03-02", "2022-01-01"])
        s2 = res.commits[1].sources
        self.assertEqual([s.source_urn for s in s2], ["/akn/it/act/decreto_legge/stato/2021-03-01/5"])
        self.assertEqual(s2[0].confidence, "high")
        self.assertFalse(any(s.source_urn.startswith("#") for c in res.commits for s in c.sources))
        # La stessa textualMod (gia vista in v2) non viene riattribuita al commit v3
        self.assertFalse(any(s.match_method == "textual_mod" for s in res.commits[2].sources))

    def test_lifecycle_date_does_not_reach_before_previous_version(self) -> None:
        lc = '<eventRef date="2021-05-20" eId="e1" source="#rp1"/>'
        refs = '<passiveRef eId="rp1" href="/akn/it/act/decreto_legge/stato/2021-05-20/7/!main"/>'
        v1 = _xml(_art("Uno."), lifecycle=lc, refs=refs)
        v2 = _xml(_art("Due."), lifecycle=lc, refs=refs)
        res, _ = _history(v1, v1, v2, vigenze=[None, "2021-06-01", "2021-06-10"])
        # Evento del 20/05 anteriore alla vigenza precedente (01/06): niente fonte per il commit del 10/06
        self.assertEqual(res.commits[2].sources, [])


class SecondReviewTests(unittest.TestCase):
    """Errori trovati rileggendo tutto da zero: --verify non li vedeva perche confronta il DB con se stesso."""

    def test_numeric_values_at_end_are_not_note_anchors(self) -> None:
        for t in ("Numero dei posti in organico: 25", "Stipendio annuo lire: 1200 1500",
                  "Segretari di prima classe; 12", "Totale generale. 120 45"):
            self.assertEqual(clean_node_text(t), t)
        self.assertEqual(clean_node_text("la propria moglie. 355"), "la propria moglie.")
        self.assertEqual(clean_node_text("comma 6. (65) 91"), "comma 6.")

    def test_nota_all_art_in_attachment_does_not_truncate(self) -> None:
        t = "Art. 3 lire 5. Nota all'art. 3: tassa dovuta anche per le copie. Art. 4 lire 10"
        self.assertEqual(clean_node_text(t, attachment=True), t)
        self.assertEqual(clean_node_text(t), "Art. 3 lire 5.")

    def test_quoted_text_is_kept_in_containing_node(self) -> None:
        p = parse_akn_bytes(_xml(_art(
            "L'articolo 5 e' sostituito dal seguente: <mod><quotedStructure><article eId=\"q\"><num>Art. 5.</num>"
            "<paragraph><content><p>Testo nuovo.</p></content></paragraph></article></quotedStructure></mod>")))
        self.assertEqual([n.text for n in p.nodes],
                         ["", "L'articolo 5 e' sostituito dal seguente: Art. 5. Testo nuovo."])

    def test_line_breaks_do_not_glue_words(self) -> None:
        p = parse_akn_bytes(_xml(_art("prima riga<br/>seconda riga")))
        self.assertEqual(p.nodes[1].text, "prima riga seconda riga")

    def test_multi_paragraph_note_in_body_is_fully_removed(self) -> None:
        note = ("<paragraph><content><p>--- AGGIORNAMENTO (2) La Corte ha dichiarato:</p></content></paragraph>"
                "<paragraph><content><p>l'illegittimita' dell'art. 1.</p></content></paragraph>")
        p = parse_akn_bytes(_xml(_art("Testo.").replace("</article>", note + "</article>")))
        self.assertEqual([n.text for n in p.nodes], ["", "Testo."])

    def test_points_of_paragraph_without_own_text_are_kept(self) -> None:
        body = _art("Testo.").replace("</article>", "<paragraph><list><point eId='a'><num>a)</num><content>"
                                      "<p>lettera.</p></content></point></list></paragraph></article>")
        p = parse_akn_bytes(_xml(body))
        self.assertIn("lettera.", [n.text for n in p.nodes])

    def test_partial_repeal_is_not_a_repeal(self) -> None:
        self.assertFalse(is_repeal_text("Il Ministro provvede. PERIODO ABROGATO DAL D.LGS. 26 MARZO 2018, N. 32."))
        self.assertTrue(is_repeal_text("COMMA ABROGATO DAL D.LGS. 26 MARZO 2018, N. 32"))
        self.assertTrue(is_repeal_text("Convenzione-art. 1 PROVVEDIMENTO ABROGATO DAL D.LGS. 13 DICEMBRE 2010, N. 212"))

    def test_effective_date_is_vigenza_unless_snapshot(self) -> None:
        src = [CommitSourceRecord("u", None, "L. 15/2022", "2022-02-28", "lifecycle_delta", confidence="high")]
        def f(vig, snap=False, s=src):
            return compute_effective_date(s, vig, is_snapshot=snap)
        self.assertEqual(f("2022-03-01"), ("2022-03-01", "vigenza"))
        # Efficacia differita di anni: il testo unico del D.Lgs. 33/2025 vale dal 2027
        self.assertEqual(f("2027-01-01"), ("2027-01-01", "vigenza"))
        self.assertEqual(f("2026-01-07", snap=True), ("2022-02-28", "gazzetta"))
        self.assertEqual(f("2026-01-07", snap=True, s=[]), ("2026-01-07", "snapshot"))

    def test_return_to_previous_text_is_kept(self) -> None:
        def e(tag: str, sha: str) -> VersionIndexEntry:
            orig, vig, n = parse_version_tag(tag)
            return VersionIndexEntry("X", tag, tag, sha, orig, vig, n, "", "", "", "", "", "", "")
        got = deduplicate_and_sort_versions([
            e("ORIGINALE_V0", "a"), e("VIGENZA_2020-01-01_V1", "a"),
            e("VIGENZA_2021-01-01_V2", "b"), e("VIGENZA_2022-01-01_V3", "a")])
        self.assertEqual([v.sha256 for v in got], ["a", "b", "a"])

    def test_text_coverage_detects_lost_text(self) -> None:
        def kinds(xml: bytes) -> dict[str, list[str]]:
            out: dict[str, list[str]] = {}
            for kind, _, text in coverage_of(xml)["found"]:
                out.setdefault(kind, []).append(text)
            return out

        self.assertEqual(kinds(_xml(_art("Testo ((nuovo)) del comma."))), {})
        lost = kinds(_xml(_art("Uno.") + "<hcontainer><p>Testo fuori dagli articoli.</p></hcontainer>"))
        self.assertEqual(lost, {"lost": ["Testo fuori dagli articoli."]})
        self.assertEqual(kinds(_xml(_art("Il difensore civico vigila. (40)"))), {"anchor": [" (40)"]})
        # Una nota che comincia a meta frammento, con un <ref> e il paragrafo dopo, non e testo perso
        note = kinds(_xml(_art("Testo. ------- AGGIORNAMENTO (2) La <ref>L. 10 febbraio 1989, n.48</ref>, dispone.")))
        self.assertEqual(set(note), {"aggiornamento"})
        # ... ma il comma dell'articolo successivo si
        two = _art("Uno. --- AGGIORNAMENTO (1) Nota.") + "<hcontainer><p>Perso.</p></hcontainer>"
        self.assertEqual(kinds(_xml(two))["lost"], ["Perso."])
        self.assertEqual(set(kinds(_xml(_art("Testo. Nota all'art. 1: L'art. 5 recita.")))), {"nota_all_art"})

    def test_divisions_become_nodes_in_order(self) -> None:
        def body(h: str) -> bytes:
            return _xml(f'<chapter eId="c1"><num>Capo I</num><heading>{h}</heading>{_art("Uno.")}</chapter>'
                        f'<chapter eId="c2"><num>Capo II</num><heading>Finali</heading>'
                        f'{_art("Due.", num="Art. 2.", eid="art_2")}</chapter>')

        p = parse_akn_bytes(body("Principi"))
        self.assertEqual([n.node_key for n in p.nodes],
                         ["c1", "art_1", "art_1__para_1", "c2", "art_2", "art_2__para_1"])
        self.assertEqual((p.nodes[0].node_type, p.nodes[0].num, p.nodes[0].heading), ("division", "Capo I", "Principi"))
        self.assertEqual(coverage_of(body("Principi"))["found"], [])
        res, _ = _history(body("Principi"), body("Principi generali"))
        self.assertIn("Modificato 1 titolo o capo", res.commits[1].summary)


class SameCodeAndRepealTests(unittest.TestCase):
    def test_amounts_before_note_anchor_are_not_cut(self) -> None:
        # 095G0426: "L. 20.495.000 (2)" diventava "L. 20.495."
        for t in ("IX L. 20.495.000 (2)", "apertura alle ore 10:30 (2)"):
            self.assertEqual(clean_node_text(t), t)
        self.assertEqual(clean_node_text("fine del periodo.(3)"), "fine del periodo.")

    def test_two_acts_with_same_code_are_split_and_repealed_list_applied(self) -> None:
        gone = "PROVVEDIMENTO ABROGATO DAL D.LGS. 30 APRILE 1992, N. 285"
        rows = [
            ("071U0323", "ORIGINALE_V0", "1971-06-09", "Regolamento sui fumi."),
            ("071U0323", "VIGENZA_2025-07-30_V0", "1971-06-09", gone),
            ("071U0323", "VIGENZA_2026-01-07_V0", "1871-07-19", "Regio decreto del 1871."),
            ("019U0331", "ORIGINALE_V0", "1919-03-20", "Testo ancora originale."),
            ("20G00001", "ORIGINALE_V0", "2020-01-02", "Testo vigente."),
        ]
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "nm").mkdir()
            (root / "store").mkdir()
            with (root / "nm" / "versioni.jsonl").open("w") as fh:
                for i, (codice, tag, gu, text) in enumerate(rows):
                    raw = _xml(_art(text))
                    (root / "store" / f"{i}.xml").write_bytes(raw)
                    fh.write(json.dumps({"codice": codice, "tag": tag, "storage_path": f"{i}.xml", "sha256": f"s{i}",
                                         "gu_date": gu, "data": gu, "titolo": "T",
                                         "urn": f"urn:nir:stato:legge:{gu};1"}) + "\n")
            (root / "abrogati.jsonl").write_text('{"codice": "019U0331", "gu_date": "1919-03-20"}\n')
            for acts in (None, ["071U0323", "019U0331", "20G00001"]):
                db = root / f"db_{acts is None}.sqlite"
                run_pipeline(root, acts, db, workers=1, min_free_gb=0, verbose=False,
                             repealed_list=root / "abrogati.jsonl")
                conn = sqlite3.connect(db)
                got = conn.execute(
                    "SELECT codice, gu_date, repealed_by, (SELECT COUNT(*) FROM law_versions v WHERE v.act_codice = codice)"
                    " FROM law_acts ORDER BY codice").fetchall()
                conn.close()
                self.assertEqual(got, [
                    ("019U0331", "1919-03-20", "elenco", 1),
                    ("071U0323", "1971-06-09", "testo", 2),
                    ("071U0323~1871", "1871-07-19", "", 1),
                    ("20G00001", "2020-01-02", "", 1),
                ])
                self.assertTrue(verify_sqlite(db, expected_acts=4)["passed"])
            _, _, lookup = load_act_versions(root, None, return_codice_lookup=True)
            self.assertIn("071U0323~1871", lookup.values())
            self.assertEqual(set(build_act_codice_lookup(root, set(lookup)).values()), set(lookup.values()))


class ActIdentityTests(unittest.TestCase):
    def test_split_by_act_identity(self) -> None:
        a, b = ("1943-01-04", "1"), ("1943-11-10", "1")
        # Stesso anno, atti diversi
        self.assertEqual(split_act_ids("043U0001", {"1943-01-22": {a}, "1943-11-18": {b}}),
                         {"": "043U0001", "1943-11-18": "043U0001", "1943-01-22": "043U0001~1943-01-22"})
        # Ripubblicazione dello stesso atto, o identita sconosciuta: un atto solo
        self.assertEqual(set(split_act_ids("X", {"2003-02-12": {a}, "2004-01-28": {a}}).values()), {"X"})
        self.assertEqual(set(split_act_ids("X", {"2003-02-12": {a}, "2004-01-28": set()}).values()), {"X"})
        # La Costituzione non ha data ne numero: non va unita alla L. cost. 1/1947, che ha lo stesso codice
        cost = act_identity("urn:nir:stato:costituzione")
        self.assertEqual(cost, act_identity("/akn/it/act/costituzione/stato/0000-00-00/0"))
        self.assertEqual(act_identity("urn:nir:stato:legge.costituzionale:1947-02-21;1"), ("1947-02-21", "1"))
        self.assertEqual(split_act_ids("047U0001", {"1947-12-27": {cost}, "1947-02-22": {("1947-02-21", "1")}}),
                         {"": "047U0001", "1947-12-27": "047U0001", "1947-02-22": "047U0001~1947-02-22"})
        self.assertEqual([_valid_date(v) for v in ("0000-00-00", None, "1947-02-21")], ["", "", "1947-02-21"])
        # Secoli diversi: sempre separati
        self.assertEqual(split_act_ids("X", {"1871-07-19": set(), "1971-06-09": set()})["1871-07-19"], "X~1871")

    def test_file_with_another_act_is_reported(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = Path(tmp)
            (root / "nm").mkdir()
            (root / "store").mkdir()
            (root / "store" / "a.xml").write_bytes(_xml(_art("Testo.")))  # FRBR: 2020-01-01/1
            row = {"codice": "X", "tag": "ORIGINALE_V0", "storage_path": "a.xml", "sha256": "s", "titolo": "T",
                   "frbr": "/akn/it/act/legge/stato/1871-06-20/323"}
            (root / "nm" / "versioni.jsonl").write_text(json.dumps(row) + "\n")
            db = root / "db.sqlite"
            run_pipeline(root, None, db, workers=1, min_free_gb=0, verbose=False)
            self.assertEqual(verify_sqlite(db)["checks"]["data_quality_warnings"]["wrong_act_in_file"], 1)


class PipelineAndVerifyTests(unittest.TestCase):
    def _corpus(self, root: Path, files: dict[str, bytes | None]) -> Path:
        (root / "nm").mkdir(parents=True)
        rows = []
        for codice_tag, data in files.items():
            codice, tag = codice_tag.split("/")
            d = root / "store" / "normattiva" / codice
            d.mkdir(parents=True, exist_ok=True)
            (d / f"{tag}.xml").write_bytes(data if data is not None else b"\x00garbage")
            rows.append({"codice": codice, "tag": tag, "storage_path": f"normattiva/{codice}/{tag}.xml",
                         "sha256": f"sha_{codice}_{tag}", "titolo": f"Titolo {codice}", "tipo": "LEGGE",
                         "data": "2020-01-01", "gu_date": "2020-01-02", "frbr": "", "urn": "", "eli": ""})
        with (root / "nm" / "versioni.jsonl").open("w") as fh:
            for r in rows:
                fh.write(json.dumps(r) + "\n")
        return root

    def test_stale_current_and_unparsed_acts(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            root = self._corpus(Path(tmp) / "c", {
                "20G00001/ORIGINALE_V0": _xml(_art("Uno.")),
                "20G00001/VIGENZA_2026-01-07_V0": None,      # ultima versione illeggibile
                "20G00002/ORIGINALE_V0": _xml(_art("Uno.")),
                "20G00002/VIGENZA_2021-01-01_V0": None,      # versione intermedia illeggibile
                "20G00002/VIGENZA_2022-01-01_V0": _xml(_art("Due.")),
                "20G00003/ORIGINALE_V0": None,               # nessuna versione leggibile
            })
            db = Path(tmp) / "db.sqlite"
            run_pipeline(root, None, sqlite_out=db, workers=1, verbose=False)
            conn = sqlite3.connect(db)
            status = dict(conn.execute("SELECT codice, parse_status FROM law_acts").fetchall())
            conn.close()
            self.assertEqual(status, {"20G00001": "stale_current", "20G00002": "partial", "20G00003": "unparsed"})
            rep = verify_sqlite(db, expected_acts=3)
            self.assertTrue(rep["passed"], rep["failures"])
            self.assertEqual(rep["checks"]["data_quality_warnings"]["acts_by_parse_status"]["stale_current"], 1)

    def test_reordered_unchanged_nodes_round_trip(self) -> None:
        # Run v2 sul corpus: 492 atti fallivano il round trip perche un riordino di nodi invariati
        # non lasciava traccia nei diff
        a1 = _art("Uno.")
        a2 = _art("Due.", num="Art. 2.", eid="art_2")
        a3 = _art("Tre.", num="Art. 3.", eid="art_3")
        a4 = _art("Quattro.", num="Art. 4.", eid="art_4")
        v1 = _xml(a1 + a2 + a3 + a4)
        v2 = _xml(a3 + a1 + _art("Due cambiato.", num="Art. 2.", eid="art_2") + a4)  # riordino + modifica
        v3 = _xml(a4 + a3 + a1 + _art("Due cambiato.", num="Art. 2.", eid="art_2"))  # solo riordino
        res, store = _history(v1, v2, v3)
        moved = [[d.node_key for d in c.diffs if d.change_type == "moved"] for c in res.commits]
        self.assertEqual(moved[1], ["art_3", "art_3__para_1"])
        self.assertEqual(moved[2], ["art_4", "art_4__para_1"])
        self.assertEqual(res.commits[2].commit_type, "modification")
        self.assertEqual(res.commits[2].nodes_modified, 0)
        self.assertIn("postat", res.commits[2].summary)
        with tempfile.TemporaryDirectory() as tmp:
            db = Path(tmp) / "mv.sqlite"
            conn = init_sqlite(db)
            load_into_sqlite(conn, [res], store)
            conn.close()
            rep = verify_sqlite(db, expected_acts=1)
            self.assertTrue(rep["passed"], rep["failures"])
            self.assertEqual(rep["checks"]["round_trip"]["versions_checked"], 3)

    def test_punctuation_only_change_is_not_an_empty_diff(self) -> None:
        # Run v2: 6.042 diff segnalati come vuoti erano cambi di sola punteggiatura (0 parole)
        res, store = _history(_xml(_art("dirigenti di prima fascia, purche' dipendenti")),
                              _xml(_art("dirigenti di prima fascia; purche' dipendenti")))
        d = res.commits[1].diffs[0]
        self.assertEqual((d.words_added, d.words_deleted), (0, 0))
        self.assertIn(["del", ", "], d.word_diff)
        with tempfile.TemporaryDirectory() as tmp:
            db = Path(tmp) / "p.sqlite"
            conn = init_sqlite(db)
            load_into_sqlite(conn, [res], store)
            conn.close()
            rep = verify_sqlite(db, expected_acts=1)
            self.assertTrue(rep["passed"], rep["failures"])
            conn = sqlite3.connect(db)
            conn.execute("UPDATE law_node_diffs SET word_diff = '[[\"eq\", \"x\"]]'")
            conn.commit()
            conn.close()
            self.assertEqual(verify_sqlite(db, expected_acts=1)["checks"]["zero_empty_modified_diffs"]["empty_modified_count"], 1)

    def test_round_trip_reconstructs_every_version_and_detects_tampering(self) -> None:
        v1 = _xml(_art("Uno.") + _art("Due.", num="Art. 2.", eid="art_2") + _art("Tre.", num="Art. 3.", eid="art_3"))
        v2 = _xml(_art("Uno modificato.") + _art("Nuovo.", num="Art. 1-bis.", eid="art_1-bis")
                  + _art("Tre.", num="Art. 3.", eid="art_3"))
        v3 = _xml(_art("Uno modificato.") + _art("Tre ancora.", num="Art. 3.", eid="art_3")
                  + _art("Quattro.", num="Art. 4.", eid="art_4"))
        res, store = _history(v1, v2, v3)
        with tempfile.TemporaryDirectory() as tmp:
            db = Path(tmp) / "rt.sqlite"
            conn = init_sqlite(db)
            load_into_sqlite(conn, [res], store)
            conn.close()
            rep = verify_sqlite(db, expected_acts=1)
            self.assertTrue(rep["passed"], rep["failures"])
            self.assertEqual(rep["checks"]["round_trip"]["versions_checked"], 3)

            conn = sqlite3.connect(db)
            conn.execute("DELETE FROM law_node_diffs WHERE change_type = 'removed' AND node_key = 'art_2'")
            conn.execute("UPDATE law_commits SET nodes_removed = nodes_removed - 1 WHERE id = (SELECT MIN(id) + 1 FROM law_commits)")
            conn.commit()
            conn.close()
            broken = verify_sqlite(db, expected_acts=1)
            self.assertFalse(broken["checks"]["round_trip"]["passed"])

    def test_old_schema_db_requires_reset(self) -> None:
        with tempfile.TemporaryDirectory() as tmp:
            db = Path(tmp) / "old.sqlite"
            conn = sqlite3.connect(db)
            conn.execute("CREATE TABLE law_node_diffs (id INTEGER PRIMARY KEY, commit_id INTEGER)")
            conn.close()
            with self.assertRaises(RuntimeError):
                init_sqlite(db)


if __name__ == "__main__":
    unittest.main()
