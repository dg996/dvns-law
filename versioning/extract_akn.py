"""Estrazione strutturale e metadati di modifica da atti Akoma Ntoso 3.0.

Riusa la logica di estrazione di articoli, commi e lettere: le strutture citate
(quotedStructure, mod, quotedText, embeddedStructure) restano nel testo del nodo
che le contiene ma non diventano nodi. Aggiunge il supporto per gli allegati codicistici (<attachment><doc>) e
estrae i metadati di ciclo di vita e modifiche passive (<lifecycle>,
<passiveRef>, <passiveModifications>/<textualMod>).
"""

from __future__ import annotations

import base64
import gzip
import json
import re
from dataclasses import dataclass, field
from datetime import date
from pathlib import Path
from typing import Any

from lxml import etree

AKN_NS_URI = "http://docs.oasis-open.org/legaldocml/ns/akn/3.0"
NS = "{" + AKN_NS_URI + "}"
NS_MAP = {"akn": AKN_NS_URI}

QUOTED_TAGS = frozenset({"quotedStructure", "mod", "quotedText", "embeddedStructure"})
# Note editoriali e rimandi a nota: non fanno parte del testo di legge
EDITORIAL_TAGS = frozenset({"authorialNote", "noteRef"})
# Elementi che vanno a capo: senza uno spazio le parole ai due lati si incollano ("riga<br/>nuova")
BLOCK_TAGS = frozenset(
    {"p", "br", "eol", "li", "ul", "ol", "table", "tr", "td", "th", "block", "tblock", "content", "intro",
     "wrapUp", "list", "paragraph", "point", "article", "num", "heading", "div", "blockList", "item"}
)
# Partizioni sopra l'articolo (Parte, Titolo, Capo, Sezione): num e rubrica sono testo di legge
DIVISION_TAGS = frozenset(
    {"book", "tome", "part", "subpart", "title", "subtitle", "chapter", "subchapter", "section", "subsection",
     "division", "subdivision"}
)
SKIP_OWN_TEXT = frozenset({"num", "heading"})
STRUCTURAL_CHILDREN = frozenset({"paragraph", "point", "article"})

TAG_VIGENZA_RE = re.compile(r"^VIGENZA_(\d{4}-\d{2}-\d{2})(?:_V(\d+))?$")
# VIGENZA_<data>_V0: fotografia del testo vigente alla data del download, non una modifica con quella data
SNAPSHOT_VERSION_NUM = 999999
TAG_ORIG_RE = re.compile(r"^ORIGINALE(?:_V(\d+))?$")
AKN_HREF_RE = re.compile(
    r"/akn/it/act/([^/]+)/[^/]+/(\d{4}-\d{2}-\d{2})/([^/!#]+)",
    re.IGNORECASE,
)
NIR_URN_RE = re.compile(
    r"urn:nir:[^:]+:([^:]+):(\d{4}-\d{2}-\d{2});([^#;]+)",
    re.IGNORECASE,
)
AGGIORNAMENTO_RE = re.compile(r"^-*\s*AGGIORNAMENTO\s*\(\d+[a-zA-Z]?\)", re.IGNORECASE)
# Nota AGGIORNAMENTO dentro un nodo (a inizio testo o dopo una riga di trattini): da li in poi e redazionale
_AGGIORNAMENTO_TAIL_RE = re.compile(
    # maiuscolo da solo, o in qualsiasi forma dopo la riga di trattini ("--- Aggiornamento (89)"); numero
    # con lettera minuscola o maiuscola ("(113a)", "(15A)"). "aggiornamento (di seguito ...)" resta testo.
    # In coda anche l'avvertenza redazionale standard sulle note.
    r"(?:^|\s)(?:(?:-{3,}\s*)?AGGIORNAMENTO|-{3,}\s*[Aa]ggiornamento)\s*\(\d+[a-zA-Z]?\).*$"
    r"|(?:^|\s)Avvertenza:\s*Il testo delle note qui pubblicato.*$",
    re.DOTALL,
)
HEADING_PAREN_RE = re.compile(r"^\s*(?:Art\.\s*[\w\-]+\.?\s*)?(\([^)]{2,180}\))", re.IGNORECASE)
ART_NUM_PREFIX_RE = re.compile(r"^\s*(Art(?:icolo)?\.?\s*[\d]+(?:-[a-z]+)?\.?)", re.IGNORECASE)

ACT_TYPE_ABBR = {
    "DECRETO-LEGGE": "D.L.",
    "DECRETO_LEGGE": "D.L.",
    "DECRETO.LEGGE": "D.L.",
    "DECRETO_LEGISLATIVO": "D.Lgs.",
    "DECRETO.LEGISLATIVO": "D.Lgs.",
    "DECRETO-LEGISLATIVO": "D.Lgs.",
    "LEGGE": "L.",
    "LEGGE_COSTITUZIONALE": "L. cost.",
    "LEGGE.COSTITUZIONALE": "L. cost.",
    "DECRETO_DEL_PRESIDENTE_DELLA_REPUBLICA": "D.P.R.",
    "DECRETO_DEL_PRESIDENTE_DELLA_REPUBBLICA": "D.P.R.",
    "DECRETO.DEL.PRESIDENTE.DELLA.REPUBBLICA": "D.P.R.",
    "REGIO_DECRETO": "R.D.",
    "REGIO.DECRETO": "R.D.",
    "REGIO_DECRETO-LEGGE": "R.D.L.",
    "REGIO_DECRETO_LEGGE": "R.D.L.",
    "DECRETO_LEGISLATIVO_LUOGOTENENZIALE": "D.Lgs.Lgt.",
    "DECRETO_LEGISLATIVO_DEL_CAPO_PROVVISORIO_DELLO_STATO": "D.Lgs.C.P.S.",
    "DECRETO_MINISTERIALE": "D.M.",
    "DECRETO": "D.",
    "SENTENZA": "Sent.",
}


