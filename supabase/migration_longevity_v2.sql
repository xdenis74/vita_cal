-- ============================================
-- LONGEVITY SCORE V2
-- Add strength/gym fields to daily_health_logs
-- ============================================

ALTER TABLE daily_health_logs ADD COLUMN IF NOT EXISTS gym_session_today BOOLEAN DEFAULT false;
ALTER TABLE daily_health_logs ADD COLUMN IF NOT EXISTS gym_volume_today NUMERIC DEFAULT 0;
ALTER TABLE daily_health_logs ADD COLUMN IF NOT EXISTS gym_sessions_this_week INT DEFAULT 0;
ALTER TABLE daily_health_logs ADD COLUMN IF NOT EXISTS score_strength NUMERIC DEFAULT 0;
