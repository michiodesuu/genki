"""
pipeline/parsers/parse_kanjidic2.py
─────────────────────────────────────────────────────────────────────
Stage 1-B: Parse KANJIDIC2.xml → kg_nodes rows (KANJI label)

KANJIDIC2 covers ~13,000 kanji with strokes, readings, JLPT level,
radical membership, and frequency.
License: Creative Commons Attribution-ShareAlike 4.0
Download: https://www.edrdg.org/kanjidic/kanjidic_doc.html

Output schema:
  label       : "KANJI"
  name        : the kanji character itself (e.g. "食")
  properties  : {
      "onyomi":    ["ショク", "ジキ"],
      "kunyomi":   ["た.べる", "く.う"],
      "meanings":  ["eat", "food"],
      "strokes":   9,
      "jlpt":      "N5",          -- KANJIDIC2 jlpt field (1-4 → N5-N2)
      "grade":     2,             -- school grade (1-8)
      "freq_rank": 247,           -- newspaper frequency rank
      "radicals":  ["食"],        -- classical radical
      "skip":      "2-8-1"        -- SKIP lookup code
  }
"""

import json
import os
import uuid
from pathlib import Path
from typing import Generator

from lxml import etree
from loguru import logger
from tqdm import tqdm

KANJIDIC2_XML = Path(os.getenv("KANJIDIC2_XML", "./sources/kanjidic2/kanjidic2.xml"))
OUTPUT_JSONL   = Path("./output/nodes/kanji_nodes.jsonl")

# KANJIDIC2 uses integers 1-4 for JLPT (4=N5 … 1=N2)
_JLPT_INT_MAP = {"4": "N5", "3": "N4", "2": "N3", "1": "N2"}


def _stable_uuid(kanji: str) -> str:
    return str(uuid.uuid5(uuid.NAMESPACE_OID, f"kanji:{kanji}"))


def _parse_character(char_el: etree._Element) -> dict | None:
    literal = char_el.findtext("literal")
    if not literal:
        return None

    misc = char_el.find("misc")
    strokes = int(misc.findtext("stroke_count") or 0) if misc else 0
    grade   = int(misc.findtext("grade")        or 0) if misc else 0
    freq    = misc.findtext("freq")   if misc else None
    jlpt_raw= misc.findtext("jlpt")  if misc else None
    jlpt    = _JLPT_INT_MAP.get(jlpt_raw or "", None)

    # Readings
    onyomi, kunyomi = [], []
    for rm in char_el.findall("reading_meaning/rmgroup/reading"):
        t = rm.get("r_type", "")
        v = rm.text or ""
        if t == "ja_on":  onyomi.append(v)
        if t == "ja_kun": kunyomi.append(v)

    # Meanings (English)
    meanings = [
        m.text for m in char_el.findall("reading_meaning/rmgroup/meaning")
        if not m.get("m_lang") and m.text
    ]

    # Radicals (classical radical number mapped to char via radical table)
    rad_els = char_el.findall("radical/rad_value[@rad_type='classical']")
    radical_nums = [r.text for r in rad_els if r.text]

    # SKIP code
    skip = char_el.findtext("query_code/q_code[@qc_type='skip']") or None

    props: dict = {
        "onyomi":    onyomi,
        "kunyomi":   kunyomi,
        "meanings":  meanings[:6],
        "strokes":   strokes,
        "grade":     grade,
        "freq_rank": int(freq) if freq else None,
        "jlpt":      jlpt,
        "radicals":  radical_nums,
        "skip":      skip,
    }
    # Remove None values to keep JSONB lean
    props = {k: v for k, v in props.items() if v is not None and v != [] and v != 0}

    return {
        "id":         _stable_uuid(literal),
        "label":      "KANJI",
        "name":       literal,
        "properties": props,
    }


def parse(xml_path: Path = KANJIDIC2_XML) -> Generator[dict, None, None]:
    logger.info(f"Parsing KANJIDIC2 from {xml_path} …")
    if not xml_path.exists():
        raise FileNotFoundError(
            f"{xml_path} not found.\n"
            "Download from: https://www.edrdg.org/kanjidic/kanjidic2.xml.gz"
        )
    context = etree.iterparse(str(xml_path), events=("end",), tag="character")
    for _, char_el in context:
        node = _parse_character(char_el)
        if node:
            yield node
        char_el.clear()


def run(output_path: Path = OUTPUT_JSONL) -> int:
    output_path.parent.mkdir(parents=True, exist_ok=True)
    count = 0
    with open(output_path, "w", encoding="utf-8") as fh:
        for node in tqdm(parse(), desc="KANJIDIC2 characters", unit="kanji"):
            fh.write(json.dumps(node, ensure_ascii=False) + "\n")
            count += 1
    logger.success(f"Wrote {count:,} KANJI nodes → {output_path}")
    return count


if __name__ == "__main__":
    from dotenv import load_dotenv
    load_dotenv()
    run()
