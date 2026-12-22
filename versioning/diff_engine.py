"""Motore content-addressed di commit, diff parola per parola e indice inverso."""

from __future__ import annotations

import difflib
import hashlib
import re
from dataclasses import dataclass, field
from datetime import date
from typing import Any

from .extract_akn import (
    SNAPSHOT_VERSION_NUM,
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
    # Variazioni di num/rubrica (prima invisibili nel word diff): {"num": [old, new], "heading": [old, new]}
    meta_diff: dict[str, list[str]] | None = None
    old_position: int | None = None
    new_position: int | None = None
    # Chiave del nodo che precede questo nella versione di riferimento
    # (versione precedente per removed, nuova per added/modified): serve a ricostruire l'ordine.
    prev_key: str | None = None


@dataclass(slots=True)
class CommitSourceRecord:
    source_urn: str
    source_codice: str | None
    source_label: str
    event_date: str | None
    match_method: str  # "lifecycle_delta" | "lifecycle_date" | "textual_mod"
    act_key: tuple[str, str, str] | None = None
    confidence: str = "medium"  # "high" | "medium" | "low"


@dataclass(slots=True)
class CommitRecord:
    commit_hash: str
    act_codice: str
    version_tag: str
    version_seq: int
    parent_commit_hash: str | None
    commit_type: str  # "initial" | "modification" | "repeal" | "metadata_only"
    vigenza_date: str | None
    summary: str
    nodes_added: int
    nodes_modified: int
    nodes_removed: int
    diffs: list[NodeDiffRecord] = field(default_factory=list)
    sources: list[CommitSourceRecord] = field(default_factory=list)
    # Data da mostrare in timeline e quanto e affidabile (vedi compute_effective_date)
    effective_date: str | None = None
    date_precision: str = "vigenza"  # "vigenza" | "gazzetta" | "snapshot"


@dataclass(slots=True)
class VersionSnapshot:
    entry: VersionIndexEntry
    version_seq: int
    node_refs: list[tuple[str, str, str, int]]  # (node_key, node_hash, eid, position)
    event_count: int
    tree_digest: str = ""
    recovered: bool = False


@dataclass(slots=True)
class ActBuildResult:
    codice: str
    versions: list[VersionSnapshot]
    commits: list[CommitRecord]
    total_node_instances: int
    unique_node_hashes: set[str]


_WS_RE = re.compile(r"\s+")


def canonical_text(value: str) -> str:
    """Forma di confronto: ignora tutti gli spazi, cosi le differenze di sola spaziatura non creano diff."""
    return _WS_RE.sub("", value or "")


def compute_node_hash(node_type: str, num: str, heading: str, text: str) -> str:
    payload = f"{node_type}|{canonical_text(num)}|{canonical_text(heading)}|{canonical_text(text)}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


def compute_tree_digest(node_refs: list[tuple[str, str, str, int]]) -> str:
    """Impronta dell'albero di una versione: sequenza ordinata di (node_key, node_hash)."""
    ordered = sorted(node_refs, key=lambda r: r[3])
    payload = "\n".join(f"{key}\t{nhash}" for key, nhash, _, _ in ordered)
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


REPEAL_RE = re.compile(r"\b(?:ABROGAT[OAIE]|SOPPRESS[OAIE])\b")
# "PERIODO SOPPRESSO DAL ..." toglie una parte del nodo, non il nodo
_PARTIAL_REPEAL_RE = re.compile(r"\b(?:PERIOD[OI]|PAROL[AE]|INCIS[OI]|CAPOVERS[OI]|ALINEA)\b")


def is_repeal_text(text: str) -> bool:
    """Testo sostitutivo di Normattiva per nodi abrogati ("COMMA ABROGATO DAL ...", "PROVVEDIMENTO ABROGATO ...")."""
    if not text or _count_words(text) > 40:
        return False
    m = REPEAL_RE.search(text)
    if m is None:
        return False
    # La formula deve aprire il nodo (al piu dopo un titolo breve: "Convenzione-art. 1 PROVVEDIMENTO ABROGATO")
    before = text[: m.start()]
    return _count_words(before) <= 12 and not _PARTIAL_REPEAL_RE.search(before)


def compute_commit_hash(act_codice: str, version_tag: str, xml_sha256: str, parent_hash: str | None) -> str:
    payload = f"{act_codice}|{version_tag}|{xml_sha256}|{parent_hash or ''}"
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()[:32]


def _count_words(text: str) -> int:
    return len(re.findall(r"\w+", text, re.UNICODE))


_DIFF_TOKEN_RE = re.compile(r"(?:\w+|[^\w\s])\s*", re.UNICODE)
_PUNCT_ONLY_RE = re.compile(r"^[^\w]*$", re.UNICODE)
SIMILARITY_FLOOR = 0.35
MAX_MID_TOKENS = 12000


def _tokens(text: str) -> tuple[list[str], list[str]]:
    """Token (parola o segno, con lo spazio che segue) e loro chiave di confronto senza spazi."""
    toks = _DIFF_TOKEN_RE.findall(text.strip())
    return toks, [t.strip() for t in toks]


def compute_word_diff(old_text: str, new_text: str) -> tuple[list[list[str]], int, int]:
    """Diff parola per parola in formato compatto [['eq'|'del'|'ins', testo]].

    - Il confronto ignora gli spazi: due testi che differiscono solo per spaziatura non producono del/ins.
    - Pulizia semantica: piccoli tratti uguali (spazi, punteggiatura, 1-2 parole) stretti fra due
      modifiche vengono assorbiti, per evitare diff a pettine ("[-Per-][+PROVVEDIMENTO+] [-le-]...").
    - Se i due testi sono quasi completamente diversi (es. "PROVVEDIMENTO ABROGATO ...") il tratto
      centrale e mostrato come un unico blocco cancellato + un unico blocco inserito.
    """
    old_toks, old_keys = _tokens(old_text)
    new_toks, new_keys = _tokens(new_text)
    n_old, n_new = len(old_toks), len(new_toks)

    prefix = 0
    min_len = min(n_old, n_new)
    while prefix < min_len and old_keys[prefix] == new_keys[prefix]:
        prefix += 1
    suffix = 0
    max_suffix = min_len - prefix
    while suffix < max_suffix and old_keys[n_old - 1 - suffix] == new_keys[n_new - 1 - suffix]:
        suffix += 1

    o_mid = old_keys[prefix : n_old - suffix]
    n_mid = new_keys[prefix : n_new - suffix]

    # Opcode grezzi sul tratto centrale, con indici relativi a o_mid / n_mid
    ops: list[tuple[str, int, int, int, int]] = []
    counted = False
    counted_add = 0
    counted_del = 0
    if o_mid or n_mid:
        if len(o_mid) + len(n_mid) > MAX_MID_TOKENS or not o_mid or not n_mid:
            ops = [("replace", 0, len(o_mid), 0, len(n_mid))]
        else:
            matcher = difflib.SequenceMatcher(None, o_mid, n_mid, autojunk=False)
            matched_words = sum(
                sum(1 for k in o_mid[i1:i2] if not _PUNCT_ONLY_RE.match(k))
                for tag, i1, i2, _, _ in matcher.get_opcodes()
                if tag == "equal"
            )
            longest = max(
                sum(1 for k in o_mid if not _PUNCT_ONLY_RE.match(k)),
                sum(1 for k in n_mid if not _PUNCT_ONLY_RE.match(k)),
                1,
            )
            if longest >= 8 and matched_words / longest < SIMILARITY_FLOOR:
                ops = [("replace", 0, len(o_mid), 0, len(n_mid))]
            else:
                raw_ops = [tuple(op) for op in matcher.get_opcodes()]
                # Conteggio parole sui tratti realmente cambiati (prima della pulizia)
                for tag, i1, i2, j1, j2 in raw_ops:
                    if tag in ("delete", "replace"):
                        counted_del += sum(1 for k in o_mid[i1:i2] if not _PUNCT_ONLY_RE.match(k))
                    if tag in ("insert", "replace"):
                        counted_add += sum(1 for k in n_mid[j1:j2] if not _PUNCT_ONLY_RE.match(k))
                counted = True
                # Pulizia semantica: assorbe gli 'equal' fatti solo di punteggiatura o di una
                # parola vuota (di, e, la, il...) stretti fra due modifiche
                cleaned: list[list[Any]] = []
                for idx, (tag, i1, i2, j1, j2) in enumerate(raw_ops):
                    eq_keys = o_mid[i1:i2]
                    eq_words = [k for k in eq_keys if not _PUNCT_ONLY_RE.match(k)]
                    if (
                        tag == "equal"
                        and 0 < idx < len(raw_ops) - 1
                        and (not eq_words or (len(eq_words) == 1 and len(eq_words[0]) <= 3))
                    ):
                        tag = "replace"
                    if cleaned and tag != "equal" and cleaned[-1][0] != "equal":
                        cleaned[-1][0] = "replace"
                        cleaned[-1][2] = i2
                        cleaned[-1][4] = j2
                    else:
                        cleaned.append([tag, i1, i2, j1, j2])
                ops = [tuple(c) for c in cleaned]  # type: ignore[misc]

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
        append_hunk("eq", "".join(new_toks[:prefix]))
    for tag, i1, i2, j1, j2 in ops:
        old_chunk = "".join(old_toks[prefix + i1 : prefix + i2])
        new_chunk = "".join(new_toks[prefix + j1 : prefix + j2])
        if tag == "equal":
            append_hunk("eq", new_chunk)
            continue
        if old_chunk:
            words_deleted += _count_words(old_chunk)
            append_hunk("del", old_chunk)
        if new_chunk:
            words_added += _count_words(new_chunk)
            append_hunk("ins", new_chunk)
    if suffix:
        append_hunk("eq", "".join(new_toks[n_new - suffix :]))

    if counted:
        words_added, words_deleted = counted_add, counted_del
    return hunks, words_added, words_deleted


def _parse_iso_date(val: str | None) -> date | None:
    if not val:
        return None
    try:
        return date.fromisoformat(val[:10])
    except ValueError:
        return None


def _source_confidence(ev_date: date | None, prev_d: date | None, curr_d: date | None, urn: str) -> str:
    if "/circolare/" in urn:
        return "low"  # una circolare non modifica il testo di un atto normativo
    if ev_d_is_in_window(ev_date, prev_d, curr_d):
        return "high" if prev_d is not None else "medium"
    if ev_date is not None and curr_d is not None and ev_date <= curr_d:
        # Pubblicata prima della vigenza precedente ma comparsa solo ora: modifica con efficacia differita
        return "medium"
    return "low"


def ev_d_is_in_window(ev_d: date | None, prev_d: date | None, curr_d: date | None) -> bool:
    if ev_d is None or curr_d is None:
        return False
    if ev_d > curr_d:
        return False
    return prev_d is None or ev_d > prev_d


def _resolve_commit_sources(
    prev_parsed: ParsedVersion,
    curr_parsed: ParsedVersion,
    prev_vigenza: str | None,
    curr_vigenza: str | None,
    changed_eids: set[str],
) -> list[CommitSourceRecord]:
    """Collega il commit agli atti modificanti incrociando lifecycle, date e textualMod.

    Ogni fonte ha una confidenza:
    - high: textualMod nuova con destinazione fra i nodi cambiati, oppure evento nuovo con data
      nella finestra (vigenza precedente, vigenza corrente];
    - medium: evento nuovo rispetto all'ORIGINALE (finestra senza estremo inferiore) o con efficacia differita;
    - low: evento successivo alla vigenza, fallback per sola data, circolari.
    """
    sources_by_urn: dict[str, CommitSourceRecord] = {}
    curr_d = _parse_iso_date(curr_vigenza)
    prev_d = _parse_iso_date(prev_vigenza)

    def add_source(ev: EventRefMeta, method: str, confidence: str) -> None:
        if not ev.source_urn or ev.source_urn in sources_by_urn:
            return
        sources_by_urn[ev.source_urn] = CommitSourceRecord(
            source_urn=ev.source_urn,
            source_codice=None,
            source_label=ev.source_label or ev.source_urn,
            event_date=ev.date or None,
            match_method=method,
            act_key=ev.act_key,
            confidence=confidence,
        )

    prev_event_keys = {(e.date, e.source_urn) for e in prev_parsed.events if e.source_urn}
    for ev in curr_parsed.events:
        if not ev.source_urn or ev.source_id.startswith("ro"):
            continue
        if (ev.date, ev.source_urn) not in prev_event_keys:
            add_source(ev, "lifecycle_delta", _source_confidence(_parse_iso_date(ev.date), prev_d, curr_d, ev.source_urn))

    # Fallback per sola data: solo eventi nella finestra (prev, curr], sempre a bassa confidenza.
    # (Il vecchio ramo "fino a 30 giorni prima" ripescava eventi gia attribuiti al commit precedente.)
    if not sources_by_urn and curr_d is not None:
        window_matches: list[tuple[int, EventRefMeta]] = []
        for ev in curr_parsed.events:
            if not ev.source_urn or ev.source_id.startswith("ro"):
                continue
            ev_d = _parse_iso_date(ev.date)
            if ev_d is not None and prev_d is not None and prev_d < ev_d <= curr_d:
                window_matches.append(((curr_d - ev_d).days, ev))
        if window_matches:
            min_delta = min(item[0] for item in window_matches)
            for delta_days, ev in window_matches:
                if delta_days <= min_delta + 5:
                    add_source(ev, "lifecycle_date", "low")

    if changed_eids:
        # passiveModifications e cumulativo: si considerano solo le textualMod nuove
        prev_mod_keys = {(m.eid, m.source_href, m.destination_href) for m in prev_parsed.textual_mods}
        for mod in curr_parsed.textual_mods:
            if (mod.eid, mod.source_href, mod.destination_href) in prev_mod_keys:
                continue
            href = mod.source_href
            if not href or href == "#":
                continue
            if href.startswith("#"):
                # Riferimento locale a un passiveRef (es. "#rp3"): si risolve l'URN reale
                href = curr_parsed.passive_refs.get(href.lstrip("#"), "")
                if not href:
                    continue
            dst_eid = mod.destination_href.split("#")[-1] if "#" in mod.destination_href else mod.destination_href
            if not dst_eid or dst_eid not in changed_eids:
                continue
            urn, label, act_key = parse_act_reference(href)
            if not urn or urn.startswith("#"):
                continue
            if urn in sources_by_urn:
                sources_by_urn[urn].confidence = "high"
                continue
            sources_by_urn[urn] = CommitSourceRecord(
                source_urn=urn,
                source_codice=None,
                source_label=label or urn,
                event_date=curr_vigenza,
                match_method="textual_mod",
                act_key=act_key,
                confidence="high",
            )

    return list(sources_by_urn.values())


def _plural_it(count: int, singular: str, plural: str) -> str:
    return f"{count} {singular}" if count == 1 else f"{count} {plural}"


def _join_it(pieces: list[str]) -> str:
    if len(pieces) <= 1:
        return "".join(pieces)
    return ", ".join(pieces[:-1]) + " e " + pieces[-1]


def _format_node_counts(diffs: list[NodeDiffRecord], change_type: str) -> tuple[str, int]:
    filtered = [d for d in diffs if d.change_type == change_type]
    if not filtered:
        return "", 0
    by_type = {
        "article": sum(1 for d in filtered if d.node_type in ("article", "attachment_doc")),
        "paragraph": sum(1 for d in filtered if d.node_type == "paragraph"),
        "point": sum(1 for d in filtered if d.node_type == "point"),
        "division": sum(1 for d in filtered if d.node_type == "division"),
    }
    pieces: list[str] = []
    if by_type["article"]:
        pieces.append(_plural_it(by_type["article"], "articolo", "articoli"))
    if by_type["paragraph"]:
        pieces.append(_plural_it(by_type["paragraph"], "comma", "commi"))
    if by_type["point"]:
        pieces.append(_plural_it(by_type["point"], "lettera", "lettere"))
    if by_type["division"]:
        pieces.append(_plural_it(by_type["division"], "titolo o capo", "titoli o capi"))
    if not pieces:
        pieces.append(_plural_it(len(filtered), "nodo", "nodi"))
    return _join_it(pieces), len(filtered)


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
        # Il verbo concorda con il totale di ciascun gruppo, non solo con il primo elemento
        for change_type, sing, plur in (
            ("repealed", "abrogato", "abrogati"),
            ("modified", "modificato", "modificati"),
            ("added", "aggiunto", "aggiunti"),
            ("removed", "rimosso", "rimossi"),
            ("moved", "spostato", "spostati"),
        ):
            text, total = _format_node_counts(diffs, change_type)
            if text:
                parts.append(f"{sing if total == 1 else plur} {text}")
        base = "; ".join(parts) if parts else "Aggiornamento testo"
        base = base[0].upper() + base[1:]

    if sources:
        ranked = sorted(sources, key=lambda s: {"high": 0, "medium": 1, "low": 2}.get(s.confidence, 3))
        labels = [s.source_label for s in ranked[:2]]
        suffix = ", ".join(labels)
        others = len(sources) - 2
        if others == 1:
            suffix += " e 1 altro"
        elif others > 1:
            suffix += f" e altri {others}"
        return f"{base} ({suffix})"
    return base


def is_act_repealed(nodes: list[StoredNode]) -> bool:
    """True se il testo stesso dice che l'intero atto e abrogato ("PROVVEDIMENTO ABROGATO DAL ...")."""
    texts = [n.text_body for n in nodes if n.node_type != "division" and n.text_body]
    if not any(re.search(r"\bPROVVEDIMENTO (?:ABROGATO|SOPPRESSO)\b", t) for t in texts):
        return False
    # Restano a volte il titolo di un allegato o la formula finale: basta che quasi tutto sia abrogato
    return sum(is_repeal_text(t) for t in texts) >= 0.8 * len(texts)


# Oltre questo scarto fra Gazzetta e vigenza, dopo l'ORIGINALE, la vigenza non e la data della modifica
SNAPSHOT_GAP_DAYS = 365


def compute_effective_date(
    sources: list[CommitSourceRecord],
    vigenza: str | None,
    *,
    is_snapshot: bool,
    after_original: bool,
) -> tuple[str | None, str]:
    """Data da mostrare in timeline e sua precisione.

    - "vigenza": la data della versione Normattiva, cioe l'entrata in vigore. Vale per tutte le versioni
      multivigenti (V1, V2, ...). La data degli eventi NON va usata qui: e la pubblicazione in Gazzetta e
      farebbe risultare in vigore una modifica giorni o mesi prima (L. 25/02/2022 n. 15: GU 28/02, vigenza 01/03).
    - "gazzetta": la versione e una fotografia alla data del download (V0): la modifica e avvenuta prima e
      la data migliore e la Gazzetta della fonte affidabile piu recente. E approssimata per difetto.
    - "snapshot": fotografia senza fonti affidabili: si sa solo "entro questa data".
    """
    vig_d = _parse_iso_date(vigenza)
    best: date | None = None
    for s in sources:
        ev_d = _parse_iso_date(s.event_date)
        if s.confidence == "low" or ev_d is None or (vig_d is not None and ev_d > vig_d):
            continue
        if best is None or ev_d > best:
            best = ev_d
    late = after_original and best is not None and vig_d is not None and (vig_d - best).days > SNAPSHOT_GAP_DAYS
    if not is_snapshot and not late:
        return vigenza, "vigenza"
    if best is not None:
        return best.isoformat(), "gazzetta"
    return vigenza, "snapshot"


def _initial_precision(entry: VersionIndexEntry) -> str:
    if entry.vigenza_date is None:
        return "gazzetta"
    return "snapshot" if entry.version_num == SNAPSHOT_VERSION_NUM else "vigenza"


def _meta_diff(prev_node: ExtractedNode, node: ExtractedNode) -> dict[str, list[str]] | None:
    meta: dict[str, list[str]] = {}
    if canonical_text(prev_node.num) != canonical_text(node.num):
        meta["num"] = [prev_node.num, node.num]
    if canonical_text(prev_node.heading) != canonical_text(node.heading):
        meta["heading"] = [prev_node.heading, node.heading]
    if prev_node.node_type != node.node_type:
        meta["node_type"] = [prev_node.node_type, node.node_type]
    return meta or None


def _stable_keys(prev_order: list[str], curr_order: list[str]) -> set[str]:
    """Nodi comuni alle due versioni che mantengono l'ordine relativo (sottosequenza crescente piu lunga)."""
    prev_pos = {k: i for i, k in enumerate(prev_order)}
    common = [k for k in curr_order if k in prev_pos]
    tails: list[int] = []  # indice in common dell'ultimo elemento di ogni lunghezza
    parent: list[int] = [-1] * len(common)
    for i, k in enumerate(common):
        p = prev_pos[k]
        lo, hi = 0, len(tails)
        while lo < hi:
            mid = (lo + hi) // 2
            if prev_pos[common[tails[mid]]] < p:
                lo = mid + 1
            else:
                hi = mid
        parent[i] = tails[lo - 1] if lo > 0 else -1
        if lo == len(tails):
            tails.append(i)
        else:
            tails[lo] = i
    stable: set[str] = set()
    i = tails[-1] if tails else -1
    while i != -1:
        stable.add(common[i])
        i = parent[i]
    return stable


def _diff_dicts(diffs: list[NodeDiffRecord]) -> list[dict[str, Any]]:
    return [
        {
            "node_key": d.node_key,
            "change_type": d.change_type,
            "old_node_hash": d.old_node_hash,
            "old_position": d.old_position,
            "prev_key": d.prev_key,
        }
        for d in diffs
    ]


def _moved_diffs(
    prev_order: list[str],
    prev_map: dict[str, tuple[ExtractedNode, str]],
    curr_order: list[str],
    curr_map: dict[str, tuple[ExtractedNode, str]],
    diffs: list[NodeDiffRecord],
) -> list[NodeDiffRecord]:
    """Righe 'moved' per i nodi presenti in entrambe le versioni che cambiano posizione relativa.

    Senza queste righe un riordino di nodi invariati non lascia traccia e la versione precedente non si
    ricostruisce. Il risultato e verificato: se la ricostruzione non torna, tutti i nodi comuni sono marcati.
    """
    prev_pos = {k: i for i, k in enumerate(prev_order)}
    curr_pos = {k: i for i, k in enumerate(curr_order)}
    prev_seq = [(k, prev_map[k][1]) for k in prev_order]
    curr_seq = [(k, curr_map[k][1]) for k in curr_order]

    def build(keys: list[str]) -> list[NodeDiffRecord]:
        out = []
        for k in keys:
            node, curr_hash = curr_map[k]
            old_idx = prev_pos[k]
            out.append(
                NodeDiffRecord(
                    node_key=k,
                    eid=node.eid,
                    node_type=node.node_type,
                    change_type="moved",
                    old_node_hash=prev_map[k][1],
                    new_node_hash=curr_hash,
                    word_diff=None,
                    words_added=0,
                    words_deleted=0,
                    old_position=old_idx,
                    new_position=curr_pos[k],
                    prev_key=prev_order[old_idx - 1] if old_idx > 0 else None,
                )
            )
        return out

    common = [k for k in curr_order if k in prev_pos]
    stable = _stable_keys(prev_order, curr_order)
    moved = build([k for k in common if k not in stable])
    if reconstruct_previous_order(curr_seq, _diff_dicts(diffs + moved)) == prev_seq:
        return moved
    fallback = build(common)
    if reconstruct_previous_order(curr_seq, _diff_dicts(diffs + fallback)) != prev_seq:
        raise RuntimeError("ricostruzione dell'ordine dei nodi impossibile")
    return fallback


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
    prev_order: list[str] = []
    prev_commit_hash: str | None = None

    for seq, (entry, parsed) in enumerate(version_pairs):
        curr_map: dict[str, tuple[ExtractedNode, str]] = {}
        node_refs: list[tuple[str, str, str, int]] = []
        curr_order: list[str] = []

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
            curr_order.append(node.node_key)
            act_unique_hashes.add(nhash)
            total_node_instances += 1

        snapshots.append(
            VersionSnapshot(
                entry=entry,
                version_seq=seq,
                node_refs=node_refs,
                event_count=len(parsed.events),
                tree_digest=compute_tree_digest(node_refs),
                recovered=parsed.recovered,
            )
        )

        commit_hash = compute_commit_hash(codice, entry.tag, entry.sha256, prev_commit_hash)

        if prev_parsed is None or prev_entry is None:
            summary = build_commit_summary("initial", len(parsed.nodes), [], [])
            initial_date = entry.vigenza_date or entry.gu_date or None
            commits.append(
                CommitRecord(
                    commit_hash=commit_hash,
                    act_codice=codice,
                    version_tag=entry.tag,
                    version_seq=seq,
                    parent_commit_hash=None,
                    commit_type="initial",
                    vigenza_date=initial_date,
                    summary=summary,
                    nodes_added=len(parsed.nodes),
                    nodes_modified=0,
                    nodes_removed=0,
                    diffs=[],
                    sources=[],
                    effective_date=initial_date,
                    date_precision=_initial_precision(entry),
                )
            )
        else:
            diffs: list[NodeDiffRecord] = []
            changed_eids: set[str] = set()
            prev_pos = {k: i for i, k in enumerate(prev_order)}

            for idx, node in enumerate(parsed.nodes):
                key = node.node_key
                _, curr_hash = curr_map[key]
                prev_key_new = curr_order[idx - 1] if idx > 0 else None
                if key not in prev_map:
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
                            new_position=idx,
                            prev_key=prev_key_new,
                        )
                    )
                    continue
                prev_node, prev_hash = prev_map[key]
                if prev_hash == curr_hash:
                    continue
                if node.eid:
                    changed_eids.add(node.eid)
                meta = _meta_diff(prev_node, node)
                if canonical_text(prev_node.text) != canonical_text(node.text):
                    hunks, w_add, w_del = compute_word_diff(prev_node.text, node.text)
                    word_diff: list[list[str]] | None = hunks
                else:
                    word_diff, w_add, w_del = None, 0, 0
                repealed = is_repeal_text(node.text) and not is_repeal_text(prev_node.text)
                diffs.append(
                    NodeDiffRecord(
                        node_key=key,
                        eid=node.eid,
                        node_type=node.node_type,
                        change_type="repealed" if repealed else "modified",
                        old_node_hash=prev_hash,
                        new_node_hash=curr_hash,
                        word_diff=word_diff,
                        words_added=w_add,
                        words_deleted=w_del,
                        meta_diff=meta,
                        old_position=prev_pos.get(key),
                        new_position=idx,
                        prev_key=prev_key_new,
                    )
                )

            for old_idx, prev_node in enumerate(prev_parsed.nodes):
                key = prev_node.node_key
                if key in curr_map:
                    continue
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
                        old_position=old_idx,
                        prev_key=prev_order[old_idx - 1] if old_idx > 0 else None,
                    )
                )

            diffs.extend(_moved_diffs(prev_order, prev_map, curr_order, curr_map, diffs))
            content_diffs = [d for d in diffs if d.change_type != "moved"]

            added_count = sum(1 for d in diffs if d.change_type == "added")
            modified_count = sum(1 for d in diffs if d.change_type in ("modified", "repealed"))
            removed_count = sum(1 for d in diffs if d.change_type == "removed")
            repealed_count = sum(1 for d in diffs if d.change_type == "repealed")

            if not diffs:
                commit_type = "metadata_only"
            elif repealed_count and all(d.change_type in ("repealed", "removed") for d in content_diffs):
                commit_type = "repeal"
            else:
                commit_type = "modification"
            sources = _resolve_commit_sources(
                prev_parsed=prev_parsed,
                curr_parsed=parsed,
                prev_vigenza=prev_entry.vigenza_date,
                curr_vigenza=entry.vigenza_date,
                changed_eids=changed_eids,
            )
            summary = build_commit_summary(commit_type, len(parsed.nodes), diffs, sources)
            effective_date, date_precision = compute_effective_date(
                sources,
                entry.vigenza_date,
                is_snapshot=entry.version_num == SNAPSHOT_VERSION_NUM,
                after_original=prev_entry.vigenza_date is None,
            )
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
                    effective_date=effective_date,
                    date_precision=date_precision,
                )
            )

        prev_parsed = parsed
        prev_entry = entry
        prev_map = curr_map
        prev_order = curr_order
        prev_commit_hash = commit_hash

    return ActBuildResult(
        codice=codice,
        versions=snapshots,
        commits=commits,
        total_node_instances=total_node_instances,
        unique_node_hashes=act_unique_hashes,
    )


