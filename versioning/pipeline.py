"""CLI della pipeline MVP Livello 1 per versioning, diff e indice inverso."""

from __future__ import annotations

import argparse
import json
import sqlite3
import time
from pathlib import Path
from typing import Any

from .diff_engine import (
    ActBuildResult,
    StoredNode,
    build_act_history,
    build_inverse_index,
)
from .extract_akn import (
    build_act_codice_lookup,
    load_act_versions,
    parse_akn_file,
)

MVP_11_LABELS: dict[str, str] = {
    "030U1398": "Codice Penale",
    "042U0262": "Codice Civile",
    "088G0492": "Codice di Procedura Penale",
    "092G0306": "Codice della Strada",
    "006G0171": "Codice dell'Ambiente",
    "000G0304": "TUEL",
    "23G00044": "Codice dei Contratti Pubblici 2023",
    "22G00211": "Legge di Bilancio 2023",
    "23G00223": "Legge di Bilancio 2024",
    "24G00229": "Legge di Bilancio 2025",
    "25G00212": "Legge di Bilancio 2026",
}

MVP_11_ACTS: list[str] = list(MVP_11_LABELS.keys())

SQLITE_SCHEMA = """
PRAGMA foreign_keys = ON;

CREATE TABLE IF NOT EXISTS law_acts (
  codice TEXT PRIMARY KEY,
  urn TEXT NOT NULL DEFAULT '',
  eli TEXT NOT NULL DEFAULT '',
  frbr_uri TEXT NOT NULL DEFAULT '',
  tipo TEXT NOT NULL DEFAULT '',
  data_atto TEXT,
  gu_date TEXT,
  titolo TEXT NOT NULL DEFAULT ''
);

CREATE TABLE IF NOT EXISTS law_versions (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  act_codice TEXT NOT NULL REFERENCES law_acts(codice) ON DELETE CASCADE,
  tag TEXT NOT NULL,
  is_original INTEGER NOT NULL DEFAULT 0,
  vigenza_date TEXT,
  version_seq INTEGER NOT NULL,
  xml_sha256 TEXT NOT NULL,
  node_count INTEGER NOT NULL DEFAULT 0,
  event_count INTEGER NOT NULL DEFAULT 0,
  UNIQUE (act_codice, tag)
);

CREATE INDEX IF NOT EXISTS law_versions_act_seq_idx
  ON law_versions (act_codice, version_seq);

CREATE TABLE IF NOT EXISTS law_nodes (
  node_hash TEXT PRIMARY KEY,
  node_type TEXT NOT NULL,
  num TEXT NOT NULL DEFAULT '',
  heading TEXT NOT NULL DEFAULT '',
  text_body TEXT NOT NULL,
  char_len INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE IF NOT EXISTS law_version_nodes (
  version_id INTEGER NOT NULL REFERENCES law_versions(id) ON DELETE CASCADE,
  node_key TEXT NOT NULL,
  node_hash TEXT NOT NULL REFERENCES law_nodes(node_hash),
  eid TEXT NOT NULL DEFAULT '',
  position INTEGER NOT NULL,
  PRIMARY KEY (version_id, node_key)
);

CREATE INDEX IF NOT EXISTS law_version_nodes_node_hash_idx
  ON law_version_nodes (node_hash);

CREATE TABLE IF NOT EXISTS law_commits (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  commit_hash TEXT NOT NULL UNIQUE,
  act_codice TEXT NOT NULL REFERENCES law_acts(codice) ON DELETE CASCADE,
  version_id INTEGER NOT NULL REFERENCES law_versions(id) ON DELETE CASCADE,
  parent_commit_id INTEGER REFERENCES law_commits(id) ON DELETE SET NULL,
  commit_type TEXT NOT NULL CHECK (commit_type IN ('initial', 'modification', 'metadata_only')),
  vigenza_date TEXT,
  summary TEXT NOT NULL,
  nodes_added INTEGER NOT NULL DEFAULT 0,
  nodes_modified INTEGER NOT NULL DEFAULT 0,
  nodes_removed INTEGER NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS law_commits_timeline_idx
  ON law_commits (act_codice, vigenza_date DESC, id DESC);

CREATE TABLE IF NOT EXISTS law_node_diffs (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  commit_id INTEGER NOT NULL REFERENCES law_commits(id) ON DELETE CASCADE,
  node_key TEXT NOT NULL,
  eid TEXT NOT NULL DEFAULT '',
  node_type TEXT NOT NULL,
  change_type TEXT NOT NULL CHECK (change_type IN ('added', 'modified', 'removed')),
  old_node_hash TEXT REFERENCES law_nodes(node_hash),
  new_node_hash TEXT REFERENCES law_nodes(node_hash),
  word_diff TEXT,
  words_added INTEGER NOT NULL DEFAULT 0,
  words_deleted INTEGER NOT NULL DEFAULT 0
);

CREATE INDEX IF NOT EXISTS law_node_diffs_commit_idx
  ON law_node_diffs (commit_id, change_type);

CREATE TABLE IF NOT EXISTS law_commit_sources (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  commit_id INTEGER NOT NULL REFERENCES law_commits(id) ON DELETE CASCADE,
  source_urn TEXT NOT NULL,
  source_codice TEXT,
  source_label TEXT NOT NULL,
  event_date TEXT,
  match_method TEXT NOT NULL CHECK (match_method IN ('lifecycle_delta', 'lifecycle_date', 'textual_mod')),
  UNIQUE (commit_id, source_urn)
);

CREATE INDEX IF NOT EXISTS law_commit_sources_urn_idx
  ON law_commit_sources (source_urn, event_date DESC);

CREATE INDEX IF NOT EXISTS law_commit_sources_codice_idx
  ON law_commit_sources (source_codice, event_date DESC);
"""


