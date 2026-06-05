-- ============================================================
-- Migration 003 — Triggers
-- Database-level automation: updated_at maintenance +
-- cards_snapshot projection rebuild on each new study_event.
--
-- Principle: push compute to Postgres, keep the backend stateless.
-- ============================================================

-- ─────────────────────────────────────────────────────────────
-- Helper: auto-stamp updated_at on every UPDATE
-- ─────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION fn_set_updated_at()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$;

CREATE TRIGGER tg_users_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION fn_set_updated_at();

CREATE TRIGGER tg_cards_updated_at
    BEFORE UPDATE ON cards
    FOR EACH ROW EXECUTE FUNCTION fn_set_updated_at();

-- ─────────────────────────────────────────────────────────────
-- Core Trigger: rebuild cards_snapshot after every LOG_REVIEW event
--
-- When Flutter syncs a batch of study_events, Postgres immediately
-- recomputes the FSRS state projection into cards_snapshot.
-- The GraphQL "due cards" query then reads from the snapshot
-- (fast indexed read) instead of re-aggregating the whole events log.
-- ─────────────────────────────────────────────────────────────
CREATE OR REPLACE FUNCTION fn_update_cards_snapshot()
RETURNS TRIGGER LANGUAGE plpgsql AS $$
BEGIN
    -- Only react to review events that carry FSRS state changes
    IF NEW.event_type <> 'LOG_REVIEW' THEN
        RETURN NEW;
    END IF;

    -- The FSRS algorithm runs on the Flutter client.
    -- The resulting card state is stored in the cards table and synced separately.
    -- Here we just refresh the snapshot's projection from the latest cards row.
    INSERT INTO cards_snapshot (
        card_id, user_id, state, due_date,
        interval_days, easiness_factor, stability, difficulty,
        last_reviewed_at, updated_at
    )
    SELECT
        c.id,
        c.user_id,
        c.state,
        c.due_date,
        c.interval_days,
        c.easiness_factor,
        c.stability,
        c.difficulty,
        NEW.happened_at,
        NOW()
    FROM cards c
    WHERE c.id = NEW.card_id
    ON CONFLICT (card_id) DO UPDATE SET
        state            = EXCLUDED.state,
        due_date         = EXCLUDED.due_date,
        interval_days    = EXCLUDED.interval_days,
        easiness_factor  = EXCLUDED.easiness_factor,
        stability        = EXCLUDED.stability,
        difficulty       = EXCLUDED.difficulty,
        last_reviewed_at = EXCLUDED.last_reviewed_at,
        updated_at       = EXCLUDED.updated_at;

    RETURN NEW;
END;
$$;

CREATE TRIGGER tg_rebuild_snapshot
    AFTER INSERT ON study_events
    FOR EACH ROW EXECUTE FUNCTION fn_update_cards_snapshot();

-- ─────────────────────────────────────────────────────────────
-- Utility: Row-level security helper
-- Ensures users can only read/write their own rows.
-- Enable with: ALTER TABLE cards ENABLE ROW LEVEL SECURITY;
-- ─────────────────────────────────────────────────────────────
-- app.current_user_id is set by the GraphQL context layer via:
--   SET LOCAL app.current_user_id = '<uuid>';

CREATE OR REPLACE FUNCTION fn_current_user_id() RETURNS UUID LANGUAGE sql AS $$
    SELECT current_setting('app.current_user_id', true)::uuid;
$$;

-- RLS policies (activate per-table when ready for production)
-- ALTER TABLE cards ENABLE ROW LEVEL SECURITY;
-- CREATE POLICY cards_user_isolation ON cards
--     USING (user_id = fn_current_user_id())
--     WITH CHECK (user_id = fn_current_user_id());
