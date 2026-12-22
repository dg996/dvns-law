"""Confronta il testo dell'XML con quello finito nei nodi, su un campione di atti.

`--verify` controlla che il DB sia coerente con se stesso; questo controlla che il parser non perda
testo di legge. Ogni frammento di testo di <body> e degli allegati che non si ritrova nei nodi viene
contato e raggruppato per percorso dei tag, con esempi. Sola lettura.

    python3 -m versioning.check_text_coverage --corpus-dir CORPUS --sample 5000 --out coverage.json
"""

from __future__ import annotations

import argparse
import json
import random
from collections import Counter, defaultdict
from pathlib import Path
from typing import Any

from lxml import etree

from .extract_akn import (
    EDITORIAL_TAGS,
    NS,
    QUOTED_TAGS,
    SNAPSHOT_VERSION_NUM,
    _local_name,
    _NBSP_RE,
    load_act_versions,
    parse_akn_bytes,
    read_xml_bytes,
)


def _canon(text: str) -> str:
    return "".join(_NBSP_RE.sub(" ", text).split()).replace("((", "").replace("))", "")


def _fragments(root: etree._Element) -> list[tuple[str, str]]:
    """(percorso dei tag, testo) di ogni frammento di body e allegati, note editoriali escluse."""
    out: list[tuple[str, str]] = []

    def walk(el: etree._Element, path: tuple[str, ...]) -> None:
        name = _local_name(el.tag)
        if not name or name in EDITORIAL_TAGS:
            return
        here = path + (name,)
        if el.text and el.text.strip():
            out.append(("/".join(here[-4:]), el.text))
        for child in el:
            walk(child, here)
            if child.tail and child.tail.strip():
                out.append(("/".join(here[-4:]), child.tail))

    for tag in ("body", "mainBody"):
        for el in root.iter(NS + tag):
            walk(el, ())
    return out


def coverage_of(raw: bytes) -> dict[str, Any]:
    root = etree.fromstring(raw, etree.XMLParser(huge_tree=True))
    nodes = parse_akn_bytes(raw).nodes
    have = "\n".join(_canon(v) for n in nodes for v in (n.num, n.heading, n.text) if v)
    total = lost = 0
    missing: list[tuple[str, str]] = []
    after_note: list[tuple[str, str]] = []
    in_note = False
    for path, text in _fragments(root):
        canon = _canon(text)
        # Le note AGGIORNAMENTO sono tolte apposta. Quello che le segue e contato a parte (after_note):
        # di solito e ancora nota, ma va guardato perche potrebbe essere testo di legge.
        if canon.startswith("---") or canon.startswith("AGGIORNAMENTO("):
            in_note = True
        elif path.endswith("/num") or path == "num":
            in_note = False
        if not canon:
            continue
        total += len(canon)
        if canon in have:
            continue
        if in_note:
            after_note.append((path, " ".join(text.split())))
        else:
            lost += len(canon)
            missing.append((path, " ".join(text.split())))
    quoted = sum(1 for el in root.iter() if _local_name(el.tag) in QUOTED_TAGS)
    return {"total": total, "lost": lost, "missing": missing, "after_note": after_note, "quoted": quoted}


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    ap.add_argument("--corpus-dir", required=True)
    ap.add_argument("--sample", type=int, default=5000)
    ap.add_argument("--seed", type=int, default=42)
    ap.add_argument("--out", required=True)
    args = ap.parse_args()

    corpus = Path(args.corpus_dir)
    by_act, _ = load_act_versions(corpus, None, check_exists=False)
    snapshot_dates = Counter(
        e.vigenza_date for v in by_act.values() for e in v if e.version_num == SNAPSHOT_VERSION_NUM
    )
    codici = sorted(c for c, v in by_act.items() if v)
    chosen = sorted(random.Random(args.seed).sample(codici, min(args.sample, len(codici))))

    lost_by_path: Counter[str] = Counter()
    examples: dict[str, list[str]] = defaultdict(list)
    worst: list[tuple[float, int, str]] = []
    note_chars = 0
    note_pool: list[str] = []
    total = lost = checked = errors = with_loss = with_quotes = 0
    for codice in chosen:
        try:
            r = coverage_of(read_xml_bytes(corpus / "store" / by_act[codice][-1].storage_path))
        except Exception:  # file illeggibili: gia segnalati dalla pipeline
            errors += 1
            continue
        checked += 1
        total += r["total"]
        lost += r["lost"]
        with_loss += r["lost"] > 0
        with_quotes += r["quoted"] > 0
        if r["lost"]:
            worst.append((round(100 * r["lost"] / r["total"], 2), r["lost"], codice))
        for _, text in r["after_note"]:
            note_chars += len(_canon(text))
            if len(text) > 40 and "AGGIORNAMENTO" not in text:
                note_pool.append(f"{codice}: {text[:250]}")
        for path, text in r["missing"]:
            lost_by_path[path] += len(_canon(text))
            if len(examples[path]) < 5:
                examples[path].append(f"{codice}: {text[:200]}")

    report = {
        "acts_checked": checked,
        "acts_unreadable": errors,
        "chars_total": total,
        "chars_lost": lost,
        "lost_pct": round(100 * lost / total, 4) if total else 0.0,
        "chars_dropped_as_note": note_chars,
        "dropped_as_note_examples": random.Random(args.seed).sample(note_pool, min(40, len(note_pool))),
        "acts_with_loss": with_loss,
        "acts_with_quoted_tags": with_quotes,
        "lost_by_path": [
            {"path": p, "chars": n, "examples": examples[p]} for p, n in lost_by_path.most_common(20)
        ],
        "worst_acts": [
            {"act_codice": c, "lost_pct": pct, "chars_lost": n} for pct, n, c in sorted(worst, reverse=True)[:30]
        ],
        "snapshot_dates_whole_corpus": dict(snapshot_dates.most_common(20)),
    }
    Path(args.out).write_text(json.dumps(report, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(json.dumps({k: v for k, v in report.items() if not isinstance(v, (list, dict))}, indent=2))


if __name__ == "__main__":
    main()
