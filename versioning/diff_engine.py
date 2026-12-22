"""Motore content-addressed di commit, diff parola per parola e indice inverso."""

from __future__ import annotations

import difflib
import hashlib
import re
from dataclasses import dataclass, field
from datetime import date
from typing import Any

from .extract_akn import (
    EventRefMeta,
    ExtractedNode,
    ParsedVersion,
    VersionIndexEntry,
    parse_act_reference,
)

TOKEN_RE = re.compile(r"\w+|[^\w\s]+|\s+", re.UNICODE)


@dataclass(slots=True)
class StoredNode:
    node_hash: str
    node_type: str
    num: str
    heading: str
    text_body: str
    char_len: int


@dataclass(slots=True)
class NodeDiffRecord:
    node_key: str
    eid: str
    node_type: str
    change_type: str  # "added" | "modified" | "removed"
    old_node_hash: str | None
    new_node_hash: str | None
    word_diff: list[list[str]] | None
    words_added: int
    words_deleted: int


@dataclass(slots=True)
class CommitSourceRecord:
    source_urn: str
    source_codice: str | None
    source_label: str
    event_date: str | None
    match_method: str  # "lifecycle_delta" | "lifecycle_date" | "textual_mod"
    act_key: tuple[str, str, str] | None = None


@dataclass(slots=True)
class CommitRecord:
    commit_hash: str
    act_codice: str
    version_tag: str
    version_seq: int
    parent_commit_hash: str | None
    commit_type: str  # "initial" | "modification" | "metadata_only"
    vigenza_date: str | None
    summary: str
    nodes_added: int
    nodes_modified: int
    nodes_removed: int
    diffs: list[NodeDiffRecord] = field(default_factory=list)
    sources: list[CommitSourceRecord] = field(default_factory=list)


@dataclass(slots=True)
class VersionSnapshot:
    entry: VersionIndexEntry
    version_seq: int
    node_refs: list[tuple[str, str, str, int]]  # (node_key, node_hash, eid, position)
    event_count: int


@dataclass(slots=True)
class ActBuildResult:
    codice: str
    versions: list[VersionSnapshot]
    commits: list[CommitRecord]
    total_node_instances: int
    unique_node_hashes: set[str]


def compute_node_hash(node_type: str, num: str, heading: str, text: str) -> str:
    payload = f"{node_type}|{num}|{heading}|{text}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def compute_commit_hash(act_codice: str, version_tag: str, xml_sha256: str, parent_hash: str | None) -> str:
    payload = f"{act_codice}|{version_tag}|{xml_sha256}|{parent_hash or ''}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()[:32]


def _count_words(text: str) -> int:
    return len(re.findall(r"\w+", text, re.UNICODE))


def compute_word_diff(old_text: str, new_text: str) -> tuple[list[list[str]], int, int]:
    """Calcola il diff parola per parola in formato compatto [['eq'|'del'|'ins', testo]].

    Riduce la complessita sui testi molto lunghi (es. tabelle allegate) eliminando
    prefisso e suffisso identici prima di eseguire SequenceMatcher.
    """
    old_tokens = TOKEN_RE.findall(old_text)
    new_tokens = TOKEN_RE.findall(new_text)

    n_old = len(old_tokens)
    n_new = len(new_tokens)

    prefix = 0
    min_len = min(n_old, n_new)
    while prefix < min_len and old_tokens[prefix] == new_tokens[prefix]:
        prefix += 1

    suffix = 0
    max_suffix = min_len - prefix
    while suffix < max_suffix and old_tokens[n_old - 1 - suffix] == new_tokens[n_new - 1 - suffix]:
        suffix += 1

    old_mid = old_tokens[prefix : n_old - suffix]
    new_mid = new_tokens[prefix : n_new - suffix]

    hunks: list[list[str]] = []
    words_added = 0
    words_deleted = 0

    def append_hunk(op: str, chunk: str) -> None:
        if not chunk:
            return
        if hunks and hunks[-1][0] == op:
            hunks[-1][1] += chunk
        else:
            hunks.append([op, chunk])

    if prefix:
        append_hunk("eq", "".join(old_tokens[:prefix]))

    mid_total = len(old_mid) + len(new_mid)
    if mid_total > 12000:
        # Blocco centrale enorme (es. tabella allegata riscritta): evita O(N^2)
        deleted = "".join(old_mid)
        inserted = "".join(new_mid)
        words_deleted += _count_words(deleted)
        words_added += _count_words(inserted)
        append_hunk("del", deleted)
        append_hunk("ins", inserted)
    elif old_mid or new_mid:
        use_autojunk = mid_total > 3000
        matcher = difflib.SequenceMatcher(None, old_mid, new_mid, autojunk=use_autojunk)
        for tag, i1, i2, j1, j2 in matcher.get_opcodes():
            if tag == "equal":
                append_hunk("eq", "".join(old_mid[i1:i2]))
            elif tag == "delete":
                deleted = "".join(old_mid[i1:i2])
                words_deleted += _count_words(deleted)
                append_hunk("del", deleted)
            elif tag == "insert":
                inserted = "".join(new_mid[j1:j2])
                words_added += _count_words(inserted)
                append_hunk("ins", inserted)
            elif tag == "replace":
                deleted = "".join(old_mid[i1:i2])
                inserted = "".join(new_mid[j1:j2])
                words_deleted += _count_words(deleted)
                words_added += _count_words(inserted)
                append_hunk("del", deleted)
                append_hunk("ins", inserted)

    if suffix:
        append_hunk("eq", "".join(old_tokens[n_old - suffix :]))

    return hunks, words_added, words_deleted


