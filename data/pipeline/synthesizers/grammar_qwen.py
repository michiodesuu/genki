"""
pipeline/synthesizers/grammar_qwen.py
─────────────────────────────────────────────────────────────────────
Stage 2: Synthesize Grammar (N5-N1) using Local Qwen GGUF

Since textbook grammar explanations are copyrighted, we generate our own
100% original grammar dictionary using Qwen2.5 (local GGUF) + Instructor.
Qwen is highly proficient in Japanese Nuance.

Workflow:
1. Load a seed index of grammar points (e.g., "〜なければならない", "JLPT N5").
2. Prompt Qwen to act as a master Japanese linguist.
3. Force output into a strict Pydantic JSON schema.
4. Save as kg_nodes rows (GRAMMAR label) and kg_edges (SPOBL_DEPENDENCY).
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
    raise

# ── Config ────────────────────────────────────────────────────────────
MODEL_PATH = os.getenv("QWEN_MODEL_PATH", "./models/qwen2.5-32b-instruct-q4_k_m.gguf")
OUTPUT_JSONL = Path("./output/nodes/grammar_nodes.jsonl")

# Seed list of grammar points to generate (could be read from a CSV)
SEED_GRAMMAR = [
    {"point": "〜なければならない", "level": "N5", "meaning": "must do; need to do"},
    {"point": "〜てもいい", "level": "N5", "meaning": "is okay to; is allowed to"},
    {"point": "〜わけではない", "level": "N3", "meaning": "it does not mean that"},
]


# ── Pydantic Schema for structured output ─────────────────────────────
class ExampleSentence(BaseModel):
    japanese: str = Field(..., description="Natural Japanese example sentence.")
    reading: str = Field(..., description="Furigana/Reading for the whole sentence.")
    english: str = Field(..., description="English translation.")

class FormationRule(BaseModel):
    pos: str = Field(..., description="Part of speech (e.g., Verb-Dictionary, Noun).")
    rule: str = Field(..., description="How it attaches (e.g., + なければならない).")

class GrammarPoint(BaseModel):
    point: str = Field(..., description="The grammatical structure.")
    meaning: str = Field(..., description="Core meaning in English.")
    nuance: str = Field(..., description="Detailed explanation of nuance and usage.")
    formation: List[FormationRule] = Field(..., description="Connection rules.")
    examples: List[ExampleSentence] = Field(..., description="3 varied example sentences.")


def _stable_uuid(point: str) -> str:
    return str(uuid.uuid5(uuid.NAMESPACE_OID, f"grammar:{point}"))


def setup_local_client():
    """Load Qwen GGUF via llama.cpp and wrap it with Instructor."""
    logger.info(f"Loading Qwen from {MODEL_PATH}...")
    if not os.path.exists(MODEL_PATH):
        raise FileNotFoundError(f"Model not found at {MODEL_PATH}")

    # Initialize llama-cpp
    llm = Llama(
        model_path=str(MODEL_PATH),
        n_ctx=int(os.getenv("QWEN_N_CTX", 8192)),
        n_gpu_layers=int(os.getenv("QWEN_N_GPU_LAYERS", -1)),
        verbose=False
    )

    # Wrap llama-cpp in an OpenAI-compatible interface via Instructor
    client = instructor.from_llama(llm)
    return client


def generate_grammar(client, point: str, level: str, meaning: str) -> GrammarPoint:
    """Ask Qwen to generate the grammar explanation."""
    prompt = f"""
    You are an expert linguistics professor specializing in Japanese grammar.
    Explain the following JLPT {level} grammar point: {point} ({meaning}).
    
    1. Explain its exact nuance and when it is used naturally.
    2. Provide formation rules (how it connects to verbs, nouns, etc.).
    3. Provide exactly 3 high-quality example sentences ranging from easy to natural everyday use.
    """
    
    # Instructor enforces the Pydantic schema
    response = client.chat.completions.create(
        model="qwen", # Name doesn't matter for local llama-cpp
        messages=[{"role": "user", "content": prompt}],
        response_model=GrammarPoint,
    )
    return response


def run():
    OUTPUT_JSONL.parent.mkdir(parents=True, exist_ok=True)
    
    try:
        client = setup_local_client()
    except FileNotFoundError as e:
        logger.warning(e)
        logger.warning("Skipping synthesis due to missing model.")
        return 0

    count = 0
    with open(OUTPUT_JSONL, "w", encoding="utf-8") as fh:
        for seed in tqdm(SEED_GRAMMAR, desc="Synthesizing Grammar"):
            try:
                result = generate_grammar(client, seed["point"], seed["level"], seed["meaning"])
                
                # Convert to our standard kg_nodes format
                node = {
                    "id": _stable_uuid(seed["point"]),
                    "label": "GRAMMAR",
                    "name": result.point,
                    "properties": {
                        "jlpt": seed["level"],
                        "meaning": result.meaning,
                        "nuance": result.nuance,
                        "formation": [f.model_dump() for f in result.formation],
                        "examples": [e.model_dump() for e in result.examples]
                    }
                }
                
                fh.write(json.dumps(node, ensure_ascii=False) + "\n")
                count += 1
            except Exception as e:
                logger.error(f"Failed to generate {seed['point']}: {e}")

    logger.success(f"Synthesized {count} grammar nodes -> {OUTPUT_JSONL}")
    return count

if __name__ == "__main__":
    from dotenv import load_dotenv
    load_dotenv()
    run()
