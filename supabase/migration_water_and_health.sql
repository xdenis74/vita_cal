-- ============================================================================
-- Migration: water_logs + daily_health_logs
-- Run this in Supabase SQL Editor to ensure water tracking and longevity work
-- ============================================================================

-- 1. WATER_LOGS
CREATE TABLE IF NOT EXISTS water_logs (
  id        uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id   uuid        NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  glasses   int         NOT NULL DEFAULT 0,
  target    int         NOT NULL DEFAULT 8,
  log_date  date        NOT NULL DEFAULT current_date,
  UNIQUE (user_id, log_date)
);

CREATE INDEX IF NOT EXISTS idx_water_logs_user_date ON water_logs (user_id, log_date);

ALTER TABLE water_logs ENABLE ROW LEVEL SECURITY;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'water_logs' AND policyname = 'Users can view their own water logs') THEN
    CREATE POLICY "Users can view their own water logs"
      ON water_logs FOR SELECT
      USING (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'water_logs' AND policyname = 'Users can insert their own water logs') THEN
    CREATE POLICY "Users can insert their own water logs"
      ON water_logs FOR INSERT
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'water_logs' AND policyname = 'Users can update their own water logs') THEN
    CREATE POLICY "Users can update their own water logs"
      ON water_logs FOR UPDATE
      USING (auth.uid() = user_id)
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'water_logs' AND policyname = 'Users can delete their own water logs') THEN
    CREATE POLICY "Users can delete their own water logs"
      ON water_logs FOR DELETE
      USING (auth.uid() = user_id);
  END IF;
END $$;


-- 2. DAILY_HEALTH_LOGS
CREATE TABLE IF NOT EXISTS daily_health_logs (
  id                    uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id               uuid        NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  log_date              date        NOT NULL DEFAULT current_date,
  steps                 int,
  resting_heart_rate    int,
  hrv_ms                numeric,
  active_energy_kcal    numeric,
  sleep_hours           numeric,
  sleep_target          numeric     NOT NULL DEFAULT 8.0,
  water_glasses         int         NOT NULL DEFAULT 0,
  water_target          int         NOT NULL DEFAULT 8,
  meals_logged          int         NOT NULL DEFAULT 0,
  avg_health_score      numeric,
  total_calories        int         NOT NULL DEFAULT 0,
  calorie_target        int         NOT NULL DEFAULT 2000,
  exercises_completed   int         NOT NULL DEFAULT 0,
  exercises_total       int         NOT NULL DEFAULT 0,
  score_nutrition       numeric     NOT NULL DEFAULT 0,
  score_hydration       numeric     NOT NULL DEFAULT 0,
  score_movement        numeric     NOT NULL DEFAULT 0,
  score_sleep           numeric     NOT NULL DEFAULT 0,
  score_recovery        numeric     NOT NULL DEFAULT 0,
  score_consistency     numeric     NOT NULL DEFAULT 0,
  total_score           numeric     NOT NULL DEFAULT 0,
  healthkit_connected   boolean     NOT NULL DEFAULT false,
  UNIQUE (user_id, log_date)
);

CREATE INDEX IF NOT EXISTS idx_daily_health_user_date ON daily_health_logs (user_id, log_date);

ALTER TABLE daily_health_logs ENABLE ROW LEVEL SECURITY;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'daily_health_logs' AND policyname = 'Users can view their own health logs') THEN
    CREATE POLICY "Users can view their own health logs"
      ON daily_health_logs FOR SELECT
      USING (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'daily_health_logs' AND policyname = 'Users can insert their own health logs') THEN
    CREATE POLICY "Users can insert their own health logs"
      ON daily_health_logs FOR INSERT
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'daily_health_logs' AND policyname = 'Users can update their own health logs') THEN
    CREATE POLICY "Users can update their own health logs"
      ON daily_health_logs FOR UPDATE
      USING (auth.uid() = user_id)
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'daily_health_logs' AND policyname = 'Users can delete their own health logs') THEN
    CREATE POLICY "Users can delete their own health logs"
      ON daily_health_logs FOR DELETE
      USING (auth.uid() = user_id);
  END IF;
END $$;


-- 3. WELLNESS_COMPLETIONS (also might be missing)
CREATE TABLE IF NOT EXISTS wellness_completions (
  id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  exercise_id     text NOT NULL,
  completed_date  date NOT NULL DEFAULT current_date,
  UNIQUE (user_id, exercise_id, completed_date)
);

CREATE INDEX IF NOT EXISTS idx_wellness_user_date ON wellness_completions (user_id, completed_date);

ALTER TABLE wellness_completions ENABLE ROW LEVEL SECURITY;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'wellness_completions' AND policyname = 'Users can view their own completions') THEN
    CREATE POLICY "Users can view their own completions"
      ON wellness_completions FOR SELECT
      USING (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'wellness_completions' AND policyname = 'Users can insert their own completions') THEN
    CREATE POLICY "Users can insert their own completions"
      ON wellness_completions FOR INSERT
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'wellness_completions' AND policyname = 'Users can update their own completions') THEN
    CREATE POLICY "Users can update their own completions"
      ON wellness_completions FOR UPDATE
      USING (auth.uid() = user_id)
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'wellness_completions' AND policyname = 'Users can delete their own completions') THEN
    CREATE POLICY "Users can delete their own completions"
      ON wellness_completions FOR DELETE
      USING (auth.uid() = user_id);
  END IF;
END $$;


-- 4. WEIGHT_LOGS (also might be missing)
CREATE TABLE IF NOT EXISTS weight_logs (
  id        uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id   uuid        NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  weight    numeric     NOT NULL,
  logged_at timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_weight_logs_user ON weight_logs (user_id);

ALTER TABLE weight_logs ENABLE ROW LEVEL SECURITY;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'weight_logs' AND policyname = 'Users can view their own weight logs') THEN
    CREATE POLICY "Users can view their own weight logs"
      ON weight_logs FOR SELECT
      USING (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'weight_logs' AND policyname = 'Users can insert their own weight logs') THEN
    CREATE POLICY "Users can insert their own weight logs"
      ON weight_logs FOR INSERT
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'weight_logs' AND policyname = 'Users can update their own weight logs') THEN
    CREATE POLICY "Users can update their own weight logs"
      ON weight_logs FOR UPDATE
      USING (auth.uid() = user_id)
      WITH CHECK (auth.uid() = user_id);
  END IF;
END $$;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE tablename = 'weight_logs' AND policyname = 'Users can delete their own weight logs') THEN
    CREATE POLICY "Users can delete their own weight logs"
      ON weight_logs FOR DELETE
      USING (auth.uid() = user_id);
  END IF;
END $$;
