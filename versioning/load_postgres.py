"""Carica il DB SQLite della pipeline su Postgres/Supabase con COPY, tramite psql (nessuna dipendenza Python).

    export DATABASE_URL='postgresql://...'     # connessione diretta o session pooler, non transaction pooler
    python3 -m versioning.load_postgres --sqlite db.sqlite --check                    # solo controlli locali
    python3 -m versioning.load_postgres --sqlite db.sqlite --apply-migration          # schema, dati, verifica

Non cancella ne sovrascrive mai righe. Ogni tabella e caricata in un unico COPY: se si interrompe, quella tabella
resta vuota e basta rilanciare. Una tabella con un numero di righe diverso da SQLite ferma il caricamento.
"""

from __future__ import annotations

import argparse
import json
import os
import random
import sqlite3
import subprocess
import sys
import time
from pathlib import Path
from urllib.parse import parse_qs, unquote, urlsplit

SCHEMA = "law_versioning"
MIGRATION = Path(__file__).parent / "migrations" / "0001_law_versioning.sql"
# Ordine imposto dalle chiavi esterne
TABLES: dict[str, list[str]] = {
    "law_acts": ["codice", "urn", "eli", "frbr_uri", "tipo", "data_atto", "gu_date", "titolo", "parse_status",
                 "failed_versions", "repealed_by"],
    "law_versions": ["id", "act_codice", "tag", "is_original", "vigenza_date", "version_seq", "xml_sha256",
                     "node_count", "event_count", "tree_digest", "recovered"],
    "law_nodes": ["node_hash", "node_type", "num", "heading", "text_body", "char_len"],
    "law_current_nodes": ["act_codice", "version_id", "node_key", "node_hash", "eid", "position"],
    "law_commits": ["id", "commit_hash", "act_codice", "version_id", "parent_commit_id", "commit_type",
                    "vigenza_date", "effective_date", "date_precision", "summary", "nodes_added", "nodes_modified",
                    "nodes_removed"],
    "law_node_diffs": ["id", "commit_id", "act_codice", "node_key", "eid", "node_type", "change_type",
                       "old_node_hash", "new_node_hash", "word_diff", "meta_diff", "words_added", "words_deleted",
                       "old_position", "new_position", "prev_key"],
    "law_commit_sources": ["id", "commit_id", "source_urn", "source_codice", "source_label", "event_date",
                           "match_method", "confidence"],
}
DATE_COLUMNS = {"data_atto", "gu_date", "vigenza_date", "effective_date", "event_date"}
JSON_COLUMNS = {"word_diff", "meta_diff"}
BOOL_COLUMNS = {"is_original", "recovered"}
_ESCAPES = str.maketrans({"\\": "\\\\", "\t": "\\t", "\n": "\\n", "\r": "\\r"})


class LoadError(RuntimeError):
    pass


def copy_line(row: tuple) -> str:
    return "\t".join("\\N" if v is None else str(v).translate(_ESCAPES) for v in row) + "\n"


def pg_env(url: str) -> dict[str, str]:
    """Variabili PG* dall'URL: la password non finisce nella riga di comando, visibile agli altri processi."""
    u = urlsplit(url)
    if u.scheme not in ("postgres", "postgresql") or not u.hostname:
        raise LoadError("DATABASE_URL non valido: atteso postgresql://utente:password@host:porta/db")
    env = dict(os.environ, PGHOST=u.hostname, PGPORT=str(u.port or 5432), PGDATABASE=unquote(u.path[1:]) or "postgres")
    env.pop("DATABASE_URL", None)
    if u.username:
        env["PGUSER"] = unquote(u.username)
    if u.password:
        env["PGPASSWORD"] = unquote(u.password)
    for key, values in parse_qs(u.query).items():
        if key in ("sslmode", "sslrootcert"):
            env["PG" + key.upper()] = values[0]
        elif key == "host":
            env["PGHOST"] = values[0]
    env["PGCLIENTENCODING"] = "UTF8"
    return env


# Supabase interrompe di norma le query lunghe; un SET funziona anche dove il pooler rifiuta PGOPTIONS
PSQL = ["psql", "-X", "-q", "-v", "ON_ERROR_STOP=1", "-c", "set statement_timeout = 0"]


def query(env: dict[str, str], sql: str) -> list[list[str]]:
    r = subprocess.run([*PSQL, "-A", "-t", "-F", "\t", "-f", "-"], input=sql, env=env, capture_output=True, text=True)
    if r.returncode:
        raise LoadError(r.stderr.strip()[:1000])
    return [line.split("\t") for line in r.stdout.splitlines() if line]