def _parse_iso_date(val: str | None) -> date | None:
    if not val:
        return None
    try:
        return date.fromisoformat(val[:10])
    except ValueError:
        return None


def _resolve_commit_sources(
    prev_parsed: ParsedVersion,
    curr_parsed: ParsedVersion,
    prev_vigenza: str | None,
    curr_vigenza: str | None,
    changed_eids: set[str],
) -> list[CommitSourceRecord]:
    """Collega il commit agli atti modificanti incrociando lifecycle, date e textualMod."""
    sources_by_urn: dict[str, CommitSourceRecord] = {}

    def add_source(ev: EventRefMeta, method: str) -> None:
        if not ev.source_urn:
            return
        if ev.source_urn in sources_by_urn:
            return
        sources_by_urn[ev.source_urn] = CommitSourceRecord(
            source_urn=ev.source_urn,
            source_codice=None,
            source_label=ev.source_label or ev.source_urn,
            event_date=ev.date or None,
            match_method=method,
            act_key=ev.act_key,
        )

    prev_event_keys = {(e.date, e.source_urn) for e in prev_parsed.events if e.source_urn}
    for ev in curr_parsed.events:
        if not ev.source_urn or ev.source_id.startswith("ro"):
            continue
        if (ev.date, ev.source_urn) not in prev_event_keys:
            add_source(ev, "lifecycle_delta")

    if not sources_by_urn and curr_vigenza:
        curr_d = _parse_iso_date(curr_vigenza)
        prev_d = _parse_iso_date(prev_vigenza)
        if curr_d is not None:
            window_matches: list[tuple[int, EventRefMeta]] = []
            for ev in curr_parsed.events:
                if not ev.source_urn or ev.source_id.startswith("ro"):
                    continue
                ev_d = _parse_iso_date(ev.date)
                if ev_d is None:
                    continue
                delta_days = (curr_d - ev_d).days
                if prev_d is not None and prev_d < ev_d <= curr_d:
                    window_matches.append((delta_days, ev))
                elif 0 <= delta_days <= 30:
                    window_matches.append((delta_days, ev))
            if window_matches:
                min_delta = min(item[0] for item in window_matches)
                for delta_days, ev in window_matches:
                    if delta_days <= min_delta + 5:
                        add_source(ev, "lifecycle_date")

    if changed_eids:
        for mod in curr_parsed.textual_mods:
            if not mod.source_href or mod.source_href == "#":
                continue
            dst_eid = mod.destination_href.lstrip("#")
            if dst_eid and dst_eid not in changed_eids:
                continue
            urn, label, act_key = parse_act_reference(mod.source_href)
            if urn and urn not in sources_by_urn:
                sources_by_urn[urn] = CommitSourceRecord(
                    source_urn=urn,
                    source_codice=None,
                    source_label=label or urn,
                    event_date=curr_vigenza,
                    match_method="textual_mod",
                    act_key=act_key,
                )

    return list(sources_by_urn.values())


def _plural_it(count: int, singular: str, plural: str) -> str:
    return f"{count} {singular}" if count == 1 else f"{count} {plural}"


