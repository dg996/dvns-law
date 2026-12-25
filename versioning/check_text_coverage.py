"""Confronta il testo dell'XML con quello finito nei nodi, su un campione di atti.

`--verify` controlla che il DB sia coerente con se stesso; questo controlla che il parser non perda
testo di legge. Ogni frammento di <body> e degli allegati che non si ritrova nei nodi finisce in uno di
questi gruppi:

- anchor: manca solo il rimando a nota in coda ("(40)"), tolto apposta;
- aggiornamento: nota AGGIORNAMENTO, o quello che la segue nello stesso articolo o allegato;
- nota_all_art: "Nota all'art. N:" e quello che la segue nello stesso comma;
- lost: tutto il resto. E l'unico gruppo che conta in lost_pct.

I due gruppi di note hanno esempi a campione, da leggere: li dentro non deve esserci testo di legge.
Sola lettura.

    python3 -m versioning.check_text_coverage --corpus-dir CORPUS --sample 5000 --workers 6 --out coverage.json
"""

from __future__ import annotations

import argparse
import json
import random
import re
from collections import Counter, defaultdict
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path
from typing import Any

from lxml import etree

from .extract_akn import (
    _AGGIORNAMENTO_TAIL_RE,
    _NBSP_RE,
    _NOTE_ALL_ART_RE,
    EDITORIAL_TAGS,
    NS,
    QUOTED_TAGS,
    SNAPSHOT_VERSION_NUM,
    _local_name,
    load_act_versions,
    parse_akn_bytes,
    read_xml_bytes,
)

# Rimandi a nota in coda a un frammento, anche da soli (". (32)")
_ANCHORS_RE = re.compile(r"(?:\s*\(\(?\s*\d{1,4}(?!\d)[a-zA-Z]?\s*\)\)?|\s+\d{1,4}(?!\d))+[\s)]*$")
_KINDS = ("anchor", "aggiornamento", "nota_all_art", "lost")


def _canon(text: str) -> str:
    # Senza parentesi: i marcatori ((...)) possono stare a cavallo di due frammenti
    return re.sub(r"[\s()]+", "", _NBSP_RE.sub(" ", text))


def _fragments(root: etree._Element) -> list[tuple[str, str, int, int]]:
    """(percorso, testo, id dell'articolo o allegato, id del comma) di ogni frammento, note a margine escluse."""
    out: list[tuple[str, str, int, int]] = []
    counter = 0

    def add(path: tuple[str, ...], text: str | None, unit: int, block: int) -> None:
        if text and text.strip():
            out.append(("/".join(path[-4:]), text, unit, block))

    def walk(el: etree._Element, path: tuple[str, ...], unit: int, block: int, quoted: bool) -> None:
        nonlocal counter
        name = _local_name(el.tag)
        if not name or name in EDITORIAL_TAGS:
            return
        quoted = quoted or name in QUOTED_TAGS
        if not quoted and name in ("article", "mainBody"):
            counter += 1
            unit = block = counter
        elif not quoted and name in ("paragraph", "point"):
            counter += 1
            block = counter
        here = path + (name,)
        add(here, el.text, unit, block)
        for child in el:
            walk(child, here, unit, block, quoted)
            add(here, child.tail, unit, block)

    for tag in ("body", "mainBody"):
        for el in root.iter(NS + tag):
            walk(el, (), 0, 0, False)
    return out


def coverage_of(raw: bytes) -> dict[str, Any]:
    root = etree.fromstring(raw, etree.XMLParser(huge_tree=True))
    nodes = parse_akn_bytes(raw).nodes
    have = "\n".join(_canon(v) for n in nodes for v in (n.num, n.heading, n.text) if v)
    total = 0
    chars: Counter[str] = Counter()
    found: list[tuple[str, str, str]] = []
    note_unit = note_block = -1  # articolo (o allegato) e comma in cui e cominciata una nota
    for path, text, unit, block in _fragments(root):
        canon = _canon(text)
        if not canon:
            continue
        total += len(canon)
        flat = " ".join(_NBSP_RE.sub(" ", text).split())
        # Dove comincia la nota dentro il frammento: quello che sta prima deve essere nei nodi
        cuts = [("aggiornamento", _AGGIORNAMENTO_TAIL_RE.search(flat))]
        if "mainBody" not in path and path.split("/")[-1] != "num":
            cuts.append(("nota_all_art", _NOTE_ALL_ART_RE.search(flat)))
        hits = [(m.start(), kind) for kind, m in cuts if m]
        before, note_kind = flat, ""
        if unit == note_unit:
            note_kind = "aggiornamento"
        elif block == note_block:
            note_kind = "nota_all_art"
        elif hits:
            start, note_kind = min(hits)
            before = flat[:start]
            if note_kind == "aggiornamento":
                note_unit = unit
            else:
                note_block = block
        if canon in have or not re.search(r"\w", canon):  # le righe di soli trattini non sono testo
            continue

        def put(kind: str, piece: str) -> None:
            if _canon(piece):
                chars[kind] += len(_canon(piece))
                found.append((kind, path, piece))

        if note_kind and before == flat:
            put(note_kind, flat)
            continue
        put(note_kind or "lost", flat[len(before):])
        if _canon(before) in have:
            continue
        trimmed = _ANCHORS_RE.sub("", before)
        if _canon(trimmed) in have:
            put("anchor", before[len(trimmed):])
        else:
            put("lost", before)
    quoted = sum(1 for el in root.iter() if _local_name(el.tag) in QUOTED_TAGS)
    return {"total": total, "chars": dict(chars), "found": found, "quoted": quoted}