def check_source(conn: sqlite3.Connection) -> dict[str, int]:
    """Cio che Postgres rifiuterebbe a meta caricamento. Ritorna le righe per tabella."""
    counts, problems = {}, []
    for table, cols in TABLES.items():
        tests = ["COUNT(*)"]
        for c in cols:
            if c in DATE_COLUMNS:
                tests.append(f"SUM({c} IS NOT NULL AND date({c}) IS NOT {c})")
            elif c in JSON_COLUMNS:
                tests.append(f"SUM({c} IS NOT NULL AND (NOT json_valid({c}) OR instr({c}, '\\u0000') > 0))")
            else:
                tests.append(f"SUM(typeof({c}) = 'text' AND instr({c}, char(0)) > 0)")
        total, *bad = conn.execute(f"SELECT {', '.join(tests)} FROM {table}").fetchone()
        counts[table] = total
        problems += [f"{table}.{c}: {n} valori non validi" for c, n in zip(cols, bad) if n]
    if not counts["law_acts"]:
        problems.append("law_acts e vuota")
    if problems:
        raise LoadError("; ".join(problems))
    return counts


def copy_table(conn: sqlite3.Connection, env: dict[str, str], table: str) -> None:
    cols = ", ".join(TABLES[table])
    p = subprocess.Popen([*PSQL, "-f", "-"], env=env, stdin=subprocess.PIPE, stdout=subprocess.DEVNULL,
                         stderr=subprocess.PIPE)
    assert p.stdin is not None and p.stderr is not None
    # Il commit parte solo dopo l'ultima riga: se questo processo muore a meta, Postgres annulla tutto
    try:
        p.stdin.write(f"begin;\ncopy {SCHEMA}.{table} ({cols}) from stdin;\n".encode())
        cur = conn.execute(f"SELECT {cols} FROM {table} ORDER BY rowid" if table != "law_current_nodes"
                           else f"SELECT {cols} FROM {table}")
        while rows := cur.fetchmany(2000):
            p.stdin.write("".join(map(copy_line, rows)).encode())
        p.stdin.write(b"\\.\ncommit;\n")
        p.stdin.close()
    except BrokenPipeError:
        pass  # il motivo e in stderr
    except BaseException:
        p.kill()
        raise
    err = p.stderr.read().decode(errors="replace")
    if p.wait():
        raise LoadError(f"{table}: {err.strip()[:1000]}")


def _rows_for_act(table: str) -> str:
    cols = TABLES[table]
    where = {
        "law_acts": "codice = {a}",
        "law_nodes": "node_hash in (select node_hash from {s}law_current_nodes where act_codice = {a} "
                     "union select old_node_hash from {s}law_node_diffs where act_codice = {a} "
                     "union select new_node_hash from {s}law_node_diffs where act_codice = {a})",
        "law_commit_sources": "commit_id in (select id from {s}law_commits where act_codice = {a})",
    }.get(table, "act_codice = {a}")
    return f"select {', '.join(cols)} from {{s}}{table} where {where}"


def _normalize(table: str, rows: list) -> list[str]:
    cols, out = TABLES[table], []
    for row in rows:
        values = []
        for c, v in zip(cols, row):
            if v is not None and c in JSON_COLUMNS:
                v = json.loads(v) if isinstance(v, str) else v
            elif v is not None and c in BOOL_COLUMNS:
                v = bool(v)
            values.append(v)
        out.append(json.dumps(values, ensure_ascii=False, sort_keys=True))
    return sorted(out)


def compare_acts(conn: sqlite3.Connection, env: dict[str, str], codici: list[str]) -> list[str]:
    """Confronta riga per riga, in tutte le tabelle, gli atti indicati. Ritorna le differenze."""
    script = []
    for i, codice in enumerate(codici):
        literal = "'" + codice.replace("'", "''") + "'"
        for table in TABLES:
            sql = _rows_for_act(table).format(a=literal, s=f"{SCHEMA}.")
            values = ", ".join(TABLES[table])
            script.append(f"copy (select json_build_array({i}, '{table}', {values}) from ({sql}) q) to stdout "
                          "with (format csv, quote E'\\x01', delimiter E'\\x02');")
    r = subprocess.run([*PSQL, "-f", "-"], input="\n".join(script), env=env, capture_output=True, text=True)
    if r.returncode:
        raise LoadError(r.stderr.strip()[:1000])
    remote: dict[tuple[int, str], list[list]] = {}
    for line in r.stdout.split("\n"):
        if line:
            # Un campo che contiene un a capo o il separatore viene racchiuso fra \x01: json non ne contiene mai
            i, table, *values = json.loads(line.strip("\x01"))
            remote.setdefault((i, table), []).append(values)
    diffs = []
    for i, codice in enumerate(codici):
        for table in TABLES:
            local = conn.execute(_rows_for_act(table).format(a="?1", s=""), (codice,)).fetchall()
            if _normalize(table, local) != _normalize(table, remote.get((i, table), [])):
                diffs.append(f"{codice}: {table}")
    return diffs


