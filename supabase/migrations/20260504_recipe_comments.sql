-- ════════════════════════════════════════════════════════════
-- Recipe comments table
-- ════════════════════════════════════════════════════════════

CREATE TABLE IF NOT EXISTS public.recipe_comments (
  id         uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
  recipe_id  uuid        NOT NULL REFERENCES public.recipes(id) ON DELETE CASCADE,
  user_id    uuid        NOT NULL REFERENCES auth.users(id)     ON DELETE CASCADE,
  content    text        NOT NULL CHECK (char_length(content) <= 1000),
  created_at timestamptz NOT NULL DEFAULT now()
);

ALTER TABLE public.recipe_comments ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can view comments"
  ON public.recipe_comments FOR SELECT
  USING (true);

CREATE POLICY "Users can insert own comments"
  ON public.recipe_comments FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete own comments"
  ON public.recipe_comments FOR DELETE
  USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_recipe_comments_recipe
  ON public.recipe_comments (recipe_id, created_at DESC);

CREATE INDEX IF NOT EXISTS idx_recipe_comments_user
  ON public.recipe_comments (user_id);