@dataclass(slots=True)
class ExtractedNode:
    node_key: str
    eid: str
    node_type: str
    num: str
    heading: str
    text: str
    position: int


@dataclass(slots=True)
class EventRefMeta:
    eid: str
    date: str
    event_type: str
    source_id: str
    refers_to: str
    source_urn: str
    source_label: str
    act_key: tuple[str, str, str] | None = None


@dataclass(slots=True)
class TextualModMeta:
    eid: str
    mod_type: str
    source_href: str
    destination_href: str
    new_preview: str = ""


@dataclass(slots=True)
class ParsedVersion:
    frbr_work_uri: str
    frbr_expr_date: str
    nodes: list[ExtractedNode] = field(default_factory=list)
    events: list[EventRefMeta] = field(default_factory=list)
    passive_refs: dict[str, str] = field(default_factory=dict)
    textual_mods: list[TextualModMeta] = field(default_factory=list)
    editorial_notes_count: int = 0
    recovered: bool = False
    recover_error: str = ""


@dataclass(slots=True)
class VersionIndexEntry:
    codice: str
    tag: str
    storage_path: str
    sha256: str
    is_original: bool
    vigenza_date: str | None
    version_num: int
    urn: str
    eli: str
    frbr: str
    titolo: str
    tipo: str
    data_atto: str
    gu_date: str


def _local_name(tag: Any) -> str:
    if not isinstance(tag, str):
        return ""
    return tag.rsplit("}", 1)[-1]


def _clean_ws(value: str) -> str:
    return re.sub(r"\s+", " ", value).strip()


_SPACE_BEFORE_PUNCT_RE = re.compile(r"(?<!\s)\s+([,.;:!?)\]])")
_SPACE_AFTER_OPEN_RE = re.compile(r"([(\[])\s+")
# Rimando a nota in coda al nodo dopo la fine di un periodo: "civico. ((24))", "moglie. 355", "2026. (22)"
# Ogni rimando ha una sola lettura possibile: il numero non puo essere spezzato ((?!\d)), le parentesi sono
# al massimo una per lato e i rimandi sono al massimo 4. Cosi il tempo resta lineare anche su testi tabellari
# Una cifra attaccata a "cifra + punto" e un importo o un'ora ("20.495.000 (2)", "10:30 (2)"), non un rimando.
# pieni di numeri (con la versione precedente un allegato con "51129 51129 51646" bloccava il worker).
_TRAILING_NOTE_ANCHOR_RE = re.compile(
    r"(?<![\w')\]»])(?P<word>[\w')\]»]{1,60})(?P<punct>[.;:])(?!(?<=\d[.;:])\d)(?P<anchors>(?:\s*\(?\d{1,4}(?!\d)[a-zA-Z]?\)?){1,4})\s*$",
    re.UNICODE,
)
_ANCHOR_TAIL_CHARS = 120
# Le "Note all'art. N:" di Normattiva sono redazionali: si taglia da li alla fine del nodo
_NOTE_ALL_ART_RE = re.compile(r"(?:^|\s)Not[ae]\s+all'art(?:icolo|\.)?\s*[\w\-]+\s*:.*$", re.DOTALL)
_NBSP_RE = re.compile(r"[\u00a0\u2007\u202f\u200b]")


def _normalize_spacing(text: str) -> str:
    text = _NBSP_RE.sub(" ", text)
    text = re.sub(r"\s+", " ", text)
    text = _SPACE_BEFORE_PUNCT_RE.sub(r"\1", text)
    text = _SPACE_AFTER_OPEN_RE.sub(r"\1", text)
    return text.strip()


def _strip_trailing_note_anchor(text: str) -> str:
    """Rimuove un numero di nota in coda al nodo dopo la fine di un periodo.

    Un numero senza parentesi e tolto solo se e uno solo, viene dopo un punto fermo e la parola prima
    ha almeno 5 caratteri o e un anno: "n. 5" e "art. 3" restano. Dopo ":" o ";" un numero nudo e un
    valore ("Numero dei posti: 25") e piu numeri nudi in fila sono una riga di tabella: non si toccano.
    """
    # Il rimando sta in coda: basta guardare gli ultimi caratteri (costo costante anche su allegati enormi)
    offset = max(0, len(text) - _ANCHOR_TAIL_CHARS)
    m = _TRAILING_NOTE_ANCHOR_RE.search(text, offset)
    if not m:
        return text
    anchors = m.group("anchors")
    # Un rimando fra parentesi, anche in fila con altri ("(65) 91"), e sempre una nota
    sure_note = "(" in anchors
    if not sure_note and (m.group("punct") != "." or len(re.findall(r"\d+", anchors)) > 1):
        return text
    # "dell'art." -> "art": conta la parola dopo l'ultimo apostrofo
    word = m.group("word").strip("')]»").split("'")[-1]
    if not (sure_note or len(word) >= 5 or re.fullmatch(r"\d{4}", word)):
        return text
    return text[: m.start("punct") + 1].rstrip()


