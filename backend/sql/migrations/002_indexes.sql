-- ============================================================
-- Migration 002 — Indexes
-- Performance layer: GIN on JSONB, HNSW on vectors, B-tree on hot paths
-- ============================================================

-- ─────────────────────────────────────────────────────────────
-- users
-- ─────────────────────────────────────────────────────────────
CREATE INDEX idx_users_email ON users (email);

-- ─────────────────────────────────────────────────────────────
-- cards
-- ─────────────────────────────────────────────────────────────
-- Most common query: "due cards for user X right now"
CREATE INDEX idx_cards_user_due ON cards (user_id, due_date)
    WHERE state NOT IN ('suspended','buried');

CREATE INDEX idx_cards_deck ON cards (deck_id);

-- ─────────────────────────────────────────────────────────────
-- study_events
-- ─────────────────────────────────────────────────────────────
-- Sync query: fetch unsynced events for a user ordered by time
CREATE INDEX idx_events_user_time ON study_events (user_id, happened_at DESC);

-- Heatmap / activity queries  (events per day per user)
CREATE INDEX idx_events_user_date ON study_events (user_id, DATE(happened_at));

-- ─────────────────────────────────────────────────────────────
-- kg_nodes
-- ─────────────────────────────────────────────────────────────
-- GIN index: enables fast JSONB containment queries like:
--   WHERE properties @> '{"jlpt": "N5"}'
--   WHERE properties @> '{"onyomi": "ショク"}'
CREATE INDEX idx_kg_properties ON kg_nodes USING GIN (properties);

-- Label-only lookup (e.g. "all KANJI nodes")
CREATE INDEX idx_kg_label ON kg_nodes (label);

-- HNSW vector index for approximate nearest-neighbour semantic search.
-- ef_construction=128 balances build time vs recall quality.
-- After bulk-loading embeddings run: VACUUM ANALYZE kg_nodes;
CREATE INDEX idx_kg_embedding ON kg_nodes
    USING hnsw (embedding vector_cosine_ops)
    WITH (m = 16, ef_construction = 128);

-- ─────────────────────────────────────────────────────────────
-- kg_edges
-- ─────────────────────────────────────────────────────────────
-- Traverse outgoing edges from a node (most common graph query)
CREATE INDEX idx_edges_source ON kg_edges (source_id, relation_type);

-- Traverse incoming edges (backlinks)
CREATE INDEX idx_edges_target ON kg_edges (target_id, relation_type);

-- ─────────────────────────────────────────────────────────────
-- cards_snapshot
-- ─────────────────────────────────────────────────────────────
CREATE INDEX idx_snapshot_user_due ON cards_snapshot (user_id, due_date)
    WHERE state NOT IN ('suspended','buried');
