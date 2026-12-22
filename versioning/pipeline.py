"""CLI della pipeline di versioning, diff e indice inverso su atti Akoma Ntoso."""

from __future__ import annotations

import argparse
import json
import random
import shutil
import sqlite3
import sys
import time
from collections import deque
from concurrent.futures import FIRST_COMPLETED, Future, ProcessPoolExecutor, wait
from dataclasses import dataclass
from datetime import datetime, timezone
from pathlib import Path
from typing import Any

from .diff_engine import (
    ActBuildResult,
    CommitRecord,
    StoredNode,
    build_act_history,
    build_inverse_index,
)
from .extract_akn import (
    VersionIndexEntry,
    build_act_codice_lookup,
    list_all_act_codici,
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

DEFAULT_WORKERS = 6
DEFAULT_MIN_FREE_GB = 2.5
DISK_CHECK_INTERVAL = 500
PROGRESS_LOG_INTERVAL = 500

SQLITE_PRAGMAS = """
PRAGMA journal_mode = WAL;
PRAGMA synchronous = NORMAL;
PRAGMA foreign_keys = ON;
PRAGMA temp_store = MEMORY;
PRAGMA cache_size = -65536;
"""

SQLITE_SCHEMA = """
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

CREATE TABLE IF NOT EXISTS law_current_nodes (
  act_codice TEXT NOT NULL REFERENCES law_acts(codice) ON DELETE CASCADE,
  version_id INTEGER NOT NULL REFERENCES law_versions(id) ON DELETE CASCADE,
  node_key TEXT NOT NULL,
  node_hash TEXT NOT NULL REFERENCES law_nodes(node_hash),
  eid TEXT NOT NULL DEFAULT '',
  position INTEGER NOT NULL,
  PRIMARY KEY (act_codice, node_key)
) WITHOUT ROWID;

CREATE INDEX IF NOT EXISTS law_current_nodes_node_hash_idx
  ON law_current_nodes (node_hash);

CREATE INDEX IF NOT EXISTS law_current_nodes_version_id_idx
  ON law_current_nodes (version_id);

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

CREATE INDEX IF NOT EXISTS law_commits_version_id_idx
  ON law_commits (version_id);

CREATE INDEX IF NOT EXISTS law_commits_parent_id_idx
  ON law_commits (parent_commit_id)
  WHERE parent_commit_id IS NOT NULL;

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

CREATE TABLE IF NOT EXISTS pipeline_progress (
  act_codice TEXT PRIMARY KEY,
  status TEXT NOT NULL,
  versions_count INTEGER,
  commits_count INTEGER,
  duration_ms INTEGER,
  updated_at TEXT NOT NULL
);

CREATE INDEX IF NOT EXISTS pipeline_progress_status_idx
  ON pipeline_progress (status);

CREATE TABLE IF NOT EXISTS pipeline_errors (
  id INTEGER PRIMARY KEY AUTOINCREMENT,
  act_codice TEXT NOT NULL,
  stage TEXT NOT NULL,
  error_type TEXT NOT NULL,
  message TEXT NOT NULL,
  xml_path TEXT,
  created_at TEXT NOT NULL
);
"""


@dataclass(slots=True)
class ActWorkerPayload:
    codice: str
    status: str  # "ok" | "error"
    duration_ms: int
    errors: list[tuple[str, str, str, str | None]]  # (stage, error_type, message, xml_path)
    act_meta: tuple[str, str, str, str, str | None, str | None, str] | None
    versions: list[tuple[str, int, str | None, int, str, int, int]]
    current_node_refs: list[tuple[str, str, str, int]]
    commits: list[CommitRecord]
    nodes: list[StoredNode]
    total_node_instances: int
    unique_nodes_count: int


def _utc_now_iso() -> str:
    return datetime.now(timezone.utc).strftime("%Y-%m-%dT%H:%M:%SZ")


def _configure_sqlite_connection(conn: sqlite3.Connection) -> None:
    conn.executescript(SQLITE_PRAGMAS)


def init_sqlite(db_path: Path, *, reset: bool = False) -> sqlite3.Connection:
    if reset:
        for suffix in ("", "-wal", "-shm"):
            p = Path(str(db_path) + suffix)
            if p.exists():
                p.unlink()
    db_path.parent.mkdir(parents=True, exist_ok=True)
    conn = sqlite3.connect(str(db_path), isolation_level=None)
    _configure_sqlite_connection(conn)
    conn.executescript(SQLITE_SCHEMA)
    return conn


def _referenced_node_hashes(
    current_node_refs: list[tuple[str, str, str, int]],
    commits: list[CommitRecord],
) -> set[str]:
    used: set[str] = {nh for (_, nh, _, _) in current_node_refs}
    for commit in commits:
        for d in commit.diffs:
            if d.old_node_hash:
                used.add(d.old_node_hash)
            if d.new_node_hash:
                used.add(d.new_node_hash)
    return used


def _process_act_worker(
    task: tuple[str, list[VersionIndexEntry], str],
) -> ActWorkerPayload:
    """Esegue parsing XML, diff e preparazione payload di un singolo atto in pura memoria."""
    codice, entries, corpus_dir_str = task
    t0 = time.perf_counter()
    corpus_dir = Path(corpus_dir_str)
    errors: list[tuple[str, str, str, str | None]] = []

    if not entries:
        elapsed_ms = int((time.perf_counter() - t0) * 1000)
        errors.append(("load_versions", "NoVersionsError", "Nessuna versione XML disponibile per l'atto", None))
        return ActWorkerPayload(
            codice=codice,
            status="error",
            duration_ms=elapsed_ms,
            errors=errors,
            act_meta=None,
            versions=[],
            current_node_refs=[],
            commits=[],
            nodes=[],
            total_node_instances=0,
            unique_nodes_count=0,
        )

    parsed_pairs = []
    for entry in entries:
        xml_path = corpus_dir / "store" / entry.storage_path
        try:
            parsed = parse_akn_file(xml_path)
            parsed_pairs.append((entry, parsed))
        except Exception as exc:
            errors.append(("parse_xml", type(exc).__name__, str(exc)[:500], entry.storage_path))

    if not parsed_pairs:
        elapsed_ms = int((time.perf_counter() - t0) * 1000)
        return ActWorkerPayload(
            codice=codice,
            status="error",
            duration_ms=elapsed_ms,
            errors=errors,
            act_meta=None,
            versions=[],
            current_node_refs=[],
            commits=[],
            nodes=[],
            total_node_instances=0,
            unique_nodes_count=0,
        )

    try:
        local_node_store: dict[str, StoredNode] = {}
        act_res = build_act_history(codice, parsed_pairs, local_node_store)
    except Exception as exc:
        elapsed_ms = int((time.perf_counter() - t0) * 1000)
        errors.append(("build_history", type(exc).__name__, str(exc)[:500], None))
        return ActWorkerPayload(
            codice=codice,
            status="error",
            duration_ms=elapsed_ms,
            errors=errors,
            act_meta=None,
            versions=[],
            current_node_refs=[],
            commits=[],
            nodes=[],
            total_node_instances=0,
            unique_nodes_count=0,
        )

    latest = act_res.versions[-1]
    latest_entry = latest.entry
    act_meta = (
        latest_entry.urn,
        latest_entry.eli,
        latest_entry.frbr,
        latest_entry.tipo,
        latest_entry.data_atto or None,
        latest_entry.gu_date or None,
        latest_entry.titolo,
    )
    version_rows = [
        (
            snap.entry.tag,
            1 if snap.entry.is_original else 0,
            snap.entry.vigenza_date,
            snap.version_seq,
            snap.entry.sha256,
            len(snap.node_refs),
            snap.event_count,
        )
        for snap in act_res.versions
    ]
    current_refs = latest.node_refs
    used_hashes = _referenced_node_hashes(current_refs, act_res.commits)
    used_nodes = [local_node_store[h] for h in used_hashes if h in local_node_store]

    elapsed_ms = int((time.perf_counter() - t0) * 1000)
    return ActWorkerPayload(
        codice=codice,
        status="ok",
        duration_ms=elapsed_ms,
        errors=errors,
        act_meta=act_meta,
        versions=version_rows,
        current_node_refs=current_refs,
        commits=act_res.commits,
        nodes=used_nodes,
        total_node_instances=act_res.total_node_instances,
        unique_nodes_count=len(used_hashes),
    )


def write_act_payload(
    conn: sqlite3.Connection,
    payload: ActWorkerPayload,
    codice_lookup: dict[tuple[str, str, str], str] | None = None,
) -> str:
    """Scrive un singolo atto in SQLite dentro una transazione atomica. Restituisce 'ok' o 'error'."""
    now_iso = _utc_now_iso()

    if payload.status != "ok" or payload.act_meta is None or not payload.versions:
        conn.execute("BEGIN")
        try:
            conn.execute("DELETE FROM law_acts WHERE codice = ?", (payload.codice,))
            if payload.errors:
                conn.executemany(
                    """
                    INSERT INTO pipeline_errors (act_codice, stage, error_type, message, xml_path, created_at)
                    VALUES (?, ?, ?, ?, ?, ?)
                    """,
                    [
                        (payload.codice, st, et, msg, xp, now_iso)
                        for (st, et, msg, xp) in payload.errors
                    ],
                )
            conn.execute(
                """
                INSERT INTO pipeline_progress (act_codice, status, versions_count, commits_count, duration_ms, updated_at)
                VALUES (?, 'error', 0, 0, ?, ?)
                ON CONFLICT(act_codice) DO UPDATE SET
                  status = excluded.status,
                  versions_count = excluded.versions_count,
                  commits_count = excluded.commits_count,
                  duration_ms = excluded.duration_ms,
                  updated_at = excluded.updated_at
                """,
                (payload.codice, payload.duration_ms, now_iso),
            )
            conn.execute("COMMIT")
        except Exception:
            conn.execute("ROLLBACK")
            raise
        return "error"

    if codice_lookup:
        for commit in payload.commits:
            for src in commit.sources:
                if src.act_key is not None and src.act_key in codice_lookup:
                    src.source_codice = codice_lookup[src.act_key]

    cur = conn.cursor()
    conn.execute("BEGIN")
    try:
        # Idempotenza: rimuove eventuale stato precedente dello stesso atto
        cur.execute("DELETE FROM law_acts WHERE codice = ?", (payload.codice,))

        if payload.nodes:
            cur.executemany(
                """
                INSERT OR IGNORE INTO law_nodes (node_hash, node_type, num, heading, text_body, char_len)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                [
                    (n.node_hash, n.node_type, n.num, n.heading, n.text_body, n.char_len)
                    for n in payload.nodes
                ],
            )

        urn, eli, frbr, tipo, data_atto, gu_date, titolo = payload.act_meta
        cur.execute(
            """
            INSERT INTO law_acts (codice, urn, eli, frbr_uri, tipo, data_atto, gu_date, titolo)
            VALUES (?, ?, ?, ?, ?, ?, ?, ?)
            """,
            (payload.codice, urn, eli, frbr, tipo, data_atto, gu_date, titolo),
        )

        version_id_by_tag: dict[str, int] = {}
        latest_vid = -1
        for tag, is_orig, vig_date, vseq, sha, ncount, ecount in payload.versions:
            cur.execute(
                """
                INSERT INTO law_versions
                  (act_codice, tag, is_original, vigenza_date, version_seq, xml_sha256, node_count, event_count)
                VALUES (?, ?, ?, ?, ?, ?, ?, ?)
                """,
                (payload.codice, tag, is_orig, vig_date, vseq, sha, ncount, ecount),
            )
            vid = int(cur.lastrowid)
            version_id_by_tag[tag] = vid
            latest_vid = vid

        if payload.current_node_refs and latest_vid >= 0:
            cur.executemany(
                """
                INSERT INTO law_current_nodes (act_codice, version_id, node_key, node_hash, eid, position)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                [
                    (payload.codice, latest_vid, nk, nh, eid, pos)
                    for (nk, nh, eid, pos) in payload.current_node_refs
                ],
            )

        commit_id_by_hash: dict[str, int] = {}
        for commit in payload.commits:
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

        if payload.errors:
            cur.executemany(
                """
                INSERT INTO pipeline_errors (act_codice, stage, error_type, message, xml_path, created_at)
                VALUES (?, ?, ?, ?, ?, ?)
                """,
                [
                    (payload.codice, st, et, msg, xp, now_iso)
                    for (st, et, msg, xp) in payload.errors
                ],
            )

        cur.execute(
            """
            INSERT INTO pipeline_progress (act_codice, status, versions_count, commits_count, duration_ms, updated_at)
            VALUES (?, 'ok', ?, ?, ?, ?)
            ON CONFLICT(act_codice) DO UPDATE SET
              status = excluded.status,
              versions_count = excluded.versions_count,
              commits_count = excluded.commits_count,
              duration_ms = excluded.duration_ms,
              updated_at = excluded.updated_at
            """,
            (payload.codice, len(payload.versions), len(payload.commits), payload.duration_ms, now_iso),
        )
        conn.execute("COMMIT")
        return "ok"
    except Exception as exc:
        conn.execute("ROLLBACK")
        conn.execute("BEGIN")
        try:
            conn.execute(
                """
                INSERT INTO pipeline_errors (act_codice, stage, error_type, message, xml_path, created_at)
                VALUES (?, 'sqlite_write', ?, ?, NULL, ?)
                """,
                (payload.codice, type(exc).__name__, str(exc)[:500], now_iso),
            )
            conn.execute(
                """
                INSERT INTO pipeline_progress (act_codice, status, versions_count, commits_count, duration_ms, updated_at)
                VALUES (?, 'error', 0, 0, ?, ?)
                ON CONFLICT(act_codice) DO UPDATE SET
                  status = excluded.status,
                  versions_count = excluded.versions_count,
                  commits_count = excluded.commits_count,
                  duration_ms = excluded.duration_ms,
                  updated_at = excluded.updated_at
                """,
                (payload.codice, payload.duration_ms, now_iso),
            )
            conn.execute("COMMIT")
        except Exception:
            conn.execute("ROLLBACK")
            raise
        return "error"


def load_into_sqlite(
    conn: sqlite3.Connection,
    results: list[ActBuildResult],
    node_store: dict[str, StoredNode],
) -> None:
    """Carica una lista di ActBuildResult nel DB SQLite (compatibile con i test unitari)."""
    for res in results:
        if not res.versions:
            continue
        latest = res.versions[-1]
        latest_entry = latest.entry
        used_hashes = _referenced_node_hashes(latest.node_refs, res.commits)
        payload = ActWorkerPayload(
            codice=res.codice,
            status="ok",
            duration_ms=0,
            errors=[],
            act_meta=(
                latest_entry.urn,
                latest_entry.eli,
                latest_entry.frbr,
                latest_entry.tipo,
                latest_entry.data_atto or None,
                latest_entry.gu_date or None,
                latest_entry.titolo,
            ),
            versions=[
                (
                    snap.entry.tag,
                    1 if snap.entry.is_original else 0,
                    snap.entry.vigenza_date,
                    snap.version_seq,
                    snap.entry.sha256,
                    len(snap.node_refs),
                    snap.event_count,
                )
                for snap in res.versions
            ],
            current_node_refs=latest.node_refs,
            commits=res.commits,
            nodes=[node_store[h] for h in used_hashes if h in node_store],
            total_node_instances=res.total_node_instances,
            unique_nodes_count=len(used_hashes),
        )
        write_act_payload(conn, payload)


def finalize_sqlite(conn: sqlite3.Connection) -> None:
    """Compatta il WAL e aggiorna le statistiche del query planner."""
    conn.execute("PRAGMA wal_checkpoint(TRUNCATE);")
    conn.execute("ANALYZE;")


def verify_sqlite(
    db_path: Path,
    *,
    expected_acts: int | None = None,
    report_out: Path | None = None,
) -> dict[str, Any]:
    """Esegue la suite completa di controlli di integrita sul DB SQLite."""
    t0 = time.perf_counter()
    conn = sqlite3.connect(str(db_path))
    conn.execute("PRAGMA foreign_keys = ON;")

    checks: dict[str, Any] = {}
    failures: list[str] = []

    # 1. PRAGMA integrity_check
    integrity_rows = [r[0] for r in conn.execute("PRAGMA integrity_check").fetchall()]
    integrity_ok = integrity_rows == ["ok"]
    checks["integrity_check"] = {"passed": integrity_ok, "result": integrity_rows[:10]}
    if not integrity_ok:
        failures.append(f"integrity_check failed: {integrity_rows[:3]}")

    # 2. PRAGMA foreign_key_check
    fk_rows = conn.execute("PRAGMA foreign_key_check").fetchall()
    fk_ok = len(fk_rows) == 0
    checks["foreign_key_check"] = {"passed": fk_ok, "violations": len(fk_rows)}
    if not fk_ok:
        failures.append(f"foreign_key_check found {len(fk_rows)} violations")

    # 3. Copertura atti e riepilogo errori
    progress_counts = dict(
        conn.execute("SELECT status, COUNT(*) FROM pipeline_progress GROUP BY status").fetchall()
    )
    acts_ok = int(progress_counts.get("ok", 0))
    acts_error = int(progress_counts.get("error", 0))
    acts_in_law_acts = int(conn.execute("SELECT COUNT(*) FROM law_acts").fetchone()[0])
    errors_total = int(conn.execute("SELECT COUNT(*) FROM pipeline_errors").fetchone()[0])
    errors_by_type = [
        {"stage": r[0], "error_type": r[1], "count": int(r[2])}
        for r in conn.execute(
            "SELECT stage, error_type, COUNT(*) FROM pipeline_errors GROUP BY stage, error_type ORDER BY COUNT(*) DESC"
        ).fetchall()
    ]
    coverage_ok = acts_ok == acts_in_law_acts
    if expected_acts is not None:
        coverage_ok = coverage_ok and (acts_ok + acts_error == expected_acts)
    checks["coverage"] = {
        "passed": coverage_ok,
        "acts_ok": acts_ok,
        "acts_error": acts_error,
        "acts_in_law_acts": acts_in_law_acts,
        "expected_acts": expected_acts,
        "errors_total": errors_total,
        "errors_by_type": errors_by_type,
    }
    if not coverage_ok:
        failures.append(
            f"coverage mismatch: ok={acts_ok}, error={acts_error}, law_acts={acts_in_law_acts}, expected={expected_acts}"
        )

    # 4. Catene commit e coerenza law_current_nodes -> ultima version_id
    acts_bad_initial = int(
        conn.execute(
            """
            SELECT COUNT(*) FROM (
              SELECT a.codice,
                     SUM(CASE WHEN c.commit_type = 'initial' THEN 1 ELSE 0 END) AS init_cnt
              FROM law_acts a
              LEFT JOIN law_commits c ON c.act_codice = a.codice
              GROUP BY a.codice
              HAVING init_cnt != 1
            )
            """
        ).fetchone()[0]
    )
    initial_with_parent = int(
        conn.execute(
            "SELECT COUNT(*) FROM law_commits WHERE commit_type = 'initial' AND parent_commit_id IS NOT NULL"
        ).fetchone()[0]
    )
    non_initial_missing_parent = int(
        conn.execute(
            "SELECT COUNT(*) FROM law_commits WHERE commit_type != 'initial' AND parent_commit_id IS NULL"
        ).fetchone()[0]
    )
    broken_or_cyclic_parent = int(
        conn.execute(
            """
            SELECT COUNT(*)
            FROM law_commits c
            JOIN law_commits p ON p.id = c.parent_commit_id
            WHERE p.act_codice != c.act_codice OR p.id >= c.id
            """
        ).fetchone()[0]
    )
    branching_parents = int(
        conn.execute(
            """
            SELECT COUNT(*) FROM (
              SELECT parent_commit_id
              FROM law_commits
              WHERE parent_commit_id IS NOT NULL
              GROUP BY parent_commit_id
              HAVING COUNT(*) > 1
            )
            """
        ).fetchone()[0]
    )
    stale_current_nodes = int(
        conn.execute(
            """
            WITH latest_versions AS (
              SELECT v.act_codice, v.id AS latest_vid
              FROM law_versions v
              JOIN (
                SELECT act_codice, MAX(version_seq) AS max_seq
                FROM law_versions
                GROUP BY act_codice
              ) m ON m.act_codice = v.act_codice AND m.max_seq = v.version_seq
            )
            SELECT COUNT(*)
            FROM law_current_nodes cn
            LEFT JOIN latest_versions lv ON lv.act_codice = cn.act_codice
            WHERE lv.latest_vid IS NULL OR cn.version_id != lv.latest_vid
            """
        ).fetchone()[0]
    )
    chains_ok = (
        acts_bad_initial == 0
        and initial_with_parent == 0
        and non_initial_missing_parent == 0
        and broken_or_cyclic_parent == 0
        and branching_parents == 0
        and stale_current_nodes == 0
    )
    checks["commit_chains_and_current_nodes"] = {
        "passed": chains_ok,
        "acts_without_single_initial": acts_bad_initial,
        "initial_with_parent": initial_with_parent,
        "non_initial_missing_parent": non_initial_missing_parent,
        "broken_or_cyclic_parent": broken_or_cyclic_parent,
        "branching_parents": branching_parents,
        "stale_current_nodes": stale_current_nodes,
    }
    if not chains_ok:
        failures.append(f"commit_chains_and_current_nodes failed: {checks['commit_chains_and_current_nodes']}")

    # 5. Zero diff modified con old_node_hash == new_node_hash
    noop_modified = int(
        conn.execute(
            """
            SELECT COUNT(*)
            FROM law_node_diffs
            WHERE change_type = 'modified' AND old_node_hash = new_node_hash
            """
        ).fetchone()[0]
    )
    noop_ok = noop_modified == 0
    checks["zero_noop_modified_diffs"] = {"passed": noop_ok, "noop_modified_count": noop_modified}
    if not noop_ok:
        failures.append(f"found {noop_modified} modified diffs with identical old/new hash")

    # 6. Zero law_nodes orfani
    orphan_nodes = int(
        conn.execute(
            """
            SELECT COUNT(*) FROM (
              SELECT node_hash FROM law_nodes
              EXCEPT
              SELECT node_hash FROM (
                SELECT node_hash FROM law_current_nodes
                UNION ALL
                SELECT old_node_hash FROM law_node_diffs WHERE old_node_hash IS NOT NULL
                UNION ALL
                SELECT new_node_hash FROM law_node_diffs WHERE new_node_hash IS NOT NULL
              )
            )
            """
        ).fetchone()[0]
    )
    orphan_ok = orphan_nodes == 0
    checks["zero_orphan_law_nodes"] = {"passed": orphan_ok, "orphan_nodes_count": orphan_nodes}
    if not orphan_ok:
        failures.append(f"found {orphan_nodes} orphan law_nodes")

    # 7. Statistiche per tabella (righe e MB via dbstat)
    tables = [
        "law_acts",
        "law_versions",
        "law_nodes",
        "law_current_nodes",
        "law_commits",
        "law_node_diffs",
        "law_commit_sources",
        "pipeline_progress",
        "pipeline_errors",
    ]
    dbstat_bytes: dict[str, int] = {}
    index_to_table: dict[str, str] = {}
    for row in conn.execute("SELECT name, tbl_name FROM sqlite_master WHERE type = 'index'").fetchall():
        index_to_table[row[0]] = row[1]

    try:
        for name, total_bytes in conn.execute(
            "SELECT name, SUM(pgsize) FROM dbstat GROUP BY name"
        ).fetchall():
            dbstat_bytes[name] = int(total_bytes or 0)
    except sqlite3.OperationalError:
        dbstat_bytes = {}

    table_stats: dict[str, dict[str, Any]] = {}
    for tbl in tables:
        row_count = int(conn.execute(f"SELECT COUNT(*) FROM {tbl}").fetchone()[0])
        tbl_bytes = dbstat_bytes.get(tbl, 0)
        idx_bytes = sum(
            sz for idx_name, sz in dbstat_bytes.items() if index_to_table.get(idx_name) == tbl
        )
        table_stats[tbl] = {
            "rows": row_count,
            "table_mb": round(tbl_bytes / (1024 * 1024), 3),
            "indexes_mb": round(idx_bytes / (1024 * 1024), 3),
            "total_mb": round((tbl_bytes + idx_bytes) / (1024 * 1024), 3),
        }

    db_file_mb = round(db_path.stat().st_size / (1024 * 1024), 2) if db_path.exists() else 0.0
    conn.close()

    report = {
        "passed": len(failures) == 0,
        "failures": failures,
        "db_file_mb": db_file_mb,
        "verify_elapsed_sec": round(time.perf_counter() - t0, 3),
        "checks": checks,
        "table_stats": table_stats,
    }

    if report_out is not None:
        report_out.parent.mkdir(parents=True, exist_ok=True)
        report_out.write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")

    return report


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


def _collect_act_report_entry(
    payload: ActWorkerPayload,
    index_rows: int,
) -> dict[str, Any]:
    non_init = [c for c in payload.commits if c.commit_type != "initial"]
    mod_commits = [c for c in non_init if c.commit_type == "modification"]
    meta_commits = [c for c in non_init if c.commit_type == "metadata_only"]
    linked = [c for c in non_init if c.sources]
    node_diffs = sum(len(c.diffs) for c in non_init)
    word_diffs = sum(
        1 for c in non_init for d in c.diffs if d.change_type == "modified" and d.word_diff is not None
    )
    inv_links = sum(len(c.sources) for c in non_init)
    uniq_nodes = payload.unique_nodes_count
    dedup_ratio = round(payload.total_node_instances / uniq_nodes, 2) if uniq_nodes else 0.0
    link_pct = round(100.0 * len(linked) / len(non_init), 1) if non_init else 100.0

    return {
        "codice": payload.codice,
        "label": MVP_11_LABELS.get(payload.codice, payload.codice),
        "status": payload.status,
        "index_rows": index_rows,
        "unique_xml_versions": len(payload.versions),
        "commits_total": len(payload.commits),
        "modification_commits": len(mod_commits),
        "metadata_only_commits": len(meta_commits),
        "total_node_instances": payload.total_node_instances,
        "unique_nodes_content_addressed": uniq_nodes,
        "dedup_ratio": dedup_ratio,
        "node_diffs_total": node_diffs,
        "word_diffs_generated": word_diffs,
        "commits_with_source": len(linked),
        "source_linking_pct": link_pct,
        "inverse_links_count": inv_links,
        "elapsed_sec": round(payload.duration_ms / 1000.0, 3),
    }


def run_pipeline(
    corpus_dir: Path,
    codici: list[str] | None,
    sqlite_out: Path | None = None,
    report_out: Path | None = None,
    samples_out: Path | None = None,
    *,
    workers: int = DEFAULT_WORKERS,
    reset: bool = False,
    min_free_gb: float = DEFAULT_MIN_FREE_GB,
    verbose: bool = True,
) -> dict[str, Any]:
    """Esegue la pipeline parallela con checkpoint/resume e salvaguardia spazio disco."""
    t0 = time.perf_counter()
    load_all = codici is None
    t_idx = time.perf_counter()

    if load_all or (codici is not None and len(codici) > 25):
        versions_by_act, raw_counts, codice_lookup = load_act_versions(
            corpus_dir,
            codici,
            check_exists=False,
            return_codice_lookup=True,
        )
    else:
        versions_by_act, raw_counts = load_act_versions(corpus_dir, codici, check_exists=True)
        codice_lookup = {}

    all_codici = codici if codici is not None else sorted(versions_by_act.keys())
    idx_elapsed = round(time.perf_counter() - t_idx, 3)

    if verbose:
        print(
            f"[index] caricati {len(all_codici)} atti ({sum(raw_counts.values())} righe indice) in {idx_elapsed}s",
            flush=True,
        )

    conn: sqlite3.Connection | None = None
    already_done: set[str] = set()
    if sqlite_out is not None:
        conn = init_sqlite(sqlite_out, reset=reset)
        already_done = {
            r[0]
            for r in conn.execute("SELECT act_codice FROM pipeline_progress WHERE status = 'ok'").fetchall()
        }

    pending_codici = [c for c in all_codici if c not in already_done]
    skipped_count = len(all_codici) - len(pending_codici)
    if verbose and skipped_count > 0:
        print(
            f"[resume] saltati {skipped_count} atti gia completati, restano {len(pending_codici)} atti",
            flush=True,
        )

    # Per piccoli lotti (<= 25 atti) risolviamo il lookup solo per le chiavi effettivamente necessarie
    deferred_lookup = not codice_lookup and len(pending_codici) <= 25
    keep_per_act_report = len(all_codici) <= 2000
    acts_report: list[dict[str, Any]] = []

    tot_index_rows = sum(raw_counts.get(c, 0) for c in all_codici)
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
    processed_ok = 0
    processed_err = 0
    stopped_for_disk_space = False
    min_free_bytes = int(min_free_gb * (1024 ** 3))

    # Traccia nodi unici in memoria solo se non c'e SQLite (per piccoli run senza DB)
    mem_unique_hashes: set[str] = set()
    mem_inverse_urns: dict[str, str | None] = {}
    deferred_payloads: list[ActWorkerPayload] = []

    def _consume_payload(payload: ActWorkerPayload) -> None:
        nonlocal tot_unique_versions, tot_commits, tot_mod_commits, tot_meta_commits
        nonlocal tot_node_instances, tot_node_diffs, tot_word_diffs
        nonlocal tot_non_init_commits, tot_linked_commits, tot_inverse_links
        nonlocal processed_ok, processed_err

        if deferred_lookup:
            deferred_payloads.append(payload)
            return

        if conn is not None:
            final_status = write_act_payload(conn, payload, codice_lookup)
        else:
            final_status = payload.status
            if codice_lookup:
                for commit in payload.commits:
                    for src in commit.sources:
                        if src.act_key is not None and src.act_key in codice_lookup:
                            src.source_codice = codice_lookup[src.act_key]

        if final_status == "ok":
            processed_ok += 1
        else:
            processed_err += 1

        non_init = [c for c in payload.commits if c.commit_type != "initial"]
        mod_c = sum(1 for c in non_init if c.commit_type == "modification")
        meta_c = sum(1 for c in non_init if c.commit_type == "metadata_only")
        linked_c = sum(1 for c in non_init if c.sources)
        n_diffs = sum(len(c.diffs) for c in non_init)
        w_diffs = sum(
            1 for c in non_init for d in c.diffs if d.change_type == "modified" and d.word_diff is not None
        )
        inv_l = sum(len(c.sources) for c in non_init)

        tot_unique_versions += len(payload.versions)
        tot_commits += len(payload.commits)
        tot_mod_commits += mod_c
        tot_meta_commits += meta_c
        tot_node_instances += payload.total_node_instances
        tot_node_diffs += n_diffs
        tot_word_diffs += w_diffs
        tot_non_init_commits += len(non_init)
        tot_linked_commits += linked_c
        tot_inverse_links += inv_l

        if conn is None:
            for n in payload.nodes:
                mem_unique_hashes.add(n.node_hash)
            for c in non_init:
                for s in c.sources:
                    if s.source_urn not in mem_inverse_urns or not mem_inverse_urns[s.source_urn]:
                        mem_inverse_urns[s.source_urn] = s.source_codice

        if keep_per_act_report:
            acts_report.append(_collect_act_report_entry(payload, raw_counts.get(payload.codice, 0)))

    def _check_disk_and_log(done_in_run: int, total_pending: int) -> bool:
        nonlocal stopped_for_disk_space
        if sqlite_out is not None and done_in_run > 0 and done_in_run % DISK_CHECK_INTERVAL == 0:
            free_bytes = shutil.disk_usage(sqlite_out.parent).free
            if free_bytes < min_free_bytes:
                stopped_for_disk_space = True
                if verbose:
                    print(
                        f"[disk-guard] spazio libero {free_bytes / (1024**3):.2f} GB < {min_free_gb:.2f} GB: arresto pulito",
                        flush=True,
                    )
                return False

        if verbose and done_in_run > 0 and (done_in_run % PROGRESS_LOG_INTERVAL == 0 or done_in_run == total_pending):
            elapsed = max(0.001, time.perf_counter() - t0)
            rate = done_in_run / elapsed
            remaining = total_pending - done_in_run
            eta_min = (remaining / rate) / 60.0 if rate > 0 else 0.0
            db_mb = round(sqlite_out.stat().st_size / (1024 * 1024), 1) if (sqlite_out and sqlite_out.exists()) else 0.0
            free_gb = (
                round(shutil.disk_usage(sqlite_out.parent).free / (1024 ** 3), 2)
                if sqlite_out
                else 0.0
            )
            print(
                f"[progress] {done_in_run + skipped_count}/{len(all_codici)} "
                f"(run: {done_in_run}/{total_pending}, ok={processed_ok}, err={processed_err}) "
                f"rate={rate:.1f} atti/s ETA={eta_min:.1f}m db={db_mb}MB free={free_gb}GB",
                flush=True,
            )
        return True

    corpus_dir_str = str(corpus_dir)
    effective_workers = max(1, min(workers, len(pending_codici))) if pending_codici else 1
    done_in_run = 0

    if pending_codici:
        if effective_workers == 1:
            for codice in pending_codici:
                payload = _process_act_worker((codice, versions_by_act.get(codice, []), corpus_dir_str))
                _consume_payload(payload)
                done_in_run += 1
                if not _check_disk_and_log(done_in_run, len(pending_codici)):
                    break
        else:
            max_in_flight = effective_workers * 4
            pending_queue: deque[str] = deque(pending_codici)
            in_flight: set[Future[ActWorkerPayload]] = set()

            with ProcessPoolExecutor(max_workers=effective_workers) as pool:
                while pending_queue and len(in_flight) < max_in_flight:
                    c = pending_queue.popleft()
                    in_flight.add(pool.submit(_process_act_worker, (c, versions_by_act.get(c, []), corpus_dir_str)))

                while in_flight:
                    done_set, in_flight = wait(in_flight, return_when=FIRST_COMPLETED)
                    for fut in done_set:
                        payload = fut.result()
                        _consume_payload(payload)
                        done_in_run += 1
                        if not _check_disk_and_log(done_in_run, len(pending_codici)):
                            pending_queue.clear()
                            break

                    if not stopped_for_disk_space:
                        while pending_queue and len(in_flight) < max_in_flight:
                            c = pending_queue.popleft()
                            in_flight.add(
                                pool.submit(_process_act_worker, (c, versions_by_act.get(c, []), corpus_dir_str))
                            )

    if deferred_lookup and deferred_payloads:
        needed_keys = {
            src.act_key
            for p in deferred_payloads
            for c in p.commits
            for src in c.sources
            if src.act_key is not None
        }
        codice_lookup = build_act_codice_lookup(corpus_dir, needed_keys)
        deferred_lookup = False
        for p in deferred_payloads:
            _consume_payload(p)

    # Ordina acts_report nell'ordine richiesto se applicabile
    if keep_per_act_report and acts_report:
        order_map = {c: i for i, c in enumerate(all_codici)}
        acts_report.sort(key=lambda r: order_map.get(r["codice"], 0))

    sqlite_stats: dict[str, Any] = {}
    if conn is not None and sqlite_out is not None:
        finalize_sqlite(conn)
        global_unique_nodes = int(conn.execute("SELECT COUNT(*) FROM law_nodes").fetchone()[0])
        distinct_modifying_acts = int(
            conn.execute("SELECT COUNT(DISTINCT source_urn) FROM law_commit_sources").fetchone()[0]
        )
        distinct_modifying_acts_with_codice = int(
            conn.execute(
                "SELECT COUNT(DISTINCT source_urn) FROM law_commit_sources WHERE source_codice IS NOT NULL"
            ).fetchone()[0]
        )
        if skipped_count > 0:
            # Aggiorna totali dal DB per avere numeri completi anche dopo resume
            tot_unique_versions = int(conn.execute("SELECT COUNT(*) FROM law_versions").fetchone()[0])
            tot_commits = int(conn.execute("SELECT COUNT(*) FROM law_commits").fetchone()[0])
            tot_mod_commits = int(
                conn.execute("SELECT COUNT(*) FROM law_commits WHERE commit_type = 'modification'").fetchone()[0]
            )
            tot_meta_commits = int(
                conn.execute("SELECT COUNT(*) FROM law_commits WHERE commit_type = 'metadata_only'").fetchone()[0]
            )
            tot_node_diffs = int(conn.execute("SELECT COUNT(*) FROM law_node_diffs").fetchone()[0])
            tot_word_diffs = int(
                conn.execute(
                    "SELECT COUNT(*) FROM law_node_diffs WHERE change_type = 'modified' AND word_diff IS NOT NULL"
                ).fetchone()[0]
            )
            tot_non_init_commits = int(
                conn.execute("SELECT COUNT(*) FROM law_commits WHERE commit_type != 'initial'").fetchone()[0]
            )
            tot_linked_commits = int(
                conn.execute(
                    """
                    SELECT COUNT(*) FROM law_commits c
                    WHERE c.commit_type != 'initial'
                      AND EXISTS (SELECT 1 FROM law_commit_sources s WHERE s.commit_id = c.id)
                    """
                ).fetchone()[0]
            )
            tot_inverse_links = int(conn.execute("SELECT COUNT(*) FROM law_commit_sources").fetchone()[0])

        smoke_codice = all_codici[0] if all_codici else ""
        sqlite_stats = {
            "db_size_mb": round(sqlite_out.stat().st_size / (1024 * 1024), 2),
            "timeline_smoke_check": len(query_commit_timeline(conn, smoke_codice, limit=5)) if smoke_codice else 0,
            "current_nodes_total": int(conn.execute("SELECT COUNT(*) FROM law_current_nodes").fetchone()[0]),
        }
        if samples_out is not None:
            samples_payload = extract_samples(conn)
            samples_out.parent.mkdir(parents=True, exist_ok=True)
            samples_out.write_text(json.dumps(samples_payload, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
        conn.close()
    else:
        global_unique_nodes = len(mem_unique_hashes)
        distinct_modifying_acts = len(mem_inverse_urns)
        distinct_modifying_acts_with_codice = sum(1 for v in mem_inverse_urns.values() if v)

    global_dedup_ratio = round(tot_node_instances / global_unique_nodes, 2) if global_unique_nodes else 0.0
    global_link_pct = (
        round(100.0 * tot_linked_commits / tot_non_init_commits, 1) if tot_non_init_commits else 100.0
    )
    total_elapsed = round(time.perf_counter() - t0, 3)

    report: dict[str, Any] = {
        "acts_count": len(all_codici),
        "workers": effective_workers,
        "resumed_skipped": skipped_count,
        "processed_ok": processed_ok,
        "processed_error": processed_err,
        "stopped_for_disk_space": stopped_for_disk_space,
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
    parser.add_argument("--verify", metavar="SQLITE_PATH", help="Esegue la suite di verifica integrita su un DB SQLite esistente")
    parser.add_argument("--verify-report-out", help="Percorso del JSON di report per --verify")
    parser.add_argument("--expected-acts", type=int, help="Numero atteso di atti per la verifica copertura")

    parser.add_argument("--corpus-dir", help="Cartella radice del corpus Normattiva")
    group = parser.add_mutually_exclusive_group()
    group.add_argument("--mvp-11", action="store_true", help="Esegue sul blocco MVP degli 11 atti")
    group.add_argument("--acts", help="Lista di codici redazionali separati da virgola")
    group.add_argument("--all", action="store_true", help="Esegue su tutti gli atti presenti in versioni.jsonl")
    group.add_argument("--sample", type=int, metavar="N", help="Campiona deterministicamente N atti dal corpus")

    parser.add_argument("--seed", type=int, default=42, help="Seed deterministico per --sample (default: 42)")
    parser.add_argument("--workers", type=int, default=DEFAULT_WORKERS, help=f"Numero di worker paralleli (default: {DEFAULT_WORKERS})")
    parser.add_argument("--reset", action="store_true", help="Ricrea il DB SQLite da zero invece di fare resume")
    parser.add_argument("--min-free-gb", type=float, default=DEFAULT_MIN_FREE_GB, help="Soglia minima di spazio libero in GB (default: 2.5)")
    parser.add_argument("--sqlite-out", help="Percorso del DB SQLite locale")
    parser.add_argument("--report-out", help="Percorso del report JSON di riepilogo")
    parser.add_argument("--samples-out", help="Percorso del JSON con gli esempi di commit/diff e vista inversa")
    args = parser.parse_args()

    if args.verify:
        vrep = verify_sqlite(
            Path(args.verify),
            expected_acts=args.expected_acts,
            report_out=Path(args.verify_report_out) if args.verify_report_out else None,
        )
        print(json.dumps(vrep, ensure_ascii=False, indent=2))
        sys.exit(0 if vrep["passed"] else 1)

    if not args.corpus_dir:
        parser.error("--corpus-dir e obbligatorio quando non si usa --verify")

    corpus_dir = Path(args.corpus_dir)
    if args.mvp_11:
        codici: list[str] | None = MVP_11_ACTS
    elif args.acts:
        codici = [c.strip() for c in args.acts.split(",") if c.strip()]
    elif args.all:
        codici = None
    elif args.sample is not None:
        all_list = list_all_act_codici(corpus_dir)
        rng = random.Random(args.seed)
        k = min(args.sample, len(all_list))
        codici = sorted(rng.sample(all_list, k))
    else:
        parser.error("Specificare una modalita tra --mvp-11, --acts, --all, --sample N o --verify")

    report = run_pipeline(
        corpus_dir=corpus_dir,
        codici=codici,
        sqlite_out=Path(args.sqlite_out) if args.sqlite_out else None,
        report_out=Path(args.report_out) if args.report_out else None,
        samples_out=Path(args.samples_out) if args.samples_out else None,
        workers=args.workers,
        reset=args.reset,
        min_free_gb=args.min_free_gb,
    )
    print(json.dumps(report["totals"], ensure_ascii=False, indent=2))


if __name__ == "__main__":
    main()
