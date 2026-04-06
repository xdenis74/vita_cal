-- =============================================================================
-- MIGRATION: Complete schema for App Store submission
-- Run this in Supabase SQL Editor (Dashboard → SQL Editor → New Query)
-- =============================================================================

-- ---------------------------------------------------------------------------
-- 1. ADD MISSING PROFILE COLUMNS
-- ---------------------------------------------------------------------------
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS avatar_url text;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS dietary_preference text NOT NULL DEFAULT 'none';
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS water_goal_glasses int NOT NULL DEFAULT 8;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS meals_per_day int NOT NULL DEFAULT 3;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS bio text NOT NULL DEFAULT '';
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS followers_count int NOT NULL DEFAULT 0;
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS following_count int NOT NULL DEFAULT 0;

-- ---------------------------------------------------------------------------
-- 2. ADD MISSING RECIPE COLUMN
-- ---------------------------------------------------------------------------
ALTER TABLE recipes ADD COLUMN IF NOT EXISTS is_public boolean NOT NULL DEFAULT true;

-- ---------------------------------------------------------------------------
-- 3. CREATE FOLLOWS TABLE
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS follows (
  follower_id   uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  following_id  uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  created_at    timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (follower_id, following_id),
  CHECK (follower_id != following_id)
);

CREATE INDEX IF NOT EXISTS idx_follows_follower ON follows (follower_id);
CREATE INDEX IF NOT EXISTS idx_follows_following ON follows (following_id);

-- ---------------------------------------------------------------------------
-- 4. CREATE USER_ACHIEVEMENTS TABLE
-- ---------------------------------------------------------------------------
CREATE TABLE IF NOT EXISTS user_achievements (
  user_id          uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  achievement_key  text NOT NULL,
  unlocked_at      timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, achievement_key)
);

CREATE INDEX IF NOT EXISTS idx_achievements_user ON user_achievements (user_id);

-- ---------------------------------------------------------------------------
-- 5. RLS FOR FOLLOWS
-- ---------------------------------------------------------------------------
ALTER TABLE follows ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view follows"
  ON follows FOR SELECT
  USING (true);

CREATE POLICY "Users can insert their own follows"
  ON follows FOR INSERT
  WITH CHECK (auth.uid() = follower_id);

CREATE POLICY "Users can delete their own follows"
  ON follows FOR DELETE
  USING (auth.uid() = follower_id);

-- ---------------------------------------------------------------------------
-- 6. RLS FOR USER_ACHIEVEMENTS
-- ---------------------------------------------------------------------------
ALTER TABLE user_achievements ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own achievements"
  ON user_achievements FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own achievements"
  ON user_achievements FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- ---------------------------------------------------------------------------
-- 7. FIX PROFILES RLS - Allow public profile viewing (for social features)
-- ---------------------------------------------------------------------------
-- Drop the old restrictive policy
DROP POLICY IF EXISTS "Users can view their own profile" ON profiles;

-- Allow all authenticated users to view any profile (needed for social)
CREATE POLICY "Profiles are viewable by authenticated users"
  ON profiles FOR SELECT
  USING (auth.role() = 'authenticated');

-- ---------------------------------------------------------------------------
-- 8. TRIGGERS FOR FOLLOWER COUNTS
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION increment_follow_counts()
RETURNS trigger AS $$
BEGIN
  UPDATE profiles SET following_count = following_count + 1 WHERE id = NEW.follower_id;
  UPDATE profiles SET followers_count = followers_count + 1 WHERE id = NEW.following_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE OR REPLACE FUNCTION decrement_follow_counts()
RETURNS trigger AS $$
BEGIN
  UPDATE profiles SET following_count = GREATEST(following_count - 1, 0) WHERE id = OLD.follower_id;
  UPDATE profiles SET followers_count = GREATEST(followers_count - 1, 0) WHERE id = OLD.following_id;
  RETURN OLD;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

DROP TRIGGER IF EXISTS on_follow_inserted ON follows;
CREATE TRIGGER on_follow_inserted
  AFTER INSERT ON follows
  FOR EACH ROW
  EXECUTE FUNCTION increment_follow_counts();

DROP TRIGGER IF EXISTS on_follow_deleted ON follows;
CREATE TRIGGER on_follow_deleted
  AFTER DELETE ON follows
  FOR EACH ROW
  EXECUTE FUNCTION decrement_follow_counts();

-- ---------------------------------------------------------------------------
-- 9. UPDATE delete_user TO INCLUDE NEW TABLES
-- ---------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION delete_user()
RETURNS void AS $$
BEGIN
  DELETE FROM user_achievements WHERE user_id = auth.uid();
  DELETE FROM follows WHERE follower_id = auth.uid() OR following_id = auth.uid();
  DELETE FROM daily_health_logs WHERE user_id = auth.uid();
  DELETE FROM water_logs WHERE user_id = auth.uid();
  DELETE FROM wellness_completions WHERE user_id = auth.uid();
  DELETE FROM weight_logs WHERE user_id = auth.uid();
  DELETE FROM recipe_likes WHERE user_id = auth.uid();
  DELETE FROM meals WHERE user_id = auth.uid();
  DELETE FROM recipes WHERE author_id = auth.uid();
  DELETE FROM profiles WHERE id = auth.uid();
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;
