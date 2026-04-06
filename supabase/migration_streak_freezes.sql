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
CREATE POLICY "Users can manage own streak freezes" ON streak_freezes FOR ALL USING (auth.uid() = user_id);
CREATE INDEX idx_streak_freezes_user_id ON streak_freezes(user_id);

-- Add longest_streak to profiles
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS longest_streak INTEGER DEFAULT 0 NOT NULL;