def init_sqlite(db_path: Path) -> sqlite3.Connection:
    if db_path.exists():
        db_path.unlink()
    db_path.parent.mkdir(parents=True, exist_ok=True)
    conn = sqlite3.connect(str(db_path))
    conn.executescript(SQLITE_SCHEMA)
    return conn


def load_into_sqlite(
    conn: sqlite3.Connection,
    results: list[ActBuildResult],
    node_store: dict[str, StoredNode],
) -> None:
    cur = conn.cursor()

    cur.executemany(
        """
        INSERT OR IGNORE INTO law_nodes (node_hash, node_type, num, heading, text_body, char_len)
        VALUES (?, ?, ?, ?, ?, ?)
        """,
        [
            (n.node_hash, n.node_type, n.num, n.heading, n.text_body, n.char_len)
            for n in node_store.values()
        ],
    )

    for res in results:
        if not res.versions:
            continue
        latest = res.versions[-1].entry
        cur.execute(
            """
            INSERT OR REPLACE INTO law_acts (codice, urn, eli, frbr_uri, tipo, data_atto, gu_date, titolo)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            """,
            (
                res.codice,
                latest.urn,
                latest.eli,
                latest.frbr,
                latest.tipo,
                latest.data_atto or None,
                latest.gu_date or None,
                latest.titolo,
            ),
        )

        version_id_by_tag: dict[str, int] = {}
        for snap in res.versions:
            e = snap.entry
            cur.execute(
                """
                INSERT INTO law_versions
                  (act_codice, tag, is_original, vigenza_date, version_seq, xml_sha256, node_count, event_count)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    res.codice,
                    e.tag,
                    1 if e.is_original else 0,
                    e.vigenza_date,
                    snap.version_seq,
                    e.sha256,
                    len(snap.node_refs),
                    snap.event_count,
                ),
            )
            vid = int(cur.lastrowid)
            version_id_by_tag[e.tag] = vid
            cur.executemany(
                """
                INSERT INTO law_version_nodes (version_id, node_key, node_hash, eid, position)
                VALUES (?, ?, ?, ?, ?)
                """,
                [(vid, nk, nh, eid, pos) for (nk, nh, eid, pos) in snap.node_refs],
            )

        commit_id_by_hash: dict[str, int] = {}
        for commit in res.commits:
            vid = version_id_by_tag[commit.version_tag]
            parent_id = commit_id_by_hash.get(commit.parent_commit_hash) if commit.parent_commit_hash else None
            cur.execute(
                """
                INSERT INTO law_commits
                  (commit_hash, act_codice, version_id, parent_commit_id, commit_type,
                   vigenza_date, summary, nodes_added, nodes_modified, nodes_removed)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (
                    commit.commit_hash,
                    commit.act_codice,
                    vid,
                    parent_id,
                    commit.commit_type,
                    commit.vigenza_date,
                    commit.summary,
                    commit.nodes_added,
                    commit.nodes_modified,
                    commit.nodes_removed,
                ),
            )
            cid = int(cur.lastrowid)
            commit_id_by_hash[commit.commit_hash] = cid

            if commit.diffs:
                cur.executemany(
                    """
                    INSERT INTO law_node_diffs
                      (commit_id, node_key, eid, node_type, change_type,
                       old_node_hash, new_node_hash, word_diff, words_added, words_deleted)
                    VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
                    """,
                    [
                        (
                            cid,
                            d.node_key,
                            d.eid,
                            d.node_type,
                            d.change_type,
                            d.old_node_hash,
                            d.new_node_hash,
                            json.dumps(d.word_diff, ensure_ascii=False) if d.word_diff is not None else None,
                            d.words_added,
                            d.words_deleted,
                        )
                        for d in commit.diffs
                    ],
                )

            if commit.sources:
                cur.executemany(
                    """
                    INSERT OR IGNORE INTO law_commit_sources
                      (commit_id, source_urn, source_codice, source_label, event_date, match_method)
                    VALUES (?, ?, ?, ?, ?, ?)
                    """,
                    [
                        (
                            cid,
                            s.source_urn,
                            s.source_codice,
                            s.source_label,
                            s.event_date,
                            s.match_method,
                        )
                        for s in commit.sources
                    ],
                )

    conn.commit()


