-- =============================================================================
-- CALORA AI — ALL NEW FEATURES MIGRATION
-- Run this in Supabase Dashboard → SQL Editor
-- Date: 2026-03-22
-- =============================================================================

-- ─────────────────────────────────────────────────
-- 1. PROFILES — New columns
-- ─────────────────────────────────────────────────
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS total_xp INTEGER DEFAULT 0 NOT NULL;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS perfect_day_count INTEGER DEFAULT 0 NOT NULL;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS longest_streak INTEGER DEFAULT 0 NOT NULL;

-- ─────────────────────────────────────────────────
-- 2. USER SUBSCRIPTIONS (paywall + scan limits)
-- ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS user_subscriptions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL UNIQUE,
  is_premium BOOLEAN DEFAULT false NOT NULL,
  scan_count INTEGER DEFAULT 0 NOT NULL,
  scan_date DATE DEFAULT CURRENT_DATE NOT NULL,
  premium_expires_at TIMESTAMPTZ,
  subscription_type TEXT DEFAULT 'free',
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE user_subscriptions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own subscription"
  ON user_subscriptions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own subscription"
  ON user_subscriptions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own subscription"
  ON user_subscriptions FOR UPDATE
  USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_user_subscriptions_user_id ON user_subscriptions(user_id);

CREATE TRIGGER update_user_subscriptions_updated_at
  BEFORE UPDATE ON user_subscriptions
  FOR EACH ROW
  EXECUTE FUNCTION handle_updated_at();

-- ─────────────────────────────────────────────────
-- 3. DAILY MISSIONS
-- ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS daily_missions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  mission_date DATE NOT NULL,
  missions JSONB NOT NULL DEFAULT '[]',
  completion_status JSONB NOT NULL DEFAULT '{}',
  perfect_day BOOLEAN DEFAULT false,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, mission_date)
);

ALTER TABLE daily_missions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can manage own missions"
  ON daily_missions FOR ALL
  USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_daily_missions_user_date
  ON daily_missions(user_id, mission_date);

-- ─────────────────────────────────────────────────
-- 4. MYSTERY BADGE UNLOCKS (variable rewards)
-- ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS mystery_badge_unlocks (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  badge_id TEXT NOT NULL,
  unlocked_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, badge_id)
);

ALTER TABLE mystery_badge_unlocks ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can manage own mystery badges"
  ON mystery_badge_unlocks FOR ALL
  USING (auth.uid() = user_id);

-- ─────────────────────────────────────────────────
-- 5. STREAK FREEZES
-- ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS streak_freezes (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL UNIQUE,
  available_freezes INTEGER DEFAULT 0 NOT NULL,
  total_used INTEGER DEFAULT 0 NOT NULL,
  longest_streak INTEGER DEFAULT 0 NOT NULL,
  freeze_active_today BOOLEAN DEFAULT false NOT NULL,
  last_used_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE streak_freezes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can manage own streak freezes"
  ON streak_freezes FOR ALL
  USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_streak_freezes_user_id ON streak_freezes(user_id);

-- ─────────────────────────────────────────────────
-- 6. MEAL PATTERNS (predictive suggestions)
-- ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS meal_patterns (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  meal_type TEXT NOT NULL,
  food_name TEXT NOT NULL,
  typical_hour INTEGER NOT NULL,
  frequency_count INTEGER DEFAULT 1 NOT NULL,
  avg_calories INTEGER DEFAULT 0,
  avg_protein REAL DEFAULT 0,
  avg_carbs REAL DEFAULT 0,
  avg_fat REAL DEFAULT 0,
  last_logged TIMESTAMPTZ DEFAULT NOW(),
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, food_name, meal_type)
);

ALTER TABLE meal_patterns ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users manage own patterns"
  ON meal_patterns FOR ALL
  USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_meal_patterns_user ON meal_patterns(user_id, meal_type);

-- ─────────────────────────────────────────────────
-- 7. FOOD CORRECTIONS (AI learning)
-- ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS food_corrections (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  original_text TEXT NOT NULL,
  corrected_text TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE food_corrections ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users manage own corrections"
  ON food_corrections FOR ALL
  USING (auth.uid() = user_id);

-- ─────────────────────────────────────────────────
-- 8. MONTHLY SNAPSHOTS (longevity reports)
-- ─────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS monthly_snapshots (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  month TEXT NOT NULL,
  snapshot_data JSONB NOT NULL DEFAULT '{}',
  generated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, month)
);

ALTER TABLE monthly_snapshots ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can manage own snapshots"
  ON monthly_snapshots FOR ALL
  USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_monthly_snapshots_user ON monthly_snapshots(user_id, month);