def strip_editorial_markers(value: str) -> str:
    """Rimuove i marcatori editoriali ((...)) di Normattiva e normalizza il testo.

    Normattiva racchiude tra doppie parentesi i brani aggiornati nella vigenza
    corrente e le sposta a ogni modifica successiva: non fanno parte del testo
    di legge. Le parentesi singole come (a), (1) o (omissis) restano invariate.
    Gestisce anche marcatori spaiati ai margini di un nodo spezzato.
    La normalizzazione degli spazi e applicata SEMPRE, anche ai testi senza
    marcatori, cosi due versioni dello stesso testo producono la stessa stringa.
    """
    if not value:
        return ""
    if "((" not in value and "))" not in value:
        return _normalize_spacing(value)
    out: list[str] = []
    stack: list[str] = []  # "M" = marcatore ((, "S" = parentesi singola
    i = 0
    n = len(value)
    while i < n:
        ch = value[i]
        if ch == "(":
            if value.startswith("((", i):
                stack.append("M")
                out.append(" ")
                i += 2
                continue
            stack.append("S")
            out.append(ch)
            i += 1
            continue
        if ch == ")":
            pair = value.startswith("))", i)
            if stack and stack[-1] == "S":
                stack.pop()
                out.append(ch)
                i += 1
                continue
            if pair:
                if stack:
                    stack.pop()
                out.append(" ")
                i += 2
                continue
            out.append(ch)
            i += 1
            continue
        out.append(ch)
        i += 1
    return _normalize_spacing("".join(out))


def clean_node_text(value: str, *, attachment: bool = False) -> str:
    """Testo normativo di un nodo: marcatori, note redazionali e rimandi a nota rimossi.

    Negli allegati "Nota all'art. N:" puo essere testo di legge (es. tariffe) e il taglio fino alla
    fine cancellerebbe tutto l'allegato: li non si applica.
    """
    text = strip_editorial_markers(value)
    if not attachment:
        text = _NOTE_ALL_ART_RE.sub("", text).strip()
    text = _AGGIORNAMENTO_TAIL_RE.sub("", text).strip()
    return _strip_trailing_note_anchor(text)


def _text_excluding(elem: etree._Element, excluded: frozenset[str]) -> str:
    parts: list[str] = []

    def walk(node: etree._Element) -> None:
        if node.text:
            parts.append(node.text)
        for child in node:
            lname = _local_name(child.tag)
            if lname and lname not in excluded:
                if lname in BLOCK_TAGS:
                    parts.append(" ")
                walk(child)
                if lname in BLOCK_TAGS:
                    parts.append(" ")
            if child.tail:
                parts.append(child.tail)

    walk(elem)
    return "".join(parts)


def _full_text(elem: etree._Element | None) -> str:
    if elem is None:
        return ""
    return _clean_ws(_text_excluding(elem, EDITORIAL_TAGS))


def _num_text(elem: etree._Element) -> str:
    num_el = elem.find(NS + "num")
    return _full_text(num_el) if num_el is not None else ""


def _heading_text(elem: etree._Element) -> str:
    heading_el = elem.find(NS + "heading")
    return _full_text(heading_el) if heading_el is not None else ""


def _own_text(elem: etree._Element) -> str:
    """Estrae il testo diretto di un nodo escludendo num, heading e figli strutturali."""
    parts: list[str] = []

    def walk(node: etree._Element) -> None:
        for child in node:
            lname = _local_name(child.tag)
            if lname in SKIP_OWN_TEXT:
                if child.tail:
                    parts.append(child.tail)
                continue
            if not lname or lname in STRUCTURAL_CHILDREN or lname in EDITORIAL_TAGS:
                if child.tail:
                    parts.append(child.tail)
                continue
            if lname in QUOTED_TAGS:
                # Il testo citato ("e' sostituito dal seguente: ...") e testo di legge: resta nel nodo
                # che lo contiene. I suoi articoli e commi non diventano nodi propri.
                parts.append(" " + _text_excluding(child, EDITORIAL_TAGS) + " ")
                if child.tail:
                    parts.append(child.tail)
                continue
            if lname in BLOCK_TAGS:
                parts.append(" ")
            if child.text:
                parts.append(child.text)
            walk(child)
            if lname in BLOCK_TAGS:
                parts.append(" ")
            if child.tail:
                parts.append(child.tail)

    if elem.text:
        parts.append(elem.text)
    walk(elem)
    return _clean_ws("".join(parts))


def _norm_token(value: str) -> str:
    cleaned = re.sub(r"[^a-z0-9]+", "_", value.lower()).strip("_")
    return cleaned or "x"


def _norm_act_type(raw_type: str) -> str:
    return re.sub(r"[\s\.\-]+", "_", raw_type.strip().upper())


def _format_it_date(iso_date: str) -> str:
    parts = iso_date.split("-")
    if len(parts) == 3:
        return f"{parts[2]}/{parts[1]}/{parts[0]}"
    return iso_date