def load(sqlite_path: Path, url: str, *, apply_migration: bool = False, sample: int = 300) -> dict:
    env = pg_env(url)
    conn = sqlite3.connect(f"file:{sqlite_path}?mode=ro", uri=True)
    start = time.time()
    counts = check_source(conn)
    if apply_migration:
        r = subprocess.run([*PSQL, "-1", "-f", str(MIGRATION)], env=env, capture_output=True, text=True)
        if r.returncode:
            raise LoadError(f"migrazione: {r.stderr.strip()[:1000]}")
    count_sql = " union all ".join(f"select '{t}', count(*) from {SCHEMA}.{t}" for t in TABLES)
    before = {t: int(n) for t, n in query(env, count_sql)}
    # Tutti i controlli prima di scrivere qualcosa
    dirty = [f"{t} ({before[t]} righe, attese 0 o {counts[t]})" for t in TABLES if before[t] not in (0, counts[t])]
    if dirty:
        raise LoadError("Tabelle con dati di un altro caricamento, non le tocco: " + ", ".join(dirty))
    for table in TABLES:
        if before[table] == counts[table]:
            print(f"{table}: gia a posto ({counts[table]} righe)", file=sys.stderr, flush=True)
            continue
        t0 = time.time()
        copy_table(conn, env, table)
        print(f"{table}: {counts[table]} righe in {time.time() - t0:.0f}s", file=sys.stderr, flush=True)
    # COPY con id espliciti non fa avanzare le sequenze
    query(env, "\n".join(
        f"select setval(pg_get_serial_sequence('{SCHEMA}.{t}', 'id'), greatest((select max(id) from {SCHEMA}.{t}), 1));"
        for t, cols in TABLES.items() if cols[0] == "id"
    ) + "\n" + "\n".join(f"analyze {SCHEMA}.{t};" for t in TABLES))
    after = {t: int(n) for t, n in query(env, count_sql)}
    codici = [r[0] for r in conn.execute("SELECT codice FROM law_acts ORDER BY codice")]
    most_versions = [r[0] for r in conn.execute(
        "SELECT act_codice FROM law_versions GROUP BY act_codice ORDER BY COUNT(*) DESC, act_codice LIMIT 5")]
    chosen = sorted({*random.Random(1).sample(codici, min(sample, len(codici))), *most_versions})
    differences = []
    for i in range(0, len(chosen), 25):
        differences += compare_acts(conn, env, chosen[i:i + 25])
    sizes = query(env, "select relname, pg_table_size(c.oid), pg_indexes_size(c.oid) from pg_class c "
                       f"join pg_namespace n on n.oid = relnamespace where nspname = '{SCHEMA}' and relkind = 'r' "
                       "order by 1")
    return {
        "passed": after == counts and not differences,
        "rows_expected": counts,
        "rows_loaded": after,
        "acts_compared": len(chosen),
        "differences": differences[:50],
        "size_mb": {t: {"table": round(int(a) / 2**20, 1), "indexes": round(int(b) / 2**20, 1)} for t, a, b in sizes},
        "total_mb": round(sum(int(a) + int(b) for _, a, b in sizes) / 2**20, 1),
        "elapsed_sec": round(time.time() - start, 1),
    }


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--sqlite", type=Path, required=True)
    ap.add_argument("--check", action="store_true", help="controlla solo il file SQLite, senza connettersi")
    ap.add_argument("--apply-migration", action="store_true")
    ap.add_argument("--sample", type=int, default=300, help="atti da confrontare riga per riga dopo il caricamento")
    ap.add_argument("--report-out", type=Path)
    args = ap.parse_args()
    if not args.sqlite.is_file():
        ap.error(f"file non trovato: {args.sqlite}")
    try:
        if args.check:
            conn = sqlite3.connect(f"file:{args.sqlite}?mode=ro", uri=True)
            report = {"passed": True, "rows": check_source(conn)}
        else:
            url = os.environ.get("DATABASE_URL")
            if not url:
                ap.error("manca la variabile DATABASE_URL")
            report = load(args.sqlite, url, apply_migration=args.apply_migration, sample=args.sample)
    except LoadError as exc:
        print(f"ERRORE: {exc}", file=sys.stderr)
        return 1
    text = json.dumps(report, ensure_ascii=False, indent=2)
    if args.report_out:
        args.report_out.write_text(text + "\n", encoding="utf-8")
    print(text)
    return 0 if report["passed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
