-- ════════════════════════════════════════════════════════════
-- Daily scan limit tracking
-- Note: The Flutter app uses the existing `user_subscriptions`
-- table (scan_count + scan_date columns) for the same purpose.
-- This table is an alternative normalised design Denis can use
-- if he wants a separate audit trail per calendar day.
-- ════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.daily_scan_usage (
  user_id  uuid  NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
  scan_date date  NOT NULL DEFAULT CURRENT_DATE,
  count    int   NOT NULL DEFAULT 0,
  PRIMARY KEY (user_id, scan_date)
);

ALTER TABLE public.daily_scan_usage ENABLE ROW LEVEL SECURITY;

CREATE POLICY "users see own scan usage" ON public.daily_scan_usage
  FOR ALL
  USING  (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_daily_scan_usage_user_date
  ON public.daily_scan_usage (user_id, scan_date DESC);

-- Helper function: upsert +1 for today
CREATE OR REPLACE FUNCTION public.increment_daily_scan(p_user_id uuid)
RETURNS int
LANGUAGE plpgsql
SECURITY DEFINER
AS $$
DECLARE
  new_count int;
BEGIN
  INSERT INTO public.daily_scan_usage (user_id, scan_date, count)
  VALUES (p_user_id, CURRENT_DATE, 1)
  ON CONFLICT (user_id, scan_date) DO UPDATE
    SET count = daily_scan_usage.count + 1
  RETURNING count INTO new_count;
  RETURN new_count;
END;
$$;