def parse_act_reference(href: str, show_as: str = "") -> tuple[str, str, tuple[str, str, str] | None]:
    """Risolve un href AKN o URN NIR in (urn_canonica, etichetta_leggibile, chiave_lookup)."""
    raw = (href or "").strip()
    if not raw or raw == "#":
        return "", (show_as or "").strip(), None

    m_akn = AKN_HREF_RE.search(raw)
    if m_akn:
        raw_type, iso_date, num = m_akn.group(1), m_akn.group(2), m_akn.group(3)
        type_norm = _norm_act_type(raw_type)
        abbr = ACT_TYPE_ABBR.get(type_norm, ACT_TYPE_ABBR.get(raw_type.upper(), raw_type.replace("_", " ").title()))
        canonical = f"/akn/it/act/{type_norm.lower()}/stato/{iso_date}/{num}"
        label = show_as.strip() if show_as.strip() else f"{abbr} {_format_it_date(iso_date)}, n. {num}"
        return canonical, label, (type_norm, iso_date, num.lower())

    m_nir = NIR_URN_RE.search(raw)
    if m_nir:
        raw_type, iso_date, num = m_nir.group(1), m_nir.group(2), m_nir.group(3)
        type_norm = _norm_act_type(raw_type)
        abbr = ACT_TYPE_ABBR.get(type_norm, raw_type.replace(".", " ").title())
        canonical = f"/akn/it/act/{type_norm.lower()}/stato/{iso_date}/{num}"
        label = show_as.strip() if show_as.strip() else f"{abbr} {_format_it_date(iso_date)}, n. {num}"
        return canonical, label, (type_norm, iso_date, num.lower())

    label = show_as.strip() if show_as.strip() else raw
    return raw, label, None


def _decode_xml_bytes(raw: bytes) -> bytes:
    cleaned = raw.strip(b" \t\r\n\x00\xef\xbb\xbf")
    if not cleaned:
        return b""
    if not cleaned.startswith(b"<"):
        try:
            decoded = base64.b64decode(cleaned, validate=False).strip(b" \t\r\n\x00\xef\xbb\xbf")
            if decoded.startswith(b"<"):
                return decoded
        except Exception:
            pass
        idx = cleaned.find(b"<")
        if idx > 0:
            return cleaned[idx:]
    return cleaned


def read_xml_bytes(path: str | Path) -> bytes:
    p = Path(path)
    if p.suffix == ".gz":
        with gzip.open(p, "rb") as gz:
            raw = gz.read()
    else:
        raw = p.read_bytes()
    return _decode_xml_bytes(raw)


def _has_quoted_ancestor(elem: etree._Element, stop_elem: etree._Element | None = None) -> bool:
    for anc in elem.iterancestors():
        if stop_elem is not None and anc is stop_elem:
            return False
        if _local_name(anc.tag) in QUOTED_TAGS:
            return True
    return False


def _has_ancestor(elem: etree._Element, local_name: str, stop_elem: etree._Element | None = None) -> bool:
    for anc in elem.iterancestors():
        if stop_elem is not None and anc is stop_elem:
            return False
        if _local_name(anc.tag) == local_name:
            return True
    return False


