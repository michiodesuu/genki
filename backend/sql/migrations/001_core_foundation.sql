-- ============================================================
-- Migration 001 — Core Foundation
-- Genki (KanaForge) · PostgreSQL + pgvector
--
-- Design principles:
--   · UUID v4 Primary Keys everywhere (generated on-device, never auto-increment)
--   · JSONB for flexible language-property metadata
--   · pgvector for semantic search / RAG embeddings
--   · Idempotency UNIQUE constraints for offline-sync safety
-- ============================================================

-- ─────────────────────────────────────────────────────────────
-- 0. Extensions
-- ─────────────────────────────────────────────────────────────
CREATE EXTENSION IF NOT EXISTS "uuid-ossp";   -- uuid_generate_v4()
CREATE EXTENSION IF NOT EXISTS vector;        -- pgvector: VECTOR type + cosine / L2 ops

-- ─────────────────────────────────────────────────────────────
-- 1. users
-- ─────────────────────────────────────────────────────────────
CREATE TABLE users (
    id                UUID        PRIMARY KEY DEFAULT uuid_generate_v4(),
    email             VARCHAR     NOT NULL UNIQUE,
    display_name      VARCHAR,
    current_level     INT         NOT NULL DEFAULT 1,
    max_level_granted INT         NOT NULL DEFAULT 3,   -- Free tier: levels 1-3
    subscription_tier VARCHAR     NOT NULL DEFAULT 'free' CHECK (subscription_tier IN ('free','trial','master')),
    created_at        TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at        TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- 2. cards
--    Mirrors the Drift Cards table on the client 1:1
-- ─────────────────────────────────────────────────────────────
CREATE TABLE cards (
    id                      UUID        PRIMARY KEY,  -- Client-generated UUID
    note_id                 UUID        NOT NULL,
    user_id                 UUID        NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    deck_id                 UUID        NOT NULL,
    state                   VARCHAR     NOT NULL DEFAULT 'new'
                                CHECK (state IN ('new','learning','review','relearning','suspended','buried')),
    due_date                TIMESTAMPTZ NOT NULL,
    interval_days           INT         NOT NULL DEFAULT 0,
    easiness_factor         REAL        NOT NULL DEFAULT 2.500,
    stability               REAL        NOT NULL DEFAULT 0.0,
    difficulty              REAL        NOT NULL DEFAULT 0.0,
    reps_count              INT         NOT NULL DEFAULT 0,
    lapses_count            INT         NOT NULL DEFAULT 0,
    meaning_incorrect_count INT         NOT NULL DEFAULT 0,
    reading_incorrect_count INT         NOT NULL DEFAULT 0,
    created_at              TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at              TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ─────────────────────────────────────────────────────────────
-- 3. study_events  ← The event-sourcing core
--
--    RULE: Append-only. Never UPDATE or DELETE.
--    Idempotency: (device_id, device_seq) pair must be globally
--    unique so clients can re-send the same batch without
--    creating duplicates (ON CONFLICT DO NOTHING).
-- ─────────────────────────────────────────────────────────────
CREATE TABLE study_events (
    id                 UUID        PRIMARY KEY,   -- UUID v4 from Flutter (not the server)
    user_id            UUID        NOT NULL REFERENCES users(id),
    card_id            UUID        REFERENCES cards(id) ON DELETE SET NULL,
    event_type         VARCHAR     NOT NULL
                           CHECK (event_type IN ('LOG_REVIEW','DEDUCT_HEART','ADD_GEMS','UNLOCK_LEVEL')),
    rating_score       SMALLINT    CHECK (rating_score BETWEEN 1 AND 4),   -- FSRS: Again/Hard/Good/Easy
    review_duration_ms INT,                       -- How long the card was shown
    device_id          VARCHAR     NOT NULL,      -- From device_info_plus
    device_seq         BIGINT      NOT NULL,      -- Monotonic counter per-device
    happened_at        TIMESTAMPTZ NOT NULL,      -- Device wall-clock time

    -- ┌─ กฎเหล็ก (Iron Rule) ────────────────────────────────────┐
    -- │ ห้ามมี Event จากเครื่องเดียวกัน ลำดับเดียวกัน ซ้ำ!                 │
    -- │ ON CONFLICT (device_id, device_seq) DO NOTHING          │
    -- └────────────────────────────────────────────────────────-┘
    CONSTRAINT unique_device_sync UNIQUE (device_id, device_seq)
);

-- ─────────────────────────────────────────────────────────────
-- 4. kg_nodes  (Knowledge Graph — TBox + ABox instances)
--    label  → TBox enum: RADICAL | KANJI | VOCAB | GRAMMAR | CONCEPT
--    JSONB  → flexible per-label properties (JLPT level, onyomi, etc.)
--    VECTOR → 1536-dim embedding for semantic RAG search
-- ─────────────────────────────────────────────────────────────
CREATE TABLE kg_nodes (
    id         UUID        PRIMARY KEY DEFAULT uuid_generate_v4(),
    label      VARCHAR     NOT NULL
                   CHECK (label IN ('RADICAL','KANJI','VOCAB','GRAMMAR','CONCEPT')),
    name       VARCHAR     NOT NULL,
    properties JSONB       NOT NULL DEFAULT '{}'::jsonb,
    -- Embedding from text-embedding-ada-002 / Gemini text-embedding-004
    -- Dimension 1536 = OpenAI · 768 = Gemini — adjust to your provider
    embedding  VECTOR(1536),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- Example properties JSONB shape:
-- {
--   "jlpt":    "N5",
--   "onyomi":  "ショク",
--   "kunyomi": "た.べる",
--   "meaning": "eat",
--   "strokes": 9,
--   "freq":    487
-- }

-- ─────────────────────────────────────────────────────────────
-- 5. kg_edges  (Knowledge Graph — RBox relationships)
--    relation_type → RBox enum: HAS_RADICAL | PHONETIC_OF | USED_IN_VOCAB | SPOBL_DEPENDENCY
-- ─────────────────────────────────────────────────────────────
CREATE TABLE kg_edges (
    id            UUID    PRIMARY KEY DEFAULT uuid_generate_v4(),
    source_id     UUID    NOT NULL REFERENCES kg_nodes(id) ON DELETE CASCADE,
    target_id     UUID    NOT NULL REFERENCES kg_nodes(id) ON DELETE CASCADE,
    relation_type VARCHAR NOT NULL
                      CHECK (relation_type IN ('HAS_RADICAL','PHONETIC_OF','USED_IN_VOCAB','SPOBL_DEPENDENCY')),
    confidence    REAL    NOT NULL DEFAULT 1.0,
    metadata      JSONB   DEFAULT '{}'::jsonb,
    created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),

    CONSTRAINT unique_edge UNIQUE (source_id, target_id, relation_type)
);

-- ─────────────────────────────────────────────────────────────
-- 6. cards_snapshot
--    Denormalized projection re-computed by trigger (§ triggers.sql)
--    so the API can answer "what are this user's due cards?" in O(1)
--    without aggregating the entire events log every time.
-- ─────────────────────────────────────────────────────────────
CREATE TABLE cards_snapshot (
    card_id          UUID        PRIMARY KEY REFERENCES cards(id) ON DELETE CASCADE,
    user_id          UUID        NOT NULL REFERENCES users(id),
    state            VARCHAR     NOT NULL DEFAULT 'new',
    due_date         TIMESTAMPTZ NOT NULL,
    interval_days    INT         NOT NULL DEFAULT 0,
    easiness_factor  REAL        NOT NULL DEFAULT 2.500,
    stability        REAL        NOT NULL DEFAULT 0.0,
    difficulty       REAL        NOT NULL DEFAULT 0.0,
    last_reviewed_at TIMESTAMPTZ,
    updated_at       TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
