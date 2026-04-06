-- Daily Missions table for tracking mission history and perfect days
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
  ON daily_missions
  FOR ALL
  USING (auth.uid() = user_id);

CREATE INDEX idx_daily_missions_user_date
  ON daily_missions(user_id, mission_date);

-- Add perfect_day_count to profiles
ALTER TABLE profiles ADD COLUMN IF NOT EXISTS perfect_day_count INTEGER DEFAULT 0 NOT NULL;
