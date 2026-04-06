-- Recipe comments
CREATE TABLE IF NOT EXISTS recipe_comments (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  recipe_id UUID REFERENCES recipes(id) ON DELETE CASCADE NOT NULL,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  content TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE recipe_comments ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Anyone can view comments" ON recipe_comments FOR SELECT USING (true);
CREATE POLICY "Users can insert own comments" ON recipe_comments FOR INSERT WITH CHECK (auth.uid() = user_id);
CREATE POLICY "Users can delete own comments" ON recipe_comments FOR DELETE USING (auth.uid() = user_id);
CREATE INDEX idx_recipe_comments_recipe ON recipe_comments(recipe_id, created_at);

-- Add comments_count to recipes
ALTER TABLE recipes ADD COLUMN IF NOT EXISTS comments_count INTEGER DEFAULT 0 NOT NULL;

-- Trigger to update comments_count
CREATE OR REPLACE FUNCTION increment_recipe_comments()
RETURNS trigger AS $$
BEGIN
  UPDATE recipes SET comments_count = comments_count + 1 WHERE id = NEW.recipe_id;
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION decrement_recipe_comments()
RETURNS trigger AS $$
BEGIN
  UPDATE recipes SET comments_count = comments_count - 1 WHERE id = OLD.recipe_id;
  RETURN OLD;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER on_comment_insert AFTER INSERT ON recipe_comments
  FOR EACH ROW EXECUTE FUNCTION increment_recipe_comments();

CREATE TRIGGER on_comment_delete AFTER DELETE ON recipe_comments
  FOR EACH ROW EXECUTE FUNCTION decrement_recipe_comments();

-- Saved/bookmarked recipes
CREATE TABLE IF NOT EXISTS saved_recipes (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  recipe_id UUID REFERENCES recipes(id) ON DELETE CASCADE NOT NULL,
  saved_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, recipe_id)
);

ALTER TABLE saved_recipes ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own saves" ON saved_recipes FOR ALL USING (auth.uid() = user_id);
CREATE INDEX idx_saved_recipes_user ON saved_recipes(user_id);

-- Activity feed
CREATE TABLE IF NOT EXISTS activity_feed (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  actor_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  action_type TEXT NOT NULL, -- 'like', 'comment', 'follow', 'recipe'
  target_id UUID, -- recipe_id or user_id depending on action
  target_name TEXT, -- recipe name or user name for display
  read BOOLEAN DEFAULT false NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE activity_feed ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users view own feed" ON activity_feed FOR SELECT USING (auth.uid() = user_id);
CREATE POLICY "Authenticated users can insert" ON activity_feed FOR INSERT WITH CHECK (auth.role() = 'authenticated');
CREATE POLICY "Users can update own feed" ON activity_feed FOR UPDATE USING (auth.uid() = user_id);
CREATE INDEX idx_activity_feed_user ON activity_feed(user_id, created_at DESC);

-- Blocked users
CREATE TABLE IF NOT EXISTS blocked_users (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  blocked_user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE(user_id, blocked_user_id)
);

ALTER TABLE blocked_users ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own blocks" ON blocked_users FOR ALL USING (auth.uid() = user_id);

-- Content reports
CREATE TABLE IF NOT EXISTS content_reports (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  reporter_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  content_type TEXT NOT NULL, -- 'recipe', 'comment', 'user'
  content_id UUID NOT NULL,
  reason TEXT NOT NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE content_reports ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users can report" ON content_reports FOR INSERT WITH CHECK (auth.uid() = reporter_id);