def query_commit_timeline(conn: sqlite3.Connection, act_codice: str, limit: int = 10) -> list[dict[str, Any]]:
    cur = conn.execute(
        """
        SELECT c.commit_hash, c.commit_type, c.vigenza_date, c.summary,
               c.nodes_added, c.nodes_modified, c.nodes_removed, v.tag
        FROM law_commits c
        JOIN law_versions v ON v.id = c.version_id
        WHERE c.act_codice = ?
        ORDER BY c.vigenza_date DESC, c.id DESC
        LIMIT ?
        """,
        (act_codice, limit),
    )
    cols = [d[0] for d in cur.description]
    return [dict(zip(cols, row)) for row in cur.fetchall()]


def query_inverse_view(conn: sqlite3.Connection, source_urn: str) -> list[dict[str, Any]]:
    cur = conn.execute(
        """
        SELECT s.source_urn, s.source_codice, s.source_label, s.event_date, s.match_method,
               c.act_codice, a.titolo AS act_titolo, c.commit_hash, c.vigenza_date,
               c.nodes_added, c.nodes_modified, c.nodes_removed, c.summary
        FROM law_commit_sources s
        JOIN law_commits c ON c.id = s.commit_id
        JOIN law_acts a ON a.codice = c.act_codice
        WHERE s.source_urn = ?
        ORDER BY c.vigenza_date DESC, c.act_codice ASC
        """,
        (source_urn,),
    )
    cols = [d[0] for d in cur.description]
    return [dict(zip(cols, row)) for row in cur.fetchall()]


def _format_inline_diff(hunks: list[list[str]], max_chars: int = 900) -> str:
    """Render compatto e leggibile di un diff parola per parola ([-del-] / [+ins+])."""
    parts: list[str] = []
    for op, text in hunks:
        if op == "eq":
            if len(text) > 140:
                parts.append(text[:60] + " [...] " + text[-60:])
            else:
                parts.append(text)
        elif op == "del":
            parts.append(f"[-{text}-]")
        elif op == "ins":
            parts.append(f"[+{text}+]")
    rendered = "".join(parts).strip()
    if len(rendered) > max_chars:
        rendered = rendered[:max_chars].rstrip() + " [...]"
    return rendered


