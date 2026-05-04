-- ════════════════════════════════════════════════════════════
-- Recipe likes table + likes_count trigger
-- (idempotent — safe to run even if partially applied)
-- ════════════════════════════════════════════════════════════

-- Table
CREATE TABLE IF NOT EXISTS public.recipe_likes (
  user_id    uuid NOT NULL REFERENCES auth.users(id)    ON DELETE CASCADE,
  recipe_id  uuid NOT NULL REFERENCES public.recipes(id) ON DELETE CASCADE,
  created_at timestamptz NOT NULL DEFAULT now(),
  PRIMARY KEY (user_id, recipe_id)
);

-- Ensure recipes.likes_count column exists
ALTER TABLE public.recipes ADD COLUMN IF NOT EXISTS likes_count int NOT NULL DEFAULT 0;

-- RLS
ALTER TABLE public.recipe_likes ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Anyone can view recipe likes" ON public.recipe_likes;
CREATE POLICY "Anyone can view recipe likes"
  ON public.recipe_likes FOR SELECT
  USING (true);

DROP POLICY IF EXISTS "Users can like recipes" ON public.recipe_likes;
CREATE POLICY "Users can like recipes"
  ON public.recipe_likes FOR INSERT
  WITH CHECK (auth.uid() = user_id);

DROP POLICY IF EXISTS "Users can unlike recipes" ON public.recipe_likes;
CREATE POLICY "Users can unlike recipes"
  ON public.recipe_likes FOR DELETE
  USING (auth.uid() = user_id);

-- Indexes
CREATE INDEX IF NOT EXISTS idx_recipe_likes_recipe
  ON public.recipe_likes (recipe_id);

CREATE INDEX IF NOT EXISTS idx_recipe_likes_user
  ON public.recipe_likes (user_id);

-- Trigger functions (idempotent CREATE OR REPLACE)
CREATE OR REPLACE FUNCTION public.increment_recipe_likes()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  UPDATE public.recipes SET likes_count = likes_count + 1 WHERE id = NEW.recipe_id;
  RETURN NEW;
END;
$$;

CREATE OR REPLACE FUNCTION public.decrement_recipe_likes()
RETURNS trigger LANGUAGE plpgsql SECURITY DEFINER AS $$
BEGIN
  UPDATE public.recipes SET likes_count = GREATEST(likes_count - 1, 0) WHERE id = OLD.recipe_id;
  RETURN OLD;
END;
$$;

-- Triggers (drop first so re-running is safe)
DROP TRIGGER IF EXISTS on_recipe_like_inserted ON public.recipe_likes;
CREATE TRIGGER on_recipe_like_inserted
  AFTER INSERT ON public.recipe_likes
  FOR EACH ROW EXECUTE FUNCTION public.increment_recipe_likes();

DROP TRIGGER IF EXISTS on_recipe_like_deleted ON public.recipe_likes;
CREATE TRIGGER on_recipe_like_deleted
  AFTER DELETE ON public.recipe_likes
  FOR EACH ROW EXECUTE FUNCTION public.decrement_recipe_likes();