def parse_akn_bytes(raw_bytes: bytes) -> ParsedVersion:
    """Estrae struttura normativa e metadati di modifica da bytes XML Akoma Ntoso 3.0."""
    xml_data = _decode_xml_bytes(raw_bytes)
    if not xml_data or not xml_data.lstrip().startswith(b"<"):
        raise ValueError("Contenuto XML vuoto o non valido")

    # Prima il parser rigoroso; recover solo come fallback dichiarato, perche
    # recover=True accetta anche file troncati restituendo solo i nodi leggibili.
    recovered = False
    recover_error = ""
    try:
        root = etree.fromstring(xml_data, etree.XMLParser(huge_tree=True, recover=False))
    except etree.XMLSyntaxError as exc:
        recovered = True
        recover_error = str(exc)[:300]
        root = etree.fromstring(xml_data, etree.XMLParser(huge_tree=True, recover=True))
    if root is None:
        detail = f": {recover_error}" if recover_error else ""
        raise ValueError(f"Impossibile analizzare il documento XML{detail}")
    # Una pagina HTML di errore o un XML di altro tipo non e un atto vuoto: e un errore da riscaricare
    if root.tag != NS + "akomaNtoso":
        raise ValueError(f"Documento non Akoma Ntoso 3.0 (radice: {str(root.tag)[:80]})")
    if len(root) == 0:
        raise ValueError("Documento Akoma Ntoso senza contenuto")

    act = root.find(NS + "act")
    if act is None:
        act = root[0]

    frbr_work_uri = ""
    frbr_expr_date = ""
    passive_refs: dict[str, str] = {}
    ref_show_as: dict[str, str] = {}
    events: list[EventRefMeta] = []
    textual_mods: list[TextualModMeta] = []

    meta = act.find(NS + "meta")
    if meta is not None:
        work_uri_el = meta.find(f"{NS}identification/{NS}FRBRWork/{NS}FRBRuri")
        if work_uri_el is not None:
            frbr_work_uri = (work_uri_el.get("value") or "").strip()

        expr_date_el = meta.find(f"{NS}identification/{NS}FRBRExpression/{NS}FRBRdate")
        if expr_date_el is not None:
            frbr_expr_date = (expr_date_el.get("date") or "").strip()

        refs_el = meta.find(NS + "references")
        if refs_el is not None:
            for ref_tag in ("passiveRef", "original", "TLCEvent", "activeRef"):
                for ref_el in refs_el.findall(NS + ref_tag):
                    rid = (ref_el.get("eId") or "").strip()
                    if not rid:
                        continue
                    href = (ref_el.get("href") or "").strip()
                    show_as = (ref_el.get("showAs") or "").strip()
                    if href:
                        passive_refs[rid] = href
                    elif rid not in passive_refs:
                        passive_refs[rid] = ""
                    if show_as:
                        ref_show_as[rid] = show_as

        lifecycle_el = meta.find(NS + "lifecycle")
        if lifecycle_el is not None:
            for ev in lifecycle_el.findall(NS + "eventRef"):
                src_raw = (ev.get("source") or "").strip().lstrip("#")
                href = passive_refs.get(src_raw, "")
                show_as = ref_show_as.get(src_raw, "")
                urn, label, act_key = parse_act_reference(href, show_as)
                events.append(
                    EventRefMeta(
                        eid=(ev.get("eId") or "").strip(),
                        date=(ev.get("date") or "").strip(),
                        event_type=(ev.get("type") or "").strip(),
                        source_id=src_raw,
                        refers_to=(ev.get("refersTo") or "").strip(),
                        source_urn=urn,
                        source_label=label,
                        act_key=act_key,
                    )
                )

        analysis_el = meta.find(NS + "analysis")
        if analysis_el is not None:
            pmods_el = analysis_el.find(NS + "passiveModifications")
            if pmods_el is not None:
                for mod_el in pmods_el:
                    lname = _local_name(mod_el.tag)
                    if not lname.endswith("Mod"):
                        continue
                    src_el = mod_el.find(NS + "source")
                    dst_el = mod_el.find(NS + "destination")
                    new_el = mod_el.find(NS + "new")
                    textual_mods.append(
                        TextualModMeta(
                            eid=(mod_el.get("eId") or "").strip(),
                            mod_type=(mod_el.get("type") or lname).strip(),
                            source_href=(src_el.get("href") or "").strip() if src_el is not None else "",
                            destination_href=(dst_el.get("href") or "").strip() if dst_el is not None else "",
                            new_preview=_full_text(new_el)[:160] if new_el is not None else "",
                        )
                    )

    nodes: list[ExtractedNode] = []
    seen_keys: dict[str, int] = {}
    editorial_notes_count = 0

    def add_node(node_key: str, eid: str, node_type: str, num: str, heading: str, text: str) -> None:
        cleaned = clean_node_text(text, attachment=node_type == "attachment_doc")
        # Un comma o una lettera fatti solo di note redazionali non sono testo normativo
        if node_type != "article" and text.strip() and not cleaned and _AGGIORNAMENTO_TAIL_RE.search(
            strip_editorial_markers(text)
        ):
            return
        base_key = node_key
        count = seen_keys.get(base_key, 0)
        seen_keys[base_key] = count + 1
        final_key = base_key if count == 0 else f"{base_key}__dup{count}"
        nodes.append(
            ExtractedNode(
                node_key=final_key,
                eid=eid,
                node_type=node_type,
                num=strip_editorial_markers(num),
                heading=strip_editorial_markers(heading),
                text=cleaned,
                position=len(nodes),
            )
        )

    # 1. Estrazione struttura dal <body> principale
    body = act.find(NS + "body")
    if body is not None:
        art_idx = 0
        for art in body.iter(NS + "article", *(NS + t for t in sorted(DIVISION_TAGS))):
            if _has_quoted_ancestor(art, stop_elem=body):
                continue
            lname = _local_name(art.tag)
            if lname != "article":
                if _has_ancestor(art, "article", stop_elem=body):
                    continue
                div_eid = (art.get("eId") or "").strip()
                div_num = _num_text(art)
                div_heading = _heading_text(art)
                if div_num or div_heading:
                    add_node(div_eid or f"{lname}_{_norm_token(div_num or div_heading[:60])}", div_eid, "division",
                             div_num, div_heading, "")
                continue
            art_idx += 1
            art_eid = (art.get("eId") or "").strip()
            art_num = _num_text(art)
            art_heading = _heading_text(art)
            art_text = _own_text(art)
            art_key = art_eid if art_eid else f"art_{_norm_token(art_num or str(art_idx))}"
            add_node(art_key, art_eid, "article", art_num, art_heading, art_text)

            para_idx = 0
            in_body_notes = False
            for para in art.iter(NS + "paragraph"):
                if _has_quoted_ancestor(para, stop_elem=art):
                    continue
                para_idx += 1
                p_eid = (para.get("eId") or "").strip()
                p_num = _num_text(para)
                p_text = _own_text(para)
                p_key = p_eid if p_eid else f"{art_key}__para_{_norm_token(p_num or str(para_idx))}"
                # Una nota AGGIORNAMENTO sta in coda all'articolo e puo occupare piu paragrafi: dopo la
                # prima, i paragrafi senza numero (e le loro lettere) sono ancora nota.
                if in_body_notes and not p_num:
                    editorial_notes_count += 1
                    continue
                in_body_notes = not p_num and bool(p_text) and not clean_node_text(p_text)
                if in_body_notes:
                    editorial_notes_count += 1
                    continue
                add_node(p_key, p_eid, "paragraph", p_num, "", p_text)

                pt_idx = 0
                for pt in para.iter(NS + "point"):
                    if _has_quoted_ancestor(pt, stop_elem=para):
                        continue
                    pt_idx += 1
                    pt_eid = (pt.get("eId") or "").strip()
                    pt_num = _num_text(pt)
                    pt_text = _own_text(pt)
                    pt_key = pt_eid if pt_eid else f"{p_key}__pt_{_norm_token(pt_num or str(pt_idx))}"
                    add_node(pt_key, pt_eid, "point", pt_num, "", pt_text)

            # Lettere figlie dirette dell'articolo (article > list > point, senza comma):
            # prima venivano perse perche escluse anche dal testo dell'articolo.
            loose_idx = 0
            for pt in art.iter(NS + "point"):
                if _has_quoted_ancestor(pt, stop_elem=art) or _has_ancestor(pt, "paragraph", stop_elem=art):
                    continue
                loose_idx += 1
                pt_eid = (pt.get("eId") or "").strip()
                pt_num = _num_text(pt)
                pt_key = pt_eid if pt_eid else f"{art_key}__pt_{_norm_token(pt_num or str(loose_idx))}"
                add_node(pt_key, pt_eid, "point", pt_num, "", _own_text(pt))

        # Atti senza <article> (es. vecchi regi decreti con testo diretto nel body)
        if art_idx == 0:
            body_text = _own_text(body)
            if body_text:
                add_node("body_text", "", "article", "", "", body_text)

    # 2. Estrazione allegati normativi (<attachments><attachment><doc>)
    attachments = act.find(NS + "attachments")
    if attachments is not None:
        doc_idx = 0
        for doc in attachments.findall(f"{NS}attachment/{NS}doc"):
            doc_idx += 1
            doc_name = _clean_ws(doc.get("name") or f"allegato_{doc_idx}")
            doc_eid = (doc.get("eId") or "").strip()
            main_body = doc.find(NS + "mainBody")
            if main_body is None:
                continue

            normative_parts: list[str] = []
            in_notes = False
            for p in main_body.iter(NS + "paragraph"):
                # Paragrafi annidati: il testo e gia nel paragrafo esterno
                if _has_ancestor(p, "paragraph", stop_elem=main_body):
                    continue
                p_txt = _full_text(p)
                if not p_txt:
                    continue
                if AGGIORNAMENTO_RE.match(p_txt):
                    editorial_notes_count += 1
                    # Le note AGGIORNAMENTO stanno in coda all'articolo e possono
                    # occupare piu paragrafi: da qui in poi e tutto redazionale.
                    in_notes = True
                    continue
                if in_notes:
                    continue
                normative_parts.append(p_txt)

            if not normative_parts:
                full_mb = _full_text(main_body)
                if full_mb and not AGGIORNAMENTO_RE.match(full_mb):
                    normative_parts.append(full_mb)

            if not normative_parts:
                continue

            combined_text = "\n".join(normative_parts)
            first_part = normative_parts[0]
            m_num = ART_NUM_PREFIX_RE.match(first_part)
            num_label = m_num.group(1).strip() if m_num else doc_name
            m_head = HEADING_PAREN_RE.match(first_part)
            heading_label = m_head.group(1).strip("() ") if m_head else ""
            doc_key = doc_eid if doc_eid else f"att:{_norm_token(doc_name)}"
            add_node(doc_key, doc_eid, "attachment_doc", num_label, heading_label, combined_text)

    return ParsedVersion(
        frbr_work_uri=frbr_work_uri,
        frbr_expr_date=frbr_expr_date,
        nodes=nodes,
        events=events,
        passive_refs=passive_refs,
        textual_mods=textual_mods,
        editorial_notes_count=editorial_notes_count,
        recovered=recovered,
        recover_error=recover_error,
    )


