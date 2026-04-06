-- Meal patterns table: stores recurring meal habits for predictive suggestions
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
CREATE POLICY "Users manage own patterns" ON meal_patterns FOR ALL USING (auth.uid() = user_id);
CREATE INDEX idx_meal_patterns_user ON meal_patterns(user_id, meal_type);

-- Food corrections table: stores user corrections to AI estimates for learning
CREATE TABLE IF NOT EXISTS food_corrections (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  original_text TEXT NOT NULL,
  corrected_text TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE food_corrections ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own corrections" ON food_corrections FOR ALL USING (auth.uid() = user_id);
