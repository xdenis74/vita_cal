-- Migration: fix delete_user to fully remove auth user (Apple compliance)
-- Run this in Supabase SQL Editor (Dashboard → SQL Editor → New query)
-- Required: Apple App Store guidelines mandate complete account deletion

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

-- Grant execute to authenticated users
GRANT EXECUTE ON FUNCTION delete_user() TO authenticated;
