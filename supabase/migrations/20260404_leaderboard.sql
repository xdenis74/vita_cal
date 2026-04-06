-- ============================================================
-- Leaderboard & Community Feature Migration
-- 2026-04-04
-- ============================================================

-- ── 1. Create ALL tables first ──

CREATE TABLE IF NOT EXISTS community_groups (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT,
  avatar_url TEXT,
  created_by UUID REFERENCES auth.users(id) NOT NULL,
  invite_code TEXT UNIQUE NOT NULL DEFAULT substr(md5(random()::text), 1, 8),
  max_members INT DEFAULT 20,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS group_members (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  group_id UUID REFERENCES community_groups(id) ON DELETE CASCADE NOT NULL,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  role TEXT DEFAULT 'member' CHECK (role IN ('admin', 'member')),
  joined_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(group_id, user_id)
);

CREATE TABLE IF NOT EXISTS challenges (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  group_id UUID REFERENCES community_groups(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  description TEXT,
  challenge_type TEXT NOT NULL CHECK (challenge_type IN ('steps', 'exercises', 'longevity', 'streak', 'calories', 'water')),
  target_value INT,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  is_global BOOLEAN DEFAULT false,
  created_by UUID REFERENCES auth.users(id),
  created_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS challenge_participants (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  challenge_id UUID REFERENCES challenges(id) ON DELETE CASCADE NOT NULL,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  current_value INT DEFAULT 0,
  completed BOOLEAN DEFAULT false,
  joined_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE(challenge_id, user_id)
);

-- ── 2. Enable RLS on all tables ──

ALTER TABLE community_groups ENABLE ROW LEVEL SECURITY;
ALTER TABLE group_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE challenges ENABLE ROW LEVEL SECURITY;
ALTER TABLE challenge_participants ENABLE ROW LEVEL SECURITY;

-- ── 3. Policies for community_groups ──

CREATE POLICY "Anyone can read groups"
  ON community_groups FOR SELECT
  TO authenticated
  USING (true);

CREATE POLICY "Users can create groups"
  ON community_groups FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = created_by);

CREATE POLICY "Creator can update group"
  ON community_groups FOR UPDATE
  TO authenticated
  USING (auth.uid() = created_by)
  WITH CHECK (auth.uid() = created_by);

CREATE POLICY "Creator can delete group"
  ON community_groups FOR DELETE
  TO authenticated
  USING (auth.uid() = created_by);

-- ── 4. Policies for group_members ──

CREATE POLICY "Members can view group members"
  ON group_members FOR SELECT
  TO authenticated
  USING (
    group_id IN (
      SELECT gm.group_id FROM group_members gm WHERE gm.user_id = auth.uid()
    )
  );

CREATE POLICY "Users can join groups"
  ON group_members FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can leave groups"
  ON group_members FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

CREATE POLICY "Admins can remove members"
  ON group_members FOR DELETE
  TO authenticated
  USING (
    group_id IN (
      SELECT gm.group_id FROM group_members gm
      WHERE gm.user_id = auth.uid() AND gm.role = 'admin'
    )
  );

-- ── 5. Policies for challenges ──

CREATE POLICY "Anyone can view global challenges"
  ON challenges FOR SELECT
  TO authenticated
  USING (is_global = true);

CREATE POLICY "Members can view group challenges"
  ON challenges FOR SELECT
  TO authenticated
  USING (
    group_id IN (
      SELECT gm.group_id FROM group_members gm WHERE gm.user_id = auth.uid()
    )
  );

CREATE POLICY "Participants can view challenges"
  ON challenges FOR SELECT
  TO authenticated
  USING (
    id IN (
      SELECT cp.challenge_id FROM challenge_participants cp WHERE cp.user_id = auth.uid()
    )
  );

CREATE POLICY "Members can create group challenges"
  ON challenges FOR INSERT
  TO authenticated
  WITH CHECK (
    auth.uid() = created_by
    AND (
      is_global = false
      AND group_id IN (
        SELECT gm.group_id FROM group_members gm WHERE gm.user_id = auth.uid()
      )
    )
  );

CREATE POLICY "Creator can update challenge"
  ON challenges FOR UPDATE
  TO authenticated
  USING (auth.uid() = created_by)
  WITH CHECK (auth.uid() = created_by);

CREATE POLICY "Creator can delete challenge"
  ON challenges FOR DELETE
  TO authenticated
  USING (auth.uid() = created_by);

-- ── 6. Policies for challenge_participants ──

CREATE POLICY "Can view challenge participants"
  ON challenge_participants FOR SELECT
  TO authenticated
  USING (
    challenge_id IN (
      SELECT cp.challenge_id FROM challenge_participants cp WHERE cp.user_id = auth.uid()
    )
    OR challenge_id IN (
      SELECT c.id FROM challenges c WHERE c.is_global = true
    )
    OR challenge_id IN (
      SELECT c.id FROM challenges c
      WHERE c.group_id IN (
        SELECT gm.group_id FROM group_members gm WHERE gm.user_id = auth.uid()
      )
    )
  );

CREATE POLICY "Users can join challenges"
  ON challenge_participants FOR INSERT
  TO authenticated
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own progress"
  ON challenge_participants FOR UPDATE
  TO authenticated
  USING (auth.uid() = user_id)
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can leave challenges"
  ON challenge_participants FOR DELETE
  TO authenticated
  USING (auth.uid() = user_id);

-- ── 7. Indexes ──

CREATE INDEX IF NOT EXISTS idx_group_members_group_id ON group_members(group_id);
CREATE INDEX IF NOT EXISTS idx_group_members_user_id ON group_members(user_id);
CREATE INDEX IF NOT EXISTS idx_challenges_group_id ON challenges(group_id);
CREATE INDEX IF NOT EXISTS idx_challenges_dates ON challenges(start_date, end_date);
CREATE INDEX IF NOT EXISTS idx_challenges_is_global ON challenges(is_global) WHERE is_global = true;
CREATE INDEX IF NOT EXISTS idx_challenge_participants_challenge_id ON challenge_participants(challenge_id);
CREATE INDEX IF NOT EXISTS idx_challenge_participants_user_id ON challenge_participants(user_id);
CREATE INDEX IF NOT EXISTS idx_community_groups_invite_code ON community_groups(invite_code);
CREATE INDEX IF NOT EXISTS idx_community_groups_created_by ON community_groups(created_by);

-- Leaderboard query indexes on profiles
CREATE INDEX IF NOT EXISTS idx_profiles_longevity_score ON profiles(longevity_score DESC);
CREATE INDEX IF NOT EXISTS idx_profiles_current_streak ON profiles(current_streak DESC);
CREATE INDEX IF NOT EXISTS idx_profiles_followers_count ON profiles(followers_count DESC);