def parse_akn_file(path: str | Path) -> ParsedVersion:
    return parse_akn_bytes(read_xml_bytes(path))


def parse_version_tag(tag: str) -> tuple[bool, str | None, int]:
    """Estrae (is_original, vigenza_date, version_num) dal tag Normattiva."""
    m_orig = TAG_ORIG_RE.match(tag)
    if m_orig:
        return True, None, int(m_orig.group(1) or 0)
    m_vig = TAG_VIGENZA_RE.match(tag)
    if m_vig:
        vnum = int(m_vig.group(2)) if m_vig.group(2) is not None else 0
        return False, m_vig.group(1), (SNAPSHOT_VERSION_NUM if vnum == 0 else vnum)
    return False, None, 0


def deduplicate_and_sort_versions(entries: list[VersionIndexEntry]) -> list[VersionIndexEntry]:
    """Deduplica per storage_path e sha256 e ordina cronologicamente (ORIGINALE poi VIGENZA asc).

    Lo sha256 si confronta solo con la versione precedente: se il testo torna a uno stato gia visto
    (es. decreto-legge non convertito) quel ritorno e una modifica e va tenuto.
    """
    by_path: dict[str, VersionIndexEntry] = {}
    for entry in entries:
        if entry.storage_path not in by_path:
            by_path[entry.storage_path] = entry

    ordered = sorted(
        by_path.values(),
        key=lambda e: (
            0 if e.is_original else 1,
            e.vigenza_date or "0000-00-00",
            e.version_num,
            e.tag,
        ),
    )

    deduped: list[VersionIndexEntry] = []
    for entry in ordered:
        if deduped and entry.sha256 and entry.sha256 == deduped[-1].sha256:
            continue
        deduped.append(entry)
    return deduped


