CREATE TABLE IF NOT EXISTS monthly_snapshots (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  month TEXT NOT NULL, -- Format: YYYY-MM
  snapshot_data JSONB NOT NULL DEFAULT '{}',
  generated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, month)
);

ALTER TABLE monthly_snapshots ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can manage own snapshots" ON monthly_snapshots FOR ALL USING (auth.uid() = user_id);
CREATE INDEX idx_monthly_snapshots_user ON monthly_snapshots(user_id, month);