def _format_node_counts(diffs: list[NodeDiffRecord], change_type: str) -> str:
    filtered = [d for d in diffs if d.change_type == change_type]
    if not filtered:
        return ""
    by_type = {
        "article": sum(1 for d in filtered if d.node_type in ("article", "attachment_doc")),
        "paragraph": sum(1 for d in filtered if d.node_type == "paragraph"),
        "point": sum(1 for d in filtered if d.node_type == "point"),
    }
    pieces: list[str] = []
    if by_type["article"]:
        pieces.append(_plural_it(by_type["article"], "articolo", "articoli"))
    if by_type["paragraph"]:
        pieces.append(_plural_it(by_type["paragraph"], "comma", "commi"))
    if by_type["point"]:
        pieces.append(_plural_it(by_type["point"], "lettera", "lettere"))
    if not pieces:
        pieces.append(_plural_it(len(filtered), "nodo", "nodi"))
    return " e ".join(pieces) if len(pieces) == 2 else ", ".join(pieces)


def build_commit_summary(
    commit_type: str,
    total_nodes: int,
    diffs: list[NodeDiffRecord],
    sources: list[CommitSourceRecord],
) -> str:
    if commit_type == "initial":
        return f"Testo iniziale ({_plural_it(total_nodes, 'nodo', 'nodi')})"
    if commit_type == "metadata_only":
        base = "Aggiornamento metadati senza variazioni al testo"
    else:
        parts: list[str] = []
        mod_str = _format_node_counts(diffs, "modified")
        add_str = _format_node_counts(diffs, "added")
        rem_str = _format_node_counts(diffs, "removed")
        if mod_str:
            parts.append(f"Modificati {mod_str}" if not mod_str.startswith("1 ") else f"Modificato {mod_str}")
        if add_str:
            parts.append(f"aggiunti {add_str}" if not add_str.startswith("1 ") else f"aggiunto {add_str}")
        if rem_str:
            parts.append(f"abrogati {rem_str}" if not rem_str.startswith("1 ") else f"abrogato {rem_str}")
        base = ", ".join(parts) if parts else "Aggiornamento testo"
        if base:
            base = base[0].upper() + base[1:]

    if sources:
        labels = [s.source_label for s in sources[:2]]
        suffix = ", ".join(labels)
        if len(sources) > 2:
            suffix += f" e altri {len(sources) - 2}"
        return f"{base} ({suffix})"
    return base