def _row_to_version_entry(row: dict[str, Any], codice: str, storage_path: str) -> VersionIndexEntry:
    tag = row.get("tag") or ""
    is_orig, vig_date, vnum = parse_version_tag(tag)
    return VersionIndexEntry(
        codice=codice,
        tag=tag,
        storage_path=storage_path,
        sha256=row.get("sha256") or "",
        is_original=is_orig,
        vigenza_date=vig_date,
        version_num=vnum,
        urn=row.get("urn") or "",
        eli=row.get("eli") or "",
        frbr=row.get("frbr") or "",
        titolo=_clean_ws(row.get("titolo") or ""),
        tipo=(row.get("tipo") or "").strip(),
        data_atto=_valid_date(row.get("data")),
        gu_date=(row.get("gu_date") or "").strip(),
    )


# Lo stesso codice redazionale puo indicare due atti: l'anno ha tre cifre ("071U0323" e un R.D. del 1871 e
# un D.P.R. del 1971) e in qualche anno la numerazione e ripartita (R.D. n. 1 di gennaio e di novembre 1943).
# Righe con date di Gazzetta diverse sono lo stesso atto solo se hanno in comune data e numero dell'atto
# (es. ripubblicazione) o se mancano; oltre questo scarto sono sempre atti diversi.
CODICE_COLLISION_YEARS = 50


def _valid_date(value: Any) -> str:
    """La data ISO se esiste davvero, altrimenti "": Normattiva scrive 0000-00-00 e Postgres la rifiuta."""
    text = str(value or "").strip()
    try:
        return text if date.fromisoformat(text).isoformat() == text else ""
    except ValueError:
        return ""


def _row_gu_date(row: dict[str, Any]) -> str:
    for field_name in ("gu_date", "data"):
        value = str(row.get(field_name) or "").strip()
        if re.match(r"\d{4}-\d{2}-\d{2}$", value):
            return value
    return ""


def act_identity(*references: str) -> tuple[str, str] | None:
    """(data, numero) dell'atto dal primo riferimento FRBR o URN leggibile."""
    for ref in references:
        if re.search(r"[:/]costituzione\b", ref or "", re.IGNORECASE):
            return "1947-12-27", "0"  # su Normattiva ha data 0000-00-00 nel FRBR e un URN senza data ne numero
        _, _, key = parse_act_reference(ref or "")
        if key:
            return key[1], key[2]
    return None


def split_act_ids(codice: str, dates: dict[str, set[tuple[str, str]]]) -> dict[str, str]:
    """Data di Gazzetta -> identificativo dell'atto. dates: identita trovate nelle righe con quella data.

    L'atto piu recente tiene il codice; gli altri diventano "codice~anno", o "codice~data" se l'anno non basta.
    """
    clusters: list[tuple[list[str], set[tuple[str, str]]]] = []
    for gu in sorted((d for d in dates if d), reverse=True):
        for members, ids in clusters:
            near = int(members[0][:4]) - int(gu[:4]) < CODICE_COLLISION_YEARS
            if near and (not ids or not dates[gu] or ids & dates[gu]):
                members.append(gu)
                ids |= dates[gu]
                break
        else:
            clusters.append(([gu], set(dates[gu])))
    out = {"": codice}
    firsts = [min(members) for members, _ in clusters]
    for pos, (members, _) in enumerate(clusters):
        year = firsts[pos][:4]
        unique = sum(f[:4] == year for f in firsts) == 1
        name = codice if pos == 0 else f"{codice}~{year if unique else firsts[pos]}"
        out.update(dict.fromkeys(members, name))
    return out


