"""
pipeline/synthesizers/reading_qwen.py
─────────────────────────────────────────────────────────────────────
Stage 3: Synthesize Graded Reading Contexts using Local Qwen GGUF

Workflow:
1. Load public domain text (Aozora Bunko) or simplified news (NHK Easy).
2. Pass chunks of text to Qwen2.5.
3. Prompt Qwen to remove furigana, extract sentences, and classify JLPT levels.
4. Output structured JSON for "Tap-to-Mine" contexts.
"""

import json
import os
import uuid
from pathlib import Path
from typing import List

from loguru import logger
from pydantic import BaseModel, Field
from tqdm import tqdm

try:
    import instructor
    from llama_cpp import Llama
    from openai import OpenAI
except ImportError:
    logger.error("Missing dependencies. Run: pip install llama-cpp-python instructor openai")

# ── Config ────────────────────────────────────────────────────────────
MODEL_PATH = os.getenv("QWEN_MODEL_PATH", "./models/qwen2.5-32b-instruct-q4_k_m.gguf")
OUTPUT_JSONL = Path("./output/nodes/context_nodes.jsonl")

# Sample input text (in a real pipeline, this is read from sources/aozora/ or sources/nhk/)
SAMPLE_TEXTS = [
    {
        "source": "NHK Web Easy",
        "title": "桜前線が東北を北上中",
        "content": "桜前線が東北を北上中です。福島県では今週末に満開の見頃を迎えました。"
    },
    {
        "source": "Aozora Bunko",
        "title": "ごん狐 (Gon the Fox)",
        "content": "これは、私が小さいときに、村の茂平というおじいさんからきいたお話です。"
    }
]

# ── Pydantic Schema ───────────────────────────────────────────────────
class MinedSentence(BaseModel):
    sentence: str = Field(..., description="The Japanese sentence stripped of ruby/furigana.")
    translation: str = Field(..., description="English translation of the sentence.")
    jlpt_level: str = Field(..., description="Estimated JLPT level (e.g., N5, N4, N3, N2, N1).")
    key_vocab: List[str] = Field(..., description="List of 2-3 key vocabulary words in dictionary form.")

class ReadingContext(BaseModel):
    title: str = Field(..., description="Title of the passage.")
    sentences: List[MinedSentence] = Field(..., description="List of processed sentences.")


def _stable_uuid(text_content: str) -> str:
    return str(uuid.uuid5(uuid.NAMESPACE_OID, f"context:{text_content[:50]}"))


def setup_local_client():
    logger.info(f"Loading Qwen from {MODEL_PATH}...")
    if not os.path.exists(MODEL_PATH):
        raise FileNotFoundError(f"Model not found at {MODEL_PATH}")

    llm = Llama(
        model_path=str(MODEL_PATH),
        n_ctx=int(os.getenv("QWEN_N_CTX", 8192)),
        n_gpu_layers=int(os.getenv("QWEN_N_GPU_LAYERS", -1)),
        verbose=False
    )
    return instructor.from_llama(llm)


def process_reading(client, source: str, title: str, content: str) -> ReadingContext:
    prompt = f"""
    You are an expert Japanese teacher. Process the following text from {source} ("{title}").
    
    Text: {content}
    
    1. Break the text into natural sentences.
    2. Remove any furigana/ruby text if present.
    3. Provide an English translation for each sentence.
    4. Estimate the JLPT level of each sentence.
    5. Extract 2-3 key vocabulary words (in their dictionary form) per sentence.
    """
    
    response = client.chat.completions.create(
        model="qwen",
        messages=[{"role": "user", "content": prompt}],
        response_model=ReadingContext,
    )
    return response


def run():
    OUTPUT_JSONL.parent.mkdir(parents=True, exist_ok=True)
    
    try:
        client = setup_local_client()
    except FileNotFoundError as e:
        logger.warning(e)
        logger.warning("Skipping reading synthesis due to missing model.")
        return 0

    count = 0
    with open(OUTPUT_JSONL, "w", encoding="utf-8") as fh:
        for item in tqdm(SAMPLE_TEXTS, desc="Processing Reading Contexts"):
            try:
                result = process_reading(client, item["source"], item["title"], item["content"])
                
                node = {
                    "id": _stable_uuid(item["content"]),
                    "label": "CONCEPT", # Or a new label like CONTEXT/READING
                    "name": item["title"],
                    "properties": {
                        "source": item["source"],
                        "sentences": [s.model_dump() for s in result.sentences]
                    }
                }
                
                fh.write(json.dumps(node, ensure_ascii=False) + "\n")
                count += 1
            except Exception as e:
                logger.error(f"Failed to process {item['title']}: {e}")

    logger.success(f"Synthesized {count} reading contexts -> {OUTPUT_JSONL}")
    return count


if __name__ == "__main__":
    from dotenv import load_dotenv
    load_dotenv()
    run()