def build_act_history(
    codice: str,
    version_pairs: list[tuple[VersionIndexEntry, ParsedVersion]],
    node_store: dict[str, StoredNode],
) -> ActBuildResult:
    """Costruisce versioni, nodi content-addressed, commit e diff per un atto."""
    snapshots: list[VersionSnapshot] = []
    commits: list[CommitRecord] = []
    total_node_instances = 0
    act_unique_hashes: set[str] = set()

    prev_parsed: ParsedVersion | None = None
    prev_entry: VersionIndexEntry | None = None
    prev_map: dict[str, tuple[ExtractedNode, str]] = {}
    prev_commit_hash: str | None = None

    for seq, (entry, parsed) in enumerate(version_pairs):
        curr_map: dict[str, tuple[ExtractedNode, str]] = {}
        node_refs: list[tuple[str, str, str, int]] = []

        for node in parsed.nodes:
            nhash = compute_node_hash(node.node_type, node.num, node.heading, node.text)
            if nhash not in node_store:
                node_store[nhash] = StoredNode(
                    node_hash=nhash,
                    node_type=node.node_type,
                    num=node.num,
                    heading=node.heading,
                    text_body=node.text,
                    char_len=len(node.text),
                )
            curr_map[node.node_key] = (node, nhash)
            node_refs.append((node.node_key, nhash, node.eid, node.position))
            act_unique_hashes.add(nhash)
            total_node_instances += 1

        snapshots.append(
            VersionSnapshot(
                entry=entry,
                version_seq=seq,
                node_refs=node_refs,
                event_count=len(parsed.events),
            )
        )

        commit_hash = compute_commit_hash(codice, entry.tag, entry.sha256, prev_commit_hash)

        if prev_parsed is None or prev_entry is None:
            summary = build_commit_summary("initial", len(parsed.nodes), [], [])
            commits.append(
                CommitRecord(
                    commit_hash=commit_hash,
                    act_codice=codice,
                    version_tag=entry.tag,
                    version_seq=seq,
                    parent_commit_hash=None,
                    commit_type="initial",
                    vigenza_date=entry.vigenza_date or entry.gu_date or None,
                    summary=summary,
                    nodes_added=len(parsed.nodes),
                    nodes_modified=0,
                    nodes_removed=0,
                    diffs=[],
                    sources=[],
                )
            )
        else:
            diffs: list[NodeDiffRecord] = []
            changed_eids: set[str] = set()
            added_count = 0
            modified_count = 0
            removed_count = 0

            for node in parsed.nodes:
                key = node.node_key
                _, curr_hash = curr_map[key]
                if key not in prev_map:
                    added_count += 1
                    if node.eid:
                        changed_eids.add(node.eid)
                    diffs.append(
                        NodeDiffRecord(
                            node_key=key,
                            eid=node.eid,
                            node_type=node.node_type,
                            change_type="added",
                            old_node_hash=None,
                            new_node_hash=curr_hash,
                            word_diff=None,
                            words_added=_count_words(node.text),
                            words_deleted=0,
                        )
                    )
                else:
                    prev_node, prev_hash = prev_map[key]
                    if prev_hash != curr_hash:
                        modified_count += 1
                        if node.eid:
                            changed_eids.add(node.eid)
                        hunks, w_add, w_del = compute_word_diff(prev_node.text, node.text)
                        diffs.append(
                            NodeDiffRecord(
                                node_key=key,
                                eid=node.eid,
                                node_type=node.node_type,
                                change_type="modified",
                                old_node_hash=prev_hash,
                                new_node_hash=curr_hash,
                                word_diff=hunks,
                                words_added=w_add,
                                words_deleted=w_del,
                            )
                        )

            for prev_node in prev_parsed.nodes:
                key = prev_node.node_key
                if key not in curr_map:
                    removed_count += 1
                    if prev_node.eid:
                        changed_eids.add(prev_node.eid)
                    _, prev_hash = prev_map[key]
                    diffs.append(
                        NodeDiffRecord(
                            node_key=key,
                            eid=prev_node.eid,
                            node_type=prev_node.node_type,
                            change_type="removed",
                            old_node_hash=prev_hash,
                            new_node_hash=None,
                            word_diff=None,
                            words_added=0,
                            words_deleted=_count_words(prev_node.text),
                        )
                    )

            commit_type = "modification" if diffs else "metadata_only"
            sources = _resolve_commit_sources(
                prev_parsed=prev_parsed,
                curr_parsed=parsed,
                prev_vigenza=prev_entry.vigenza_date,
                curr_vigenza=entry.vigenza_date,
                changed_eids=changed_eids,
            )
            summary = build_commit_summary(commit_type, len(parsed.nodes), diffs, sources)
            commits.append(
                CommitRecord(
                    commit_hash=commit_hash,
                    act_codice=codice,
                    version_tag=entry.tag,
                    version_seq=seq,
                    parent_commit_hash=prev_commit_hash,
                    commit_type=commit_type,
                    vigenza_date=entry.vigenza_date,
                    summary=summary,
                    nodes_added=added_count,
                    nodes_modified=modified_count,
                    nodes_removed=removed_count,
                    diffs=diffs,
                    sources=sources,
                )
            )

        prev_parsed = parsed
        prev_entry = entry
        prev_map = curr_map
        prev_commit_hash = commit_hash

    return ActBuildResult(
        codice=codice,
        versions=snapshots,
        commits=commits,
        total_node_instances=total_node_instances,
        unique_node_hashes=act_unique_hashes,
    )


def build_inverse_index(results: list[ActBuildResult]) -> dict[str, dict[str, Any]]:
    """Costruisce l'indice inverso: atto modificante -> atti e commit modificati."""
    inverse: dict[str, dict[str, Any]] = {}
    for res in results:
        for commit in res.commits:
            if commit.commit_type == "initial":
                continue
            for src in commit.sources:
                bucket = inverse.setdefault(
                    src.source_urn,
                    {
                        "source_urn": src.source_urn,
                        "source_codice": src.source_codice,
                        "source_label": src.source_label,
                        "target_acts": set(),
                        "commits": [],
                    },
                )
                if src.source_codice and not bucket["source_codice"]:
                    bucket["source_codice"] = src.source_codice
                bucket["target_acts"].add(commit.act_codice)
                bucket["commits"].append(
                    {
                        "act_codice": commit.act_codice,
                        "commit_hash": commit.commit_hash,
                        "vigenza_date": commit.vigenza_date,
                        "event_date": src.event_date,
                        "match_method": src.match_method,
                        "nodes_added": commit.nodes_added,
                        "nodes_modified": commit.nodes_modified,
                        "nodes_removed": commit.nodes_removed,
                        "summary": commit.summary,
                    }
                )
    for bucket in inverse.values():
        bucket["target_acts"] = sorted(bucket["target_acts"])
    return inverse