def extract_samples(conn: sqlite3.Connection) -> dict[str, Any]:
    """Estrae 3 esempi concreti di commit/diff e 2 esempi di vista inversa dal DB SQLite."""
    target_acts = [
        ("030U1398", "Codice Penale"),
        ("24G00229", "Legge di Bilancio 2025"),
        ("092G0306", "Codice della Strada"),
    ]
    commit_examples: list[dict[str, Any]] = []

    for codice, label in target_acts:
        rows = conn.execute(
            """
            SELECT c.id, c.commit_hash, c.act_codice, c.vigenza_date, c.summary,
                   c.nodes_added, c.nodes_modified, c.nodes_removed, v.tag
            FROM law_commits c
            JOIN law_versions v ON v.id = c.version_id
            WHERE c.act_codice = ?
              AND c.commit_type = 'modification'
              AND c.nodes_modified >= 1
              AND EXISTS (SELECT 1 FROM law_commit_sources s WHERE s.commit_id = c.id)
            ORDER BY c.vigenza_date DESC, c.id DESC
            LIMIT 25
            """,
            (codice,),
        ).fetchall()

        chosen: dict[str, Any] | None = None
        for row in rows:
            cid = row[0]
            diffs = conn.execute(
                """
                SELECT d.node_key, d.eid, d.node_type, d.change_type,
                       d.word_diff, d.words_added, d.words_deleted,
                       n_old.num, n_old.heading, n_new.num, n_new.heading
                FROM law_node_diffs d
                LEFT JOIN law_nodes n_old ON n_old.node_hash = d.old_node_hash
                LEFT JOIN law_nodes n_new ON n_new.node_hash = d.new_node_hash
                WHERE d.commit_id = ? AND d.change_type = 'modified' AND d.word_diff IS NOT NULL
                ORDER BY (d.words_added + d.words_deleted) ASC
                """,
                (cid,),
            ).fetchall()

            good_diff = None
            for drow in diffs:
                delta = int(drow[5]) + int(drow[6])
                if 2 <= delta <= 120:
                    good_diff = drow
                    break
            if good_diff is None and diffs:
                good_diff = diffs[0]
            if good_diff is None:
                continue

            sources = conn.execute(
                """
                SELECT source_urn, source_codice, source_label, event_date, match_method
                FROM law_commit_sources
                WHERE commit_id = ?
                ORDER BY id ASC
                """,
                (cid,),
            ).fetchall()

            hunks = json.loads(good_diff[4])
            chosen = {
                "act_codice": codice,
                "act_label": label,
                "commit_hash": row[1],
                "version_tag": row[8],
                "vigenza_date": row[3],
                "summary": row[4],
                "counts": {
                    "nodes_added": row[5],
                    "nodes_modified": row[6],
                    "nodes_removed": row[7],
                },
                "sources": [
                    {
                        "source_urn": s[0],
                        "source_codice": s[1],
                        "source_label": s[2],
                        "event_date": s[3],
                        "match_method": s[4],
                    }
                    for s in sources
                ],
                "sample_node_diff": {
                    "node_key": good_diff[0],
                    "eid": good_diff[1],
                    "node_type": good_diff[2],
                    "num": good_diff[9] or good_diff[7] or "",
                    "heading": good_diff[10] or good_diff[8] or "",
                    "words_added": good_diff[5],
                    "words_deleted": good_diff[6],
                    "inline_preview": _format_inline_diff(hunks),
                    "word_diff_hunks": hunks[:20],
                },
            }
            break

        if chosen is not None:
            commit_examples.append(chosen)

    inv_candidates = conn.execute(
        """
        SELECT s.source_urn, s.source_codice, s.source_label,
               COUNT(DISTINCT c.act_codice) AS acts_touched,
               COUNT(DISTINCT c.id) AS commits_count,
               SUM(c.nodes_added + c.nodes_modified + c.nodes_removed) AS total_nodes_changed
        FROM law_commit_sources s
        JOIN law_commits c ON c.id = s.commit_id
        WHERE c.commit_type = 'modification'
        GROUP BY s.source_urn
        HAVING acts_touched >= 2
        ORDER BY acts_touched DESC, total_nodes_changed DESC
        LIMIT 10
        """
    ).fetchall()

    inverse_examples: list[dict[str, Any]] = []
    for cand in inv_candidates[:2]:
        urn, src_codice, src_label, acts_touched, commits_count, total_nodes = cand
        details = query_inverse_view(conn, urn)
        inverse_examples.append(
            {
                "source_urn": urn,
                "source_codice": src_codice,
                "source_label": src_label,
                "acts_touched_in_mvp": acts_touched,
                "commits_count": commits_count,
                "total_nodes_changed": total_nodes,
                "impacted_commits": [
                    {
                        "act_codice": d["act_codice"],
                        "act_label": MVP_11_LABELS.get(d["act_codice"], d["act_codice"]),
                        "commit_hash": d["commit_hash"],
                        "vigenza_date": d["vigenza_date"],
                        "match_method": d["match_method"],
                        "nodes_added": d["nodes_added"],
                        "nodes_modified": d["nodes_modified"],
                        "nodes_removed": d["nodes_removed"],
                        "summary": d["summary"],
                    }
                    for d in details
                ],
            }
        )

    return {
        "commit_diff_examples": commit_examples,
        "inverse_view_examples": inverse_examples,
    }