def load_act_versions(
    corpus_dir: str | Path,
    codici: list[str] | None = None,
    *,
    check_exists: bool = True,
    return_codice_lookup: bool = False,
) -> (
    tuple[dict[str, list[VersionIndexEntry]], dict[str, int]]
    | tuple[dict[str, list[VersionIndexEntry]], dict[str, int], dict[tuple[str, str, str], str]]
):
    """Carica e deduplica le versioni degli atti dall'indice nm/versioni.jsonl.

    Se codici e None, carica tutti gli atti presenti nell'indice in un singolo passaggio O(N).
    Se return_codice_lookup e True, restituisce anche la mappa globale (tipo, data, numero) -> codice.
    """
    corpus_path = Path(corpus_dir)
    index_path = corpus_path / "nm" / "versioni.jsonl"
    target_set: set[str] | None = set(codici) if codici is not None else None
    raw_by_act: dict[str, list[VersionIndexEntry]] = {c: [] for c in codici} if codici is not None else {}
    raw_counts: dict[str, int] = {c: 0 for c in codici} if codici is not None else {}
    lookup_raw: dict[tuple[str, str, str], tuple[str, str]] = {}
    dates_by_codice: dict[str, dict[str, set[tuple[str, str]]]] = {}

    codice_re = re.compile(r'"codice":\s*"([^"]+)"')
    use_small_filter = target_set is not None and not return_codice_lookup and len(target_set) <= 25

    with index_path.open("r", encoding="utf-8") as fh:
        for line in fh:
            if not line.strip():
                continue
            if use_small_filter and codici is not None:
                matched = False
                for c in codici:
                    if f'"{c}"' in line:
                        matched = True
                        break
                if not matched:
                    continue
            elif target_set is not None and not return_codice_lookup:
                m_c = codice_re.search(line)
                if not m_c or m_c.group(1) not in target_set:
                    continue

            row = json.loads(line)
            codice = row.get("codice") or ""
            if not codice:
                continue

            gu = _row_gu_date(row)
            ids = dates_by_codice.setdefault(codice, {}).setdefault(gu, set())
            identity = act_identity(row.get("frbr") or "", row.get("urn") or "")
            if identity:
                ids.add(identity)

            if return_codice_lookup:
                for field_name in ("frbr", "urn"):
                    val = row.get(field_name) or ""
                    if not val:
                        continue
                    _, _, key = parse_act_reference(val)
                    if key and key not in lookup_raw:
                        lookup_raw[key] = (codice, gu)

            if target_set is not None and codice not in target_set:
                continue

            raw_counts[codice] = raw_counts.get(codice, 0) + 1
            storage_path = row.get("storage_path") or ""
            if not storage_path:
                continue
            if check_exists:
                full_file = corpus_path / "store" / storage_path
                if not full_file.exists():
                    continue

            entry = _row_to_version_entry(row, codice, storage_path)
            if codice in raw_by_act:
                raw_by_act[codice].append(entry)
            else:
                raw_by_act[codice] = [entry]

    # Separa gli atti diversi che condividono il codice redazionale
    for codice in list(raw_by_act):
        names = split_act_ids(codice, dates_by_codice.get(codice, {}))
        if len(set(names.values())) == 1:
            continue
        entries = raw_by_act.pop(codice)
        raw_counts.pop(codice, None)
        for entry in entries:
            entry.codice = names[_row_gu_date({"gu_date": entry.gu_date, "data": entry.data_atto})]
            raw_by_act.setdefault(entry.codice, []).append(entry)
            raw_counts[entry.codice] = raw_counts.get(entry.codice, 0) + 1
    codice_lookup = {
        k: c if len(dates_by_codice[c]) == 1 else split_act_ids(c, dates_by_codice[c])[gu]
        for k, (c, gu) in lookup_raw.items()
    }

    if codici is None:
        keys_order = sorted(raw_by_act)
    else:
        extra: dict[str, list[str]] = {}
        for k in raw_by_act:
            if "~" in k and k not in target_set:
                extra.setdefault(k.split("~")[0], []).append(k)
        keys_order = [k for c in codici for k in [c, *sorted(extra.get(c, []))]]
    deduped = {c: deduplicate_and_sort_versions(raw_by_act.get(c, [])) for c in keys_order}
    if return_codice_lookup:
        return deduped, raw_counts, codice_lookup
    return deduped, raw_counts


def list_all_act_codici(corpus_dir: str | Path) -> list[str]:
    """Restituisce la lista ordinata di tutti i codici redazionali distinti in nm/versioni.jsonl."""
    index_path = Path(corpus_dir) / "nm" / "versioni.jsonl"
    codice_re = re.compile(r'"codice":\s*"([^"]+)"')
    seen: set[str] = set()
    with index_path.open("r", encoding="utf-8") as fh:
        for line in fh:
            m = codice_re.search(line)
            if m:
                seen.add(m.group(1))
    return sorted(seen)


def build_act_codice_lookup(
    corpus_dir: str | Path,
    needed_keys: set[tuple[str, str, str]] | None = None,
) -> dict[tuple[str, str, str], str]:
    """Mappa (tipo_norm, data_iso, numero) -> codice redazionale leggendo nm/versioni.jsonl.

    Se needed_keys e None, costruisce la mappa completa dell'intero indice.
    """
    if needed_keys is not None and not needed_keys:
        return {}
    index_path = Path(corpus_dir) / "nm" / "versioni.jsonl"
    needed_dates = {k[1] for k in needed_keys} if needed_keys is not None else None
    lookup: dict[tuple[str, str, str], tuple[str, str]] = {}

    date_in_data_re = re.compile(r'"data":\s*"(\d{4}-\d{2}-\d{2})"')
    with index_path.open("r", encoding="utf-8") as fh:
        for line in fh:
            if needed_dates is not None:
                m_d = date_in_data_re.search(line)
                if not m_d or m_d.group(1) not in needed_dates:
                    continue
            row = json.loads(line)
            codice = row.get("codice") or ""
            if not codice:
                continue
            for field_name in ("frbr", "urn"):
                val = row.get(field_name) or ""
                if not val:
                    continue
                _, _, key = parse_act_reference(val)
                if key and key not in lookup:
                    if needed_keys is None or key in needed_keys:
                        lookup[key] = (codice, _row_gu_date(row))
            if needed_keys is not None and len(lookup) == len(needed_keys):
                break

    # Seconda lettura: date e identita dei codici trovati, per i codici usati da due atti
    found = {c for c, _ in lookup.values()}
    dates: dict[str, dict[str, set[tuple[str, str]]]] = {}
    codice_re = re.compile(r'"codice":\s*"([^"]+)"')
    with index_path.open("r", encoding="utf-8") as fh:
        for line in fh:
            m_c = codice_re.search(line)
            if m_c and m_c.group(1) in found:
                row = json.loads(line)
                ids = dates.setdefault(m_c.group(1), {}).setdefault(_row_gu_date(row), set())
                identity = act_identity(row.get("frbr") or "", row.get("urn") or "")
                if identity:
                    ids.add(identity)
    return {k: split_act_ids(c, dates[c])[gu] for k, (c, gu) in lookup.items()}