def _worker(task: tuple[str, str]) -> tuple[str, dict[str, Any] | None]:
    codice, path = task
    try:
        return codice, coverage_of(read_xml_bytes(path))
    except Exception:  # file illeggibili: gia segnalati dalla pipeline
        return codice, None


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--corpus-dir", required=True)
    ap.add_argument("--sample", type=int, default=5000)
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--workers", type=int, default=6)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    corpus = Path(args.corpus_dir)
    by_act, _ = load_act_versions(corpus, None, check_exists=False)
    codici = sorted(c for c, v in by_act.items() if v)
    chosen = sorted(random.Random(args.seed).sample(codici, min(args.sample, len(codici))))
    tasks = [(c, str(corpus / "store" / by_act[c][-1].storage_path)) for c in chosen]

    chars: Counter[str] = Counter()
    lost_by_path: Counter[str] = Counter()
    per_act: dict[str, dict[str, list[str]]] = {k: defaultdict(list) for k in _KINDS}
    worst: list[tuple[float, int, str]] = []
    total = checked = errors = with_quotes = 0
    with ProcessPoolExecutor(max_workers=max(1, args.workers)) as pool:
        for codice, r in pool.map(_worker, tasks, chunksize=20):
            if r is None:
                errors += 1
                continue
            checked += 1
            total += r["total"]
            chars.update(r["chars"])
            with_quotes += r["quoted"] > 0
            lost = r["chars"].get("lost", 0)
            if lost:
                worst.append((round(100 * lost / r["total"], 2), lost, codice))
            for kind, path, text in r["found"]:
                if kind == "lost":
                    lost_by_path[path] += len(_canon(text))
                if len(text) > 25 or kind == "lost":
                    per_act[kind][codice].append(f"[{path}] {text[:300]}" + (" [...] " + text[-80:] if len(text) > 380 else ""))

    def examples(kind: str, limit: int, per: int) -> list[str]:
        """Pochi per atto, cosi un codice pieno di note non riempie tutta la lista."""
        rng = random.Random(args.seed)
        pool_ = [f"{c}: {t}" for c, ts in per_act[kind].items() for t in rng.sample(ts, min(per, len(ts)))]
        return sorted(rng.sample(pool_, min(limit, len(pool_))))

    report = {
        "acts_checked": checked,
        "acts_unreadable": errors,
        "chars_total": total,
        "lost_pct": round(100 * chars["lost"] / total, 4) if total else 0.0,
        "acts_with_loss": len(worst),
        "acts_with_quoted_tags": with_quotes,
        "chars_by_kind": {k: chars[k] for k in _KINDS},
        "lost_by_path": dict(lost_by_path.most_common(30)),
        "worst_acts": [
            {"act_codice": c, "lost_pct": pct, "chars_lost": n} for pct, n, c in sorted(worst, reverse=True)[:30]
        ],
        "lost_examples": examples("lost", 120, 4),
        "nota_all_art_examples": examples("nota_all_art", 40, 2),
        "aggiornamento_examples": examples("aggiornamento", 40, 1),
        "snapshot_dates_whole_corpus": dict(
            Counter(
                e.vigenza_date for v in by_act.values() for e in v if e.version_num == SNAPSHOT_VERSION_NUM
            ).most_common(20)
        ),
    }
    Path(args.out).write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if not isinstance(v, (list, dict))}, indent=2))


if __name__ == "__main__":
    main()
