-- ============================================
-- GYM TRACKING SYSTEM
-- Full workout tracking (exercises, templates, sessions, sets, PRs)
-- ============================================

-- 1. EXERCISE LIBRARY
CREATE TABLE IF NOT EXISTS exercise_library (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  name_en TEXT,
  muscle_group TEXT NOT NULL CHECK (muscle_group IN ('chest', 'back', 'shoulders', 'biceps', 'triceps', 'legs', 'core', 'cardio', 'full_body')),
  equipment TEXT DEFAULT 'bodyweight' CHECK (equipment IN ('barbell', 'dumbbell', 'machine', 'cable', 'bodyweight', 'kettlebell', 'band')),
  instructions TEXT,
  is_custom BOOLEAN DEFAULT false,
  created_by UUID REFERENCES auth.users(id) ON DELETE SET NULL,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE exercise_library ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Anyone can read exercises"
  ON exercise_library FOR SELECT USING (true);

CREATE POLICY "Users can insert own custom exercises"
  ON exercise_library FOR INSERT WITH CHECK (is_custom = true AND auth.uid() = created_by);

CREATE POLICY "Users can update own custom exercises"
  ON exercise_library FOR UPDATE USING (is_custom = true AND auth.uid() = created_by);

CREATE POLICY "Users can delete own custom exercises"
  ON exercise_library FOR DELETE USING (is_custom = true AND auth.uid() = created_by);

CREATE INDEX IF NOT EXISTS idx_exercise_library_muscle_group ON exercise_library(muscle_group);

-- 2. WORKOUT TEMPLATES
CREATE TABLE IF NOT EXISTS workout_templates (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  description TEXT,
  folder TEXT,
  exercises JSONB NOT NULL DEFAULT '[]',
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  updated_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE workout_templates ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users manage own templates"
  ON workout_templates FOR ALL USING (auth.uid() = user_id);

-- 3. WORKOUT SESSIONS
CREATE TABLE IF NOT EXISTS workout_sessions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  template_id UUID REFERENCES workout_templates(id) ON DELETE SET NULL,
  name TEXT NOT NULL,
  started_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  finished_at TIMESTAMPTZ,
  duration_seconds INT,
  total_volume NUMERIC,
  total_sets INT DEFAULT 0,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE workout_sessions ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users manage own sessions"
  ON workout_sessions FOR ALL USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_workout_sessions_user_date ON workout_sessions(user_id, started_at DESC);

-- 4. WORKOUT SETS
CREATE TABLE IF NOT EXISTS workout_sets (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  session_id UUID REFERENCES workout_sessions(id) ON DELETE CASCADE NOT NULL,
  exercise_id UUID REFERENCES exercise_library(id) NOT NULL,
  set_number INT NOT NULL,
  set_type TEXT DEFAULT 'normal' CHECK (set_type IN ('normal', 'warmup', 'dropset', 'failure')),
  weight NUMERIC,
  reps INT,
  duration_seconds INT,
  is_completed BOOLEAN DEFAULT false,
  is_pr BOOLEAN DEFAULT false,
  notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE workout_sets ENABLE ROW LEVEL SECURITY;

-- RLS via join: users can only manage sets belonging to their own sessions
CREATE POLICY "Users manage own sets"
  ON workout_sets FOR ALL
  USING (
    EXISTS (
      SELECT 1 FROM workout_sessions ws
      WHERE ws.id = workout_sets.session_id
      AND ws.user_id = auth.uid()
    )
  );

CREATE INDEX IF NOT EXISTS idx_workout_sets_session_exercise ON workout_sets(session_id, exercise_id);

-- 5. PERSONAL RECORDS
CREATE TABLE IF NOT EXISTS personal_records (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  exercise_id UUID REFERENCES exercise_library(id) NOT NULL,
  rep_count INT NOT NULL,
  weight NUMERIC NOT NULL,
  achieved_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  session_id UUID REFERENCES workout_sessions(id) ON DELETE SET NULL,
  UNIQUE (user_id, exercise_id, rep_count)
);

ALTER TABLE personal_records ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users manage own PRs"
  ON personal_records FOR ALL USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_personal_records_user_exercise ON personal_records(user_id, exercise_id);

-- ============================================
-- AUTO-UPDATE updated_at FOR TEMPLATES
-- ============================================
CREATE OR REPLACE FUNCTION update_workout_template_timestamp()
RETURNS trigger AS $$
BEGIN
  NEW.updated_at = NOW();
  RETURN NEW;
END;
$$ LANGUAGE plpgsql;

DROP TRIGGER IF EXISTS trg_workout_template_updated ON workout_templates;
CREATE TRIGGER trg_workout_template_updated
  BEFORE UPDATE ON workout_templates
  FOR EACH ROW EXECUTE FUNCTION update_workout_template_timestamp();

-- ============================================
-- DEFAULT EXERCISE LIBRARY (Romanian)
-- ============================================

INSERT INTO exercise_library (name, name_en, muscle_group, equipment, is_custom) VALUES
-- CHEST (piept)
('Impins cu bara pe banca orizontala', 'Barbell Bench Press', 'chest', 'barbell', false),
('Impins cu bara inclinat', 'Incline Barbell Bench Press', 'chest', 'barbell', false),
('Impins cu bara declinat', 'Decline Barbell Bench Press', 'chest', 'barbell', false),
('Impins cu gantere pe banca orizontala', 'Dumbbell Bench Press', 'chest', 'dumbbell', false),
('Impins cu gantere inclinat', 'Incline Dumbbell Press', 'chest', 'dumbbell', false),
('Fluturari cu gantere', 'Dumbbell Flyes', 'chest', 'dumbbell', false),
('Fluturari cu gantere inclinat', 'Incline Dumbbell Flyes', 'chest', 'dumbbell', false),
('Crossover la cablu', 'Cable Crossover', 'chest', 'cable', false),
('Flotari', 'Push-ups', 'chest', 'bodyweight', false),
('Impins la aparat (Chest Press)', 'Machine Chest Press', 'chest', 'machine', false),

-- BACK (spate)
('Tractiuni (Pull-ups)', 'Pull-ups', 'back', 'bodyweight', false),
('Tractiuni cu priza inversa (Chin-ups)', 'Chin-ups', 'back', 'bodyweight', false),
('Ramat cu bara', 'Barbell Row', 'back', 'barbell', false),
('Ramat cu gantera', 'Dumbbell Row', 'back', 'dumbbell', false),
('Lat Pulldown', 'Lat Pulldown', 'back', 'cable', false),
('Ramat la cablu (Seated Cable Row)', 'Seated Cable Row', 'back', 'cable', false),
('Ramat cu bara T', 'T-Bar Row', 'back', 'barbell', false),
('Hyperextensii', 'Hyperextensions', 'back', 'bodyweight', false),
('Pullover cu gantera', 'Dumbbell Pullover', 'back', 'dumbbell', false),

-- SHOULDERS (umeri)
('Impins militar cu bara', 'Overhead Barbell Press', 'shoulders', 'barbell', false),
('Impins militar cu gantere', 'Overhead Dumbbell Press', 'shoulders', 'dumbbell', false),
('Ridicari laterale cu gantere', 'Lateral Raises', 'shoulders', 'dumbbell', false),
('Ridicari frontale cu gantere', 'Front Raises', 'shoulders', 'dumbbell', false),
('Face Pulls', 'Face Pulls', 'shoulders', 'cable', false),
('Ridicari laterale la cablu', 'Cable Lateral Raises', 'shoulders', 'cable', false),
('Arnold Press', 'Arnold Press', 'shoulders', 'dumbbell', false),
('Shrugs cu gantere', 'Dumbbell Shrugs', 'shoulders', 'dumbbell', false),
('Shrugs cu bara', 'Barbell Shrugs', 'shoulders', 'barbell', false),

-- BICEPS
('Curl cu bara', 'Barbell Curl', 'biceps', 'barbell', false),
('Curl cu gantere', 'Dumbbell Curl', 'biceps', 'dumbbell', false),
('Curl ciocan', 'Hammer Curl', 'biceps', 'dumbbell', false),
('Curl concentrat', 'Concentration Curl', 'biceps', 'dumbbell', false),
('Curl cu bara EZ', 'EZ Bar Curl', 'biceps', 'barbell', false),
('Curl la cablu', 'Cable Curl', 'biceps', 'cable', false),
('Curl pe banca inclinata', 'Incline Dumbbell Curl', 'biceps', 'dumbbell', false),

-- TRICEPS
('Extensii la scripete (Pushdown)', 'Tricep Pushdown', 'triceps', 'cable', false),
('Extensii la scripete cu franghie', 'Rope Pushdown', 'triceps', 'cable', false),
('Dips', 'Dips', 'triceps', 'bodyweight', false),
('Skull Crushers', 'Skull Crushers', 'triceps', 'barbell', false),
('Extensii cu gantera deasupra capului', 'Overhead Dumbbell Extension', 'triceps', 'dumbbell', false),
('Kickbacks cu gantera', 'Dumbbell Kickbacks', 'triceps', 'dumbbell', false),
('Impins cu priza ingusta', 'Close Grip Bench Press', 'triceps', 'barbell', false),

-- LEGS (picioare)
('Genuflexiuni cu bara (Squat)', 'Barbell Squat', 'legs', 'barbell', false),
('Genuflexiuni frontale', 'Front Squat', 'legs', 'barbell', false),
('Presa picioare', 'Leg Press', 'legs', 'machine', false),
('Fandari cu gantere', 'Dumbbell Lunges', 'legs', 'dumbbell', false),
('Fandari cu bara', 'Barbell Lunges', 'legs', 'barbell', false),
('RDL (Romanian Deadlift)', 'Romanian Deadlift', 'legs', 'barbell', false),
('Leg Extension', 'Leg Extension', 'legs', 'machine', false),
('Leg Curl', 'Leg Curl', 'legs', 'machine', false),
('Hip Thrust', 'Hip Thrust', 'legs', 'barbell', false),
('Ridicari pe varfuri (Calf Raises)', 'Calf Raises', 'legs', 'machine', false),
('Hack Squat', 'Hack Squat', 'legs', 'machine', false),
('Bulgarian Split Squat', 'Bulgarian Split Squat', 'legs', 'dumbbell', false),
('Adductori la aparat', 'Hip Adductor Machine', 'legs', 'machine', false),
('Abductori la aparat', 'Hip Abductor Machine', 'legs', 'machine', false),

-- CORE (abdomen)
('Plansa (Plank)', 'Plank', 'core', 'bodyweight', false),
('Crunch-uri', 'Crunches', 'core', 'bodyweight', false),
('Ridicari de picioare suspendat', 'Hanging Leg Raises', 'core', 'bodyweight', false),
('Russian Twists', 'Russian Twists', 'core', 'bodyweight', false),
('Ab Rollout', 'Ab Rollout', 'core', 'bodyweight', false),
('Crunch-uri la cablu', 'Cable Crunches', 'core', 'cable', false),
('Bicycle Crunch', 'Bicycle Crunches', 'core', 'bodyweight', false),

-- CARDIO
('Alergare pe banda', 'Treadmill Running', 'cardio', 'machine', false),
('Bicicleta stationara', 'Stationary Bike', 'cardio', 'machine', false),
('Eliptica', 'Elliptical', 'cardio', 'machine', false),
('Saritura coarda', 'Jump Rope', 'cardio', 'bodyweight', false),
('Rowing (Canotaj)', 'Rowing Machine', 'cardio', 'machine', false),
('Alergare in aer liber', 'Outdoor Running', 'cardio', 'bodyweight', false),

-- FULL BODY
('Indreptari (Deadlift)', 'Deadlift', 'full_body', 'barbell', false),
('Clean & Press', 'Clean and Press', 'full_body', 'barbell', false),
('Burpees', 'Burpees', 'full_body', 'bodyweight', false),
('Kettlebell Swing', 'Kettlebell Swing', 'full_body', 'kettlebell', false),
('Thruster cu gantere', 'Dumbbell Thrusters', 'full_body', 'dumbbell', false),
('Snatch cu bara', 'Barbell Snatch', 'full_body', 'barbell', false)

ON CONFLICT DO NOTHING;