def run_pipeline(
    corpus_dir: Path,
    codici: list[str],
    sqlite_out: Path | None = None,
    report_out: Path | None = None,
    samples_out: Path | None = None,
) -> dict[str, Any]:
    t0 = time.perf_counter()
    versions_by_act, raw_counts = load_act_versions(corpus_dir, codici)
    node_store: dict[str, StoredNode] = {}
    results: list[ActBuildResult] = []
    per_act_timings: dict[str, float] = {}

    for codice in codici:
        t_act = time.perf_counter()
        entries = versions_by_act.get(codice, [])
        parsed_pairs = []
        for entry in entries:
            xml_path = corpus_dir / "store" / entry.storage_path
            parsed = parse_akn_file(xml_path)
            parsed_pairs.append((entry, parsed))
        act_res = build_act_history(codice, parsed_pairs, node_store)
        results.append(act_res)
        per_act_timings[codice] = round(time.perf_counter() - t_act, 3)

    needed_keys = {
        src.act_key
        for res in results
        for c in res.commits
        for src in c.sources
        if src.act_key is not None
    }
    codice_lookup = build_act_codice_lookup(corpus_dir, needed_keys)
    for res in results:
        for c in res.commits:
            for src in c.sources:
                if src.act_key is not None and src.act_key in codice_lookup:
                    src.source_codice = codice_lookup[src.act_key]

    inverse_idx = build_inverse_index(results)

    acts_report: list[dict[str, Any]] = []
    tot_index_rows = 0
    tot_unique_versions = 0
    tot_commits = 0
    tot_mod_commits = 0
    tot_meta_commits = 0
    tot_node_instances = 0
    tot_node_diffs = 0
    tot_word_diffs = 0
    tot_non_init_commits = 0
    tot_linked_commits = 0
    tot_inverse_links = 0

    for res in results:
        non_init = [c for c in res.commits if c.commit_type != "initial"]
        mod_commits = [c for c in non_init if c.commit_type == "modification"]
        meta_commits = [c for c in non_init if c.commit_type == "metadata_only"]
        linked = [c for c in non_init if c.sources]
        node_diffs = sum(len(c.diffs) for c in non_init)
        word_diffs = sum(
            1 for c in non_init for d in c.diffs if d.change_type == "modified" and d.word_diff is not None
        )
        inv_links = sum(len(c.sources) for c in non_init)
        uniq_nodes = len(res.unique_node_hashes)
        dedup_ratio = round(res.total_node_instances / uniq_nodes, 2) if uniq_nodes else 0.0
        link_pct = round(100.0 * len(linked) / len(non_init), 1) if non_init else 100.0

        acts_report.append(
            {
                "codice": res.codice,
                "label": MVP_11_LABELS.get(res.codice, res.codice),
                "index_rows": raw_counts.get(res.codice, 0),
                "unique_xml_versions": len(res.versions),
                "commits_total": len(res.commits),
                "modification_commits": len(mod_commits),
                "metadata_only_commits": len(meta_commits),
                "total_node_instances": res.total_node_instances,
                "unique_nodes_content_addressed": uniq_nodes,
                "dedup_ratio": dedup_ratio,
                "node_diffs_total": node_diffs,
                "word_diffs_generated": word_diffs,
                "commits_with_source": len(linked),
                "source_linking_pct": link_pct,
                "inverse_links_count": inv_links,
                "elapsed_sec": per_act_timings[res.codice],
            }
        )

        tot_index_rows += raw_counts.get(res.codice, 0)
        tot_unique_versions += len(res.versions)
        tot_commits += len(res.commits)
        tot_mod_commits += len(mod_commits)
        tot_meta_commits += len(meta_commits)
        tot_node_instances += res.total_node_instances
        tot_node_diffs += node_diffs
        tot_word_diffs += word_diffs
        tot_non_init_commits += len(non_init)
        tot_linked_commits += len(linked)
        tot_inverse_links += inv_links

    global_unique_nodes = len(node_store)
    global_dedup_ratio = round(tot_node_instances / global_unique_nodes, 2) if global_unique_nodes else 0.0
    global_link_pct = (
        round(100.0 * tot_linked_commits / tot_non_init_commits, 1) if tot_non_init_commits else 100.0
    )
    distinct_modifying_acts = len(inverse_idx)
    distinct_modifying_acts_with_codice = sum(1 for v in inverse_idx.values() if v["source_codice"])

    sqlite_stats: dict[str, Any] = {}
    if sqlite_out is not None:
        t_db = time.perf_counter()
        conn = init_sqlite(sqlite_out)
        load_into_sqlite(conn, results, node_store)
        sqlite_stats = {
            "load_sec": round(time.perf_counter() - t_db, 3),
            "db_size_mb": round(sqlite_out.stat().st_size / (1024 * 1024), 2),
            "timeline_smoke_check": len(query_commit_timeline(conn, codici[0], limit=5)),
        }
        if samples_out is not None:
            samples_payload = extract_samples(conn)
            samples_out.parent.mkdir(parents=True, exist_ok=True)
            samples_out.write_text(json.dumps(samples_payload, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        conn.close()

    total_elapsed = round(time.perf_counter() - t0, 3)

    report = {
        "acts_count": len(codici),
        "totals": {
            "index_rows": tot_index_rows,
            "unique_xml_versions": tot_unique_versions,
            "commits_total": tot_commits,
            "modification_commits": tot_mod_commits,
            "metadata_only_commits": tot_meta_commits,
            "total_node_instances": tot_node_instances,
            "unique_nodes_content_addressed": global_unique_nodes,
            "dedup_ratio": global_dedup_ratio,
            "node_diffs_total": tot_node_diffs,
            "word_diffs_generated": tot_word_diffs,
            "non_initial_commits": tot_non_init_commits,
            "commits_with_source": tot_linked_commits,
            "source_linking_pct": global_link_pct,
            "inverse_links_total": tot_inverse_links,
            "distinct_modifying_acts": distinct_modifying_acts,
            "distinct_modifying_acts_with_codice": distinct_modifying_acts_with_codice,
            "total_elapsed_sec": total_elapsed,
        },
        "sqlite_verification": sqlite_stats,
        "acts": acts_report,
    }

    if report_out is not None:
        report_out.parent.mkdir(parents=True, exist_ok=True)
        report_out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    return report


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Pipeline locale di versioning e diff per atti normativi Akoma Ntoso."
    )
    parser.add_argument("--corpus-dir", required=True, help="Cartella radice del corpus Normattiva")
    group = parser.add_mutually_exclusive_group(required=True)
    group.add_argument("--mvp-11", action="store_true", help="Esegue sul blocco MVP degli 11 atti")
    group.add_argument("--acts", help="Lista di codici redazionali separati da virgola")
    parser.add_argument("--sqlite-out", help="Percorso del DB SQLite locale di verifica")
    parser.add_argument("--report-out", help="Percorso del report JSON di riepilogo")
    parser.add_argument("--samples-out", help="Percorso del JSON con gli esempi di commit/diff e vista inversa")
    args = parser.parse_args()

    codici = MVP_11_ACTS if args.mvp_11 else [c.strip() for c in args.acts.split(",") if c.strip()]
    report = run_pipeline(
        corpus_dir=Path(args.corpus_dir),
        codici=codici,
        sqlite_out=Path(args.sqlite_out) if args.sqlite_out else None,
        report_out=Path(args.report_out) if args.report_out else None,
        samples_out=Path(args.samples_out) if args.samples_out else None,
    )
    print(json.dumps(report["totals"], ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
