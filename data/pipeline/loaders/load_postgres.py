"""
pipeline/loaders/load_postgres.py
─────────────────────────────────────────────────────────────────────
Stage 5: Load JSONL into PostgreSQL (kg_nodes / kg_edges)

Reads the parsed JSONL files and upserts them into the database.
Utilizes psycopg3 for async-ready, fast batch inserts.
Idempotent loading using ON CONFLICT (id) DO UPDATE.
"""

import json
import os
from pathlib import Path

import psycopg
from loguru import logger
from tqdm import tqdm

# ── Config ────────────────────────────────────────────────────────────
DB_HOST = os.getenv("POSTGRES_HOST", "localhost")
DB_PORT = os.getenv("POSTGRES_PORT", "5432")
DB_NAME = os.getenv("POSTGRES_DB", "kanaforge")
DB_USER = os.getenv("POSTGRES_USER", "kanaforge_pipeline")
DB_PASS = os.getenv("POSTGRES_PASSWORD", "changeme")

NODES_DIR = Path("./output/nodes")
EDGES_DIR = Path("./output/edges")

BATCH_SIZE = int(os.getenv("BATCH_SIZE", 500))

# ── SQL Queries ───────────────────────────────────────────────────────
UPSERT_NODE_SQL = """
    INSERT INTO kg_nodes (id, label, name, properties)
    VALUES (%s, %s, %s, %s)
    ON CONFLICT (id) DO UPDATE SET
        label = EXCLUDED.label,
        name = EXCLUDED.name,
        properties = EXCLUDED.properties,
        updated_at = NOW();
"""

UPSERT_EDGE_SQL = """
    INSERT INTO kg_edges (id, source_id, target_id, relation_type, confidence, metadata)
    VALUES (%s, %s, %s, %s, %s, %s)
    ON CONFLICT (id) DO UPDATE SET
        source_id = EXCLUDED.source_id,
        target_id = EXCLUDED.target_id,
        relation_type = EXCLUDED.relation_type,
        confidence = EXCLUDED.confidence,
        metadata = EXCLUDED.metadata,
        updated_at = NOW();
"""


def get_connection():
    conn_str = f"host={DB_HOST} port={DB_PORT} dbname={DB_NAME} user={DB_USER} password={DB_PASS}"
    return psycopg.connect(conn_str)


def load_nodes(conn):
    if not NODES_DIR.exists():
        logger.warning(f"No nodes directory found at {NODES_DIR}")
        return

    jsonl_files = list(NODES_DIR.glob("*.jsonl"))
    if not jsonl_files:
        logger.info("No node files to load.")
        return

    total_loaded = 0
    with conn.cursor() as cur:
        for file_path in jsonl_files:
            logger.info(f"Loading nodes from {file_path.name}...")
            
            with open(file_path, "r", encoding="utf-8") as f:
                lines = f.readlines()
                
            # Batch execution
            for i in tqdm(range(0, len(lines), BATCH_SIZE), desc=file_path.name):
                batch = lines[i:i + BATCH_SIZE]
                params = []
                for line in batch:
                    node = json.loads(line)
                    params.append((
                        node["id"],
                        node["label"],
                        node["name"],
                        json.dumps(node.get("properties", {}))
                    ))
                
                cur.executemany(UPSERT_NODE_SQL, params)
                conn.commit()
                total_loaded += len(batch)
                
    logger.success(f"Successfully loaded {total_loaded} nodes.")


def load_edges(conn):
    if not EDGES_DIR.exists():
        return

    jsonl_files = list(EDGES_DIR.glob("*.jsonl"))
    if not jsonl_files:
        return

    total_loaded = 0
    with conn.cursor() as cur:
        for file_path in jsonl_files:
            logger.info(f"Loading edges from {file_path.name}...")
            
            with open(file_path, "r", encoding="utf-8") as f:
                lines = f.readlines()
                
            for i in tqdm(range(0, len(lines), BATCH_SIZE), desc=file_path.name):
                batch = lines[i:i + BATCH_SIZE]
                params = []
                for line in batch:
                    edge = json.loads(line)
                    params.append((
                        edge["id"],
                        edge["source_id"],
                        edge["target_id"],
                        edge["relation_type"],
                        edge["confidence"],
                        json.dumps(edge.get("metadata", {}))
                    ))
                
                cur.executemany(UPSERT_EDGE_SQL, params)
                conn.commit()
                total_loaded += len(batch)

    logger.success(f"Successfully loaded {total_loaded} edges.")


def run():
    logger.info("Connecting to PostgreSQL...")
    try:
        with get_connection() as conn:
            load_nodes(conn)
            load_edges(conn)
    except psycopg.OperationalError as e:
        logger.error(f"Failed to connect to database: {e}")
        logger.error("Ensure PostgreSQL is running and credentials in .env are correct.")


if __name__ == "__main__":
    from dotenv import load_dotenv
    load_dotenv()
    run()
