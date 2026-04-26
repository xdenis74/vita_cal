-- =============================================================================
-- VitaCal Supabase Schema
-- =============================================================================

-- ---------------------------------------------------------------------------
-- 1. PROFILES
-- ---------------------------------------------------------------------------
CREATE TABLE profiles (
  id                  uuid        PRIMARY KEY REFERENCES auth.users ON DELETE CASCADE,
  name                text,
  age                 int,
  weight              numeric,
  height              numeric,
  sex                 text,
  goal                text,
  activity_level      text,
  daily_calorie_target int,
  protein_target      int,
  carbs_target        int,
  fat_target          int,
  current_streak      int         NOT NULL DEFAULT 0,
  longevity_score     int         NOT NULL DEFAULT 50,
  avatar_url          text,
  dietary_preference  text        NOT NULL DEFAULT 'none',
  water_goal_glasses  int         NOT NULL DEFAULT 8,
  meals_per_day       int         NOT NULL DEFAULT 3,
  bio                 text        NOT NULL DEFAULT '',
  followers_count     int         NOT NULL DEFAULT 0,
  following_count     int         NOT NULL DEFAULT 0,
  created_at          timestamptz NOT NULL DEFAULT now(),
  updated_at          timestamptz NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------------
-- 2. MEALS
-- ---------------------------------------------------------------------------
CREATE TABLE meals (
  id              uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         uuid        NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  photo_url       text,
  meal_type       text,
  total_calories  int,
  total_protein   numeric,
  total_carbs     numeric,
  total_fat       numeric,
  health_score    int,
  ai_tip          text,
  proverb_key     text,
  logged_at       timestamptz NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------------
-- 3. MEAL_ITEMS
-- ---------------------------------------------------------------------------
CREATE TABLE meal_items (
  id       uuid    PRIMARY KEY DEFAULT gen_random_uuid(),
  meal_id  uuid    NOT NULL REFERENCES meals ON DELETE CASCADE,
  name     text,
  quantity text,
  calories int,
  protein  numeric,
  carbs    numeric,
  fat      numeric
);

-- ---------------------------------------------------------------------------
-- 4. RECIPES
-- ---------------------------------------------------------------------------
CREATE TABLE recipes (
  id                   uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  author_id            uuid        NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  author_name          text,
  title                text,
  photo_url            text,
  ingredients          jsonb,
  steps                jsonb,
  prep_time_minutes    int,
  servings             int,
  calories_per_serving int,
  protein              numeric,
  carbs                numeric,
  fat                  numeric,
  category             text,
  tags                 text[],
  is_public            boolean     NOT NULL DEFAULT true,
  likes_count          int         NOT NULL DEFAULT 0,
  is_verified          boolean     NOT NULL DEFAULT false,
  created_at           timestamptz NOT NULL DEFAULT now()
);

-- ---------------------------------------------------------------------------
-- 5. RECIPE_LIKES
-- ---------------------------------------------------------------------------
CREATE TABLE recipe_likes (
  user_id   uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  recipe_id uuid NOT NULL REFERENCES recipes  ON DELETE CASCADE,
  PRIMARY KEY (user_id, recipe_id)
);

-- ---------------------------------------------------------------------------
-- 6. WELLNESS_COMPLETIONS
-- ---------------------------------------------------------------------------
CREATE TABLE wellness_completions (
  id              uuid PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id         uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  exercise_id     text NOT NULL,
  completed_date  date NOT NULL DEFAULT current_date,
  UNIQUE (user_id, exercise_id, completed_date)
);

-- ---------------------------------------------------------------------------
-- 7. WEIGHT_LOGS
-- ---------------------------------------------------------------------------
CREATE TABLE weight_logs (
  id        uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id   uuid        NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  weight    numeric     NOT NULL,
  logged_at timestamptz NOT NULL DEFAULT now()
);


-- ---------------------------------------------------------------------------
-- 8. WATER_LOGS
-- ---------------------------------------------------------------------------
CREATE TABLE water_logs (
  id        uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id   uuid        NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  glasses   int         NOT NULL DEFAULT 0,
  target    int         NOT NULL DEFAULT 8,
  log_date  date        NOT NULL DEFAULT current_date,
  UNIQUE (user_id, log_date)
);

-- ---------------------------------------------------------------------------
-- 9. DAILY_HEALTH_LOGS
-- ---------------------------------------------------------------------------
CREATE TABLE daily_health_logs (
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


-- ---------------------------------------------------------------------------
-- 10. FOLLOWS
-- ---------------------------------------------------------------------------
CREATE TABLE follows (
  follower_id   uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  following_id  uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  created_at    timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (follower_id, following_id),
  CHECK (follower_id != following_id)
);

-- ---------------------------------------------------------------------------
-- 11. USER_ACHIEVEMENTS
-- ---------------------------------------------------------------------------
CREATE TABLE user_achievements (
  user_id          uuid NOT NULL REFERENCES auth.users ON DELETE CASCADE,
  achievement_key  text NOT NULL,
  unlocked_at      timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, achievement_key)
);


-- =============================================================================
-- INDEXES (for common query patterns)
-- =============================================================================
CREATE INDEX idx_meals_user_id        ON meals (user_id);
CREATE INDEX idx_meals_logged_at      ON meals (logged_at);
CREATE INDEX idx_meal_items_meal_id   ON meal_items (meal_id);
CREATE INDEX idx_recipes_author_id    ON recipes (author_id);
CREATE INDEX idx_recipes_category     ON recipes (category);
CREATE INDEX idx_recipe_likes_recipe  ON recipe_likes (recipe_id);
CREATE INDEX idx_wellness_user_date   ON wellness_completions (user_id, completed_date);
CREATE INDEX idx_weight_logs_user     ON weight_logs (user_id);
CREATE INDEX idx_water_logs_user_date ON water_logs (user_id, log_date);
CREATE INDEX idx_daily_health_user_date ON daily_health_logs (user_id, log_date);
CREATE INDEX idx_follows_follower  ON follows (follower_id);
CREATE INDEX idx_follows_following ON follows (following_id);
CREATE INDEX idx_achievements_user ON user_achievements (user_id);


-- =============================================================================
-- TRIGGER: auto-update updated_at on profiles
-- =============================================================================
CREATE OR REPLACE FUNCTION handle_updated_at()
RETURNS trigger AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER on_profiles_updated
  BEFORE UPDATE ON profiles
  FOR EACH ROW
  EXECUTE FUNCTION handle_updated_at();


-- =============================================================================
-- FUNCTIONS: increment / decrement likes_count on recipe_likes changes
-- =============================================================================
CREATE OR REPLACE FUNCTION increment_recipe_likes()
RETURNS trigger AS $$
BEGIN
  UPDATE recipes
     SET likes_count = likes_count + 1
   WHERE id = NEW.recipe_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE OR REPLACE FUNCTION decrement_recipe_likes()
RETURNS trigger AS $$
BEGIN
  UPDATE recipes
     SET likes_count = GREATEST(likes_count - 1, 0)
   WHERE id = OLD.recipe_id;
  RETURN OLD;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

CREATE TRIGGER on_recipe_like_inserted
  AFTER INSERT ON recipe_likes
  FOR EACH ROW
  EXECUTE FUNCTION increment_recipe_likes();

CREATE TRIGGER on_recipe_like_deleted
  AFTER DELETE ON recipe_likes
  FOR EACH ROW
  EXECUTE FUNCTION decrement_recipe_likes();


-- =============================================================================
-- ROW LEVEL SECURITY
-- =============================================================================

-- ---- profiles ---------------------------------------------------------------
ALTER TABLE profiles ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Profiles are viewable by authenticated users"
  ON profiles FOR SELECT
  USING (auth.role() = 'authenticated');

CREATE POLICY "Users can insert their own profile"
  ON profiles FOR INSERT
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can update their own profile"
  ON profiles FOR UPDATE
  USING (auth.uid() = id)
  WITH CHECK (auth.uid() = id);

CREATE POLICY "Users can delete their own profile"
  ON profiles FOR DELETE
  USING (auth.uid() = id);

-- ---- meals ------------------------------------------------------------------
ALTER TABLE meals ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own meals"
  ON meals FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own meals"
  ON meals FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own meals"
  ON meals FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own meals"
  ON meals FOR DELETE
  USING (auth.uid() = user_id);

-- ---- meal_items -------------------------------------------------------------
ALTER TABLE meal_items ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own meal items"
  ON meal_items FOR SELECT
  USING (
    EXISTS (
      SELECT 1 FROM meals WHERE meals.id = meal_items.meal_id AND meals.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can insert items for their own meals"
  ON meal_items FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM meals WHERE meals.id = meal_items.meal_id AND meals.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can update items for their own meals"
  ON meal_items FOR UPDATE
  USING (
    EXISTS (
      SELECT 1 FROM meals WHERE meals.id = meal_items.meal_id AND meals.user_id = auth.uid()
    )
  )
  WITH CHECK (
    EXISTS (
      SELECT 1 FROM meals WHERE meals.id = meal_items.meal_id AND meals.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can delete items for their own meals"
  ON meal_items FOR DELETE
  USING (
    EXISTS (
      SELECT 1 FROM meals WHERE meals.id = meal_items.meal_id AND meals.user_id = auth.uid()
    )
  );

-- ---- recipes ----------------------------------------------------------------
ALTER TABLE recipes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Recipes are publicly readable"
  ON recipes FOR SELECT
  USING (true);

CREATE POLICY "Users can insert their own recipes"
  ON recipes FOR INSERT
  WITH CHECK (auth.uid() = author_id);

CREATE POLICY "Users can update their own recipes"
  ON recipes FOR UPDATE
  USING (auth.uid() = author_id)
  WITH CHECK (auth.uid() = author_id);

CREATE POLICY "Users can delete their own recipes"
  ON recipes FOR DELETE
  USING (auth.uid() = author_id);

-- ---- recipe_likes -----------------------------------------------------------
ALTER TABLE recipe_likes ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own likes"
  ON recipe_likes FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own likes"
  ON recipe_likes FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own likes"
  ON recipe_likes FOR DELETE
  USING (auth.uid() = user_id);

-- ---- wellness_completions ---------------------------------------------------
ALTER TABLE wellness_completions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own completions"
  ON wellness_completions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own completions"
  ON wellness_completions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own completions"
  ON wellness_completions FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own completions"
  ON wellness_completions FOR DELETE
  USING (auth.uid() = user_id);

-- ---- weight_logs ------------------------------------------------------------
ALTER TABLE weight_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own weight logs"
  ON weight_logs FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own weight logs"
  ON weight_logs FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own weight logs"
  ON weight_logs FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own weight logs"
  ON weight_logs FOR DELETE
  USING (auth.uid() = user_id);

-- =============================================================================
-- TRIGGERS: follow counts on profiles
-- =============================================================================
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

CREATE TRIGGER on_follow_inserted
  AFTER INSERT ON follows
  FOR EACH ROW
  EXECUTE FUNCTION increment_follow_counts();

CREATE TRIGGER on_follow_deleted
  AFTER DELETE ON follows
  FOR EACH ROW
  EXECUTE FUNCTION decrement_follow_counts();


-- =============================================================================
-- FUNCTION: delete_user (for account deletion from client)
-- =============================================================================
CREATE OR REPLACE FUNCTION delete_user()
RETURNS void AS $$
DECLARE
  _uid uuid := auth.uid();
BEGIN
  -- Delete all user data in dependency order
  DELETE FROM user_achievements     WHERE user_id        = _uid;
  DELETE FROM follows                WHERE follower_id    = _uid OR following_id = _uid;
  DELETE FROM daily_health_logs      WHERE user_id        = _uid;
  DELETE FROM water_logs             WHERE user_id        = _uid;
  DELETE FROM wellness_completions   WHERE user_id        = _uid;
  DELETE FROM weight_logs            WHERE user_id        = _uid;
  DELETE FROM recipe_likes           WHERE user_id        = _uid;
  DELETE FROM meals                  WHERE user_id        = _uid;
  DELETE FROM recipes                WHERE author_id      = _uid;
  DELETE FROM user_subscriptions     WHERE user_id        = _uid;
  DELETE FROM profiles               WHERE id             = _uid;

  -- Hard-delete the auth user so Apple account-deletion requirement is met.
  -- SECURITY DEFINER + SET search_path = '' lets us reach auth schema.
  DELETE FROM auth.users WHERE id = _uid;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER SET search_path = '';


-- ---- water_logs ---------------------------------------------------------------
ALTER TABLE water_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own water logs"
  ON water_logs FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own water logs"
  ON water_logs FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own water logs"
  ON water_logs FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own water logs"
  ON water_logs FOR DELETE
  USING (auth.uid() = user_id);

-- ---- daily_health_logs --------------------------------------------------------
ALTER TABLE daily_health_logs ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own health logs"
  ON daily_health_logs FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own health logs"
  ON daily_health_logs FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own health logs"
  ON daily_health_logs FOR UPDATE
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own health logs"
  ON daily_health_logs FOR DELETE
  USING (auth.uid() = user_id);

-- ---- follows -----------------------------------------------------------------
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

-- ---- user_achievements -------------------------------------------------------
ALTER TABLE user_achievements ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view their own achievements"
  ON user_achievements FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own achievements"
  ON user_achievements FOR INSERT
  WITH CHECK (auth.uid() = user_id);
