"""
pipeline/parsers/parse_kanjivg.py
─────────────────────────────────────────────────────────────────────
Stage 1-C: Parse KanjiVG SVG files → stroke order data

KanjiVG contains individual .svg files for each kanji.
Filename: <unicode_hex>.svg  e.g. 05c71.svg for 字
License: Creative Commons Attribution-ShareAlike 3.0
Download: https://github.com/KanjiVG/kanjivg/releases

This parser extracts:
  - Ordered list of SVG <path> `d` attributes (one per stroke)
  - Stroke count (number of <path> elements inside kvg:stroke groups)
  - Bounding viewBox for normalisation

Output: stroke_data.jsonl  (one JSON object per kanji)
  {
    "kanji":    "時",
    "unicode":  "06642",
    "strokes":  10,
    "paths":    ["M 22.5,17.5 C 22.5...", ...]   // one per stroke
  }

Flutter's writing practice widget reads this to animate stroke order.
"""

import json
import re
from pathlib import Path

from lxml import etree
from loguru import logger
from tqdm import tqdm

KANJIVG_DIR   = Path("./sources/kanjivg/kanji/")
OUTPUT_JSONL  = Path("./output/nodes/stroke_data.jsonl")

# KanjiVG namespace
_KVG_NS = "http://kanjivg.tagaini.net"
_SVG_NS = "http://www.w3.org/2000/svg"


def _extract_paths_in_order(root: etree._Element) -> list[str]:
    """Walk the SVG tree depth-first and collect all <path d="…"> values
    that sit inside kvg:stroke groups (preserves stroke order)."""
    paths: list[str] = []
    # Find all <path> elements with a 'd' attribute anywhere in the tree
    for path_el in root.iter(f"{{{_SVG_NS}}}path"):
        d = path_el.get("d")
        if d:
            paths.append(d)
    return paths


def parse_svg(svg_path: Path) -> dict | None:
    """Parse a single KanjiVG .svg file → stroke dict."""
    try:
        tree = etree.parse(str(svg_path))
    except etree.XMLSyntaxError as e:
        logger.warning(f"Skipping {svg_path.name}: {e}")
        return None

    root = tree.getroot()

    # Derive the kanji character from the filename (hex unicode)
    stem = svg_path.stem  # e.g. "05c71" or "05c71-Kaisho"
    unicode_hex = stem.split("-")[0]
    try:
        kanji_char = chr(int(unicode_hex, 16))
    except ValueError:
        return None

    paths = _extract_paths_in_order(root)
    if not paths:
        return None

    return {
        "kanji":   kanji_char,
        "unicode": unicode_hex,
        "strokes": len(paths),
        "paths":   paths,
    }


def run(svg_dir: Path = KANJIVG_DIR, output_path: Path = OUTPUT_JSONL) -> int:
    if not svg_dir.exists():
        raise FileNotFoundError(
            f"{svg_dir} not found.\n"
            "Download KanjiVG from: https://github.com/KanjiVG/kanjivg/releases\n"
            "Extract the kanji/ folder here."
        )

    svg_files = sorted(svg_dir.glob("*.svg"))
    # Skip variant files (e.g. 05c71-Kaisho.svg) — keep only base glyphs
    base_files = [f for f in svg_files if re.match(r'^[0-9a-f]{5}\.svg$', f.name)]

    logger.info(f"Found {len(base_files):,} base-glyph SVG files in {svg_dir}")
    output_path.parent.mkdir(parents=True, exist_ok=True)

    count = 0
    with open(output_path, "w", encoding="utf-8") as fh:
        for svg_path in tqdm(base_files, desc="KanjiVG strokes", unit="kanji"):
            data = parse_svg(svg_path)
            if data:
                fh.write(json.dumps(data, ensure_ascii=False) + "\n")
                count += 1

    logger.success(f"Wrote stroke data for {count:,} kanji → {output_path}")
    return count


if __name__ == "__main__":
    from dotenv import load_dotenv
    load_dotenv()
    run()
