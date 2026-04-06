-- Track mystery badge unlocks
CREATE TABLE IF NOT EXISTS mystery_badge_unlocks (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  badge_id TEXT NOT NULL,
  unlocked_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, badge_id)
);

ALTER TABLE mystery_badge_unlocks ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can manage own mystery badges" ON mystery_badge_unlocks FOR ALL USING (auth.uid() = user_id);
