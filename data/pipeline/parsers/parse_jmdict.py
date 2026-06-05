"""
pipeline/parsers/parse_jmdict.py
─────────────────────────────────────────────────────────────────────
Stage 1-A: Parse JMDict_e.xml → kg_nodes rows (VOCAB label)

JMDict is the gold standard Open-Source Japanese dictionary.
License: Creative Commons Attribution-ShareAlike 4.0
Download: https://www.edrdg.org/wiki/index.php/JMdict-EDICT_Dictionary_Project

Output schema (matches kg_nodes table):
  id          : UUID (generated here, stable via hash of entry ID)
  label       : "VOCAB"
  name        : primary kana reading  (e.g. "たべる")
  properties  : {
      "kanji":      ["食べる"],       -- all kanji forms
      "readings":   ["たべる"],       -- all kana readings
      "meanings":   ["to eat"],       -- English glosses (sense 1)
      "pos":        ["v1"],           -- part-of-speech codes
      "jlpt":       "N5",            -- derived from KANJIDIC2 cross-ref
      "freq_rank":  247,             -- news frequency rank (nf tag)
      "tags":       ["common"]
  }
"""

import hashlib
import json
import os
import uuid
from pathlib import Path
from typing import Generator

import pandas as pd
from lxml import etree
from loguru import logger
from tqdm import tqdm

# ── Config ────────────────────────────────────────────────────────────
JMDICT_XML   = Path(os.getenv("JMDICT_XML", "./sources/jmdict/JMdict_e.xml"))
OUTPUT_JSONL  = Path("./output/nodes/vocab_nodes.jsonl")
BATCH_SIZE    = int(os.getenv("BATCH_SIZE", 500))

# Part-of-speech → human label
POS_MAP = {
    "v1":    "Ichidan verb",
    "v5k":   "Godan verb (く)",
    "v5g":   "Godan verb (ぐ)",
    "v5s":   "Godan verb (す)",
    "v5t":   "Godan verb (つ)",
    "v5n":   "Godan verb (ぬ)",
    "v5b":   "Godan verb (ぶ)",
    "v5m":   "Godan verb (む)",
    "v5r":   "Godan verb (る)",
    "adj-i": "い-adjective",
    "adj-na":"な-adjective",
    "n":     "Noun",
    "adv":   "Adverb",
    "prt":   "Particle",
}


def _stable_uuid(entry_id: str) -> str:
    """Generate a deterministic UUID v5 from the JMDict entry ID.
    Re-running the parser always produces the same UUID → safe for upserts."""
    return str(uuid.uuid5(uuid.NAMESPACE_OID, f"jmdict:{entry_id}"))


def _parse_entry(entry: etree._Element) -> dict | None:
    """Extract one JMDict <entry> → dict ready for kg_nodes."""
    ent_seq = entry.findtext("ent_seq")

    # Kanji forms  (k_ele/keb)
    kanji_forms = [k.text for k in entry.findall("k_ele/keb") if k.text]

    # Reading forms (r_ele/reb), skip non-genuine readings
    readings = [
        r.text for r in entry.findall("r_ele/reb") if r.text
    ]
    if not readings:
        return None

    primary_name = readings[0]

    # Senses — collect glosses + POS from first sense block
    glosses: list[str] = []
    pos_codes: list[str] = []
    tags: list[str] = []

    for sense in entry.findall("sense"):
        # POS (only present on the first sense that introduces it)
        for pos_el in sense.findall("pos"):
            raw = pos_el.text or ""
            # lxml resolves entities; text looks like "Ichidan verb" already
            pos_codes.append(raw.split()[0] if raw else "")

        # Glosses
        for gloss in sense.findall("gloss"):
            if gloss.get("{http://www.w3.org/XML/1998/namespace}lang", "eng") == "eng":
                if gloss.text:
                    glosses.append(gloss.text)
        break  # Only first sense for now (avoids bloat; expand later)

    # Frequency rank  (ke_pri / re_pri tags like "nf01" → rank 1)
    freq_rank: int | None = None
    for pri in entry.findall("k_ele/ke_pri") + entry.findall("r_ele/re_pri"):
        t = pri.text or ""
        if t.startswith("nf"):
            try:
                freq_rank = int(t[2:]) * 10
            except ValueError:
                pass
            break
    if freq_rank and freq_rank <= 240:
        tags.append("common")

    return {
        "id":         _stable_uuid(ent_seq),
        "label":      "VOCAB",
        "name":       primary_name,
        "properties": {
            "kanji":    kanji_forms,
            "readings": readings,
            "meanings": glosses[:5],   # cap at 5 to keep JSON lean
            "pos":      [POS_MAP.get(p, p) for p in pos_codes if p],
            "freq_rank": freq_rank,
            "tags":     tags,
            # jlpt is filled in by the KANJIDIC2 cross-reference pass
        },
    }


def parse(xml_path: Path = JMDICT_XML) -> Generator[dict, None, None]:
    """Incremental SAX-like parse — yields one dict per JMDict entry.
    Memory usage stays flat even for the 200 k-entry file."""
    logger.info(f"Parsing JMDict from {xml_path} …")
    if not xml_path.exists():
        raise FileNotFoundError(
            f"{xml_path} not found.\n"
            "Download from: https://www.edrdg.org/jmdict/edict_doc.html"
        )

    context = etree.iterparse(str(xml_path), events=("end",), tag="entry")
    for _, entry in context:
        node = _parse_entry(entry)
        if node:
            yield node
        entry.clear()           # free memory immediately


def run(output_path: Path = OUTPUT_JSONL) -> int:
    """Parse JMDict and write vocab_nodes.jsonl.
    Returns the total number of nodes written."""
    output_path.parent.mkdir(parents=True, exist_ok=True)
    count = 0
    with open(output_path, "w", encoding="utf-8") as fh:
        for node in tqdm(parse(), desc="JMDict entries", unit="entry"):
            fh.write(json.dumps(node, ensure_ascii=False) + "\n")
            count += 1
    logger.success(f"Wrote {count:,} VOCAB nodes → {output_path}")
    return count


if __name__ == "__main__":
    from dotenv import load_dotenv
    load_dotenv()
    run()