def reconstruct_previous_order(
    current: list[tuple[str, str]],
    diffs: list[dict[str, Any]],
) -> list[tuple[str, str]] | None:
    """Annulla un commit: dalla sequenza (node_key, node_hash) della versione nuova ricava la precedente.

    Restituisce None se l'ordine non e ricostruibile (prev_key mancante).
    """
    added = {d["node_key"] for d in diffs if d["change_type"] in ("added", "moved")}
    old_hash = {
        d["node_key"]: d["old_node_hash"] for d in diffs if d["change_type"] in ("modified", "repealed")
    }
    seq = [(k, old_hash.get(k, h)) for k, h in current if k not in added]
    reinsert = sorted(
        (d for d in diffs if d["change_type"] in ("removed", "moved")),
        key=lambda d: d["old_position"] if d["old_position"] is not None else -1,
    )
    if not reinsert:
        return seq
    # Lista collegata: ogni inserimento "dopo prev_key" costa O(1) anche sugli atti con decine di migliaia di nodi
    hashes = dict(seq)
    if len(hashes) != len(seq):
        return None  # chiavi duplicate: ordine non ricostruibile in modo univoco
    nxt: dict[str | None, str | None] = {}
    prev: str | None = None
    for k, _ in seq:
        nxt[prev] = k
        prev = k
    nxt[prev] = None
    nxt.setdefault(None, None)
    for d in reinsert:
        k, after = d["node_key"], d["prev_key"]
        if k in hashes or (after is not None and after not in hashes):
            return None
        nxt[k] = nxt[after]
        nxt[after] = k
        hashes[k] = d["old_node_hash"]
    out: list[tuple[str, str]] = []
    k = nxt[None]
    while k is not None:
        out.append((k, hashes[k]))
        k = nxt[k]
    return out


def digest_sequence(seq: list[tuple[str, str]]) -> str:
    payload = "\n".join(f"{k}\t{h}" for k, h in seq)
    return hashlib.sha256(payload.encode("utf-8")).hexdigest()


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
                        "confidence": src.confidence,
                        "nodes_added": commit.nodes_added,
                        "nodes_modified": commit.nodes_modified,
                        "nodes_removed": commit.nodes_removed,
                        "summary": commit.summary,
                    }
                )
    for bucket in inverse.values():
        bucket["target_acts"] = sorted(bucket["target_acts"])
    return inverse
