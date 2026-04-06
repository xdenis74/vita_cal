-- ============================================
-- WORKOUT PROGRAMS SYSTEM
-- Programs, phases, days, exercises, enrollment, logs
-- ============================================

-- 1. WORKOUT PROGRAMS (catalog)
CREATE TABLE IF NOT EXISTS workout_programs (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  name TEXT NOT NULL,
  name_en TEXT,
  description TEXT NOT NULL,
  description_en TEXT,
  goal TEXT NOT NULL,
  gender_target TEXT DEFAULT 'all' CHECK (gender_target IN ('masculin', 'feminin', 'all')),
  difficulty TEXT DEFAULT 'intermediate' CHECK (difficulty IN ('beginner', 'intermediate', 'advanced')),
  duration_weeks INT NOT NULL,
  sessions_per_week INT NOT NULL,
  equipment_needed TEXT[] DEFAULT '{}',
  image_url TEXT,
  tags TEXT[] DEFAULT '{}',
  is_active BOOLEAN DEFAULT true,
  sort_order INT DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT NOW() NOT NULL
);

ALTER TABLE workout_programs ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Anyone can read programs" ON workout_programs FOR SELECT USING (true);

-- 2. PROGRAM PHASES
CREATE TABLE IF NOT EXISTS program_phases (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  program_id UUID REFERENCES workout_programs(id) ON DELETE CASCADE NOT NULL,
  name TEXT NOT NULL,
  name_en TEXT,
  phase_number INT NOT NULL,
  duration_weeks INT NOT NULL,
  description TEXT,
  UNIQUE (program_id, phase_number)
);

ALTER TABLE program_phases ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Anyone can read phases" ON program_phases FOR SELECT USING (true);

-- 3. PROGRAM DAYS
CREATE TABLE IF NOT EXISTS program_days (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  phase_id UUID REFERENCES program_phases(id) ON DELETE CASCADE NOT NULL,
  day_number INT NOT NULL,
  name TEXT NOT NULL,
  name_en TEXT,
  day_type TEXT DEFAULT 'training' CHECK (day_type IN ('training', 'rest', 'active_recovery', 'cardio')),
  notes TEXT,
  estimated_duration_min INT,
  UNIQUE (phase_id, day_number)
);

ALTER TABLE program_days ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Anyone can read program days" ON program_days FOR SELECT USING (true);

-- 4. PROGRAM EXERCISES
CREATE TABLE IF NOT EXISTS program_exercises (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  program_day_id UUID REFERENCES program_days(id) ON DELETE CASCADE NOT NULL,
  exercise_id UUID REFERENCES exercise_library(id) NOT NULL,
  exercise_order INT NOT NULL,
  target_sets INT NOT NULL DEFAULT 3,
  target_reps TEXT NOT NULL DEFAULT '10',
  target_rpe NUMERIC,
  rest_seconds INT DEFAULT 90,
  superset_group INT,
  notes TEXT,
  notes_en TEXT,
  progression_rule TEXT,
  UNIQUE (program_day_id, exercise_order)
);

ALTER TABLE program_exercises ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Anyone can read program exercises" ON program_exercises FOR SELECT USING (true);

-- 5. USER PROGRAM ENROLLMENT
CREATE TABLE IF NOT EXISTS user_program_enrollment (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE NOT NULL,
  program_id UUID REFERENCES workout_programs(id) ON DELETE CASCADE NOT NULL,
  started_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  current_phase INT DEFAULT 1,
  current_week INT DEFAULT 1,
  current_day INT DEFAULT 1,
  status TEXT DEFAULT 'active' CHECK (status IN ('active', 'paused', 'completed', 'abandoned')),
  completed_at TIMESTAMPTZ,
  notes TEXT
);

ALTER TABLE user_program_enrollment ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own enrollments"
  ON user_program_enrollment FOR ALL USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_user_enrollment_active
  ON user_program_enrollment(user_id, status) WHERE status = 'active';

-- 6. PROGRAM WORKOUT LOG
CREATE TABLE IF NOT EXISTS program_workout_log (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  enrollment_id UUID REFERENCES user_program_enrollment(id) ON DELETE CASCADE NOT NULL,
  session_id UUID REFERENCES workout_sessions(id) ON DELETE SET NULL,
  program_day_id UUID REFERENCES program_days(id) NOT NULL,
  phase_number INT NOT NULL,
  week_number INT NOT NULL,
  day_number INT NOT NULL,
  completed_at TIMESTAMPTZ DEFAULT NOW() NOT NULL,
  UNIQUE (enrollment_id, phase_number, week_number, day_number)
);

ALTER TABLE program_workout_log ENABLE ROW LEVEL SECURITY;
CREATE POLICY "Users manage own program logs"
  ON program_workout_log FOR ALL USING (
    EXISTS (
      SELECT 1 FROM user_program_enrollment e
      WHERE e.id = program_workout_log.enrollment_id
      AND e.user_id = auth.uid()
    )
  );

-- ============================================
-- HELPER: get exercise ID by English name
-- ============================================
CREATE OR REPLACE FUNCTION get_exercise_id(p_name_en TEXT) RETURNS UUID AS $$
  SELECT id FROM exercise_library WHERE name_en = p_name_en LIMIT 1;
$$ LANGUAGE sql STABLE;

-- ============================================
-- SEED: 10 WORKOUT PROGRAMS
-- ============================================

-- ==============================
-- PROGRAM 1: Sculptare Fesieri (12 weeks, 4 days/week, feminin)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000001',
  'Sculptare Fesieri', 'Glute Sculpt',
  'Program complet de 12 saptamani pentru fesieri rotunzi si fermi. Focus pe Hip Thrust, RDL si exercitii de izolare pentru gluteus maximus, medius si minimus.',
  'Complete 12-week program for round, firm glutes. Focus on Hip Thrust, RDL and isolation exercises.',
  'remodelare', 'feminin', 'intermediate', 12, 4,
  ARRAY['barbell', 'dumbbell', 'machine', 'cable', 'band'],
  ARRAY['glute_growth', 'lower_body'],
  1
);

-- Phase 1: Fundatie (weeks 1-4)
INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description)
VALUES ('b0000001-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000001', 'Fundatie', 'Foundation', 1, 4, 'Construim baza cu tehnica corecta si volum moderat');

-- Phase 1, Day 1: Lower Body - Fesieri & Ischiogambieri
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min)
VALUES ('c0000001-0001-0001-0000-000000000001', 'b0000001-0001-0000-0000-000000000001', 1, 'Lower Body - Fesieri & Ischiogambieri', 'Lower Body - Glutes & Hamstrings', 'training', 55);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes, progression_rule) VALUES
('c0000001-0001-0001-0000-000000000001', get_exercise_id('Hip Thrust'), 1, 4, '10-12', 90, 'Strânge fesierii 2 secunde sus. Bara la nivelul soldurilor.', '+2.5kg când faci 4x12'),
('c0000001-0001-0001-0000-000000000001', get_exercise_id('Romanian Deadlift'), 2, 3, '10-12', 90, 'Tine spatele drept, impinge soldul inapoi. Simte intinderea in ischiogambieri.', '+2.5kg când faci 3x12'),
('c0000001-0001-0001-0000-000000000001', get_exercise_id('Bulgarian Split Squat'), 3, 3, '10/picior', 60, 'Piciorul din spate pe banca. Coboară controlat.', '+2kg când faci 3x10 ușor'),
('c0000001-0001-0001-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '12-15', 60, 'Miscare controlata, nu folosi impulsul.', NULL),
('c0000001-0001-0001-0000-000000000001', get_exercise_id('Hip Abductor Machine'), 5, 3, '15-20', 45, 'Strânge afara si tine 1 secunda. Activează gluteus medius.', NULL),
('c0000001-0001-0001-0000-000000000001', get_exercise_id('Glute Bridge'), 6, 3, '15', 45, 'Cu banda elastica deasupra genunchilor. Tine 3 secunde sus.', NULL);

-- Phase 1, Day 2: Upper Body Push
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min)
VALUES ('c0000001-0001-0002-0000-000000000001', 'b0000001-0001-0000-0000-000000000001', 2, 'Upper Body - Push & Core', 'Upper Body - Push & Core', 'training', 45);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000001-0001-0002-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 1, 3, '10-12', 90, 'Pauza scurta la piept, impinge controlat.'),
('c0000001-0001-0002-0000-000000000001', get_exercise_id('Lateral Raises'), 2, 3, '12-15', 60, 'Greutate mica, control maxim. Nu ridica deasupra umerilor.'),
('c0000001-0001-0002-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 3, 3, '10-12', 90, 'Coate la 45 grade, nu le deschide complet.'),
('c0000001-0001-0002-0000-000000000001', get_exercise_id('Tricep Pushdown'), 4, 3, '12-15', 60, 'Coate lipite de corp, extensie completa.'),
('c0000001-0001-0002-0000-000000000001', get_exercise_id('Plank'), 5, 3, '30-45s', 45, 'Abdomen contractat, corp drept ca o scandura.');

-- Phase 1, Day 3: Rest
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min)
VALUES ('c0000001-0001-0003-0000-000000000001', 'b0000001-0001-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL);

-- Phase 1, Day 4: Lower Body - Quad & Fesieri
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min)
VALUES ('c0000001-0001-0004-0000-000000000001', 'b0000001-0001-0000-0000-000000000001', 4, 'Lower Body - Quad & Fesieri', 'Lower Body - Quads & Glutes', 'training', 55);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes, progression_rule) VALUES
('c0000001-0001-0004-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 4, '8-10', 120, 'Coboară pana coapsa e paralela cu solul. Genunchii urmaresc directia degetelor.', '+2.5kg când faci 4x10'),
('c0000001-0001-0004-0000-000000000001', get_exercise_id('Leg Press'), 2, 3, '12-15', 90, 'Picioarele sus pe platforma pt focus fesieri.', NULL),
('c0000001-0001-0004-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 3, 3, '10/picior', 60, 'Pas lung pentru activare fesieri. Genunchiul din spate aproape atinge solul.', NULL),
('c0000001-0001-0004-0000-000000000001', get_exercise_id('Leg Extension'), 4, 3, '12-15', 60, 'Extensie completa, contractie la varf.', NULL),
('c0000001-0001-0004-0000-000000000001', get_exercise_id('Hip Thrust'), 5, 3, '12-15', 60, 'Greutate mai mica, focus pe squeeze si tempo lent.', NULL),
('c0000001-0001-0004-0000-000000000001', get_exercise_id('Calf Raises'), 6, 3, '15-20', 45, 'Intindere completa jos, ridicare completa sus.', NULL);

-- Phase 1, Day 5: Upper Body Pull
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min)
VALUES ('c0000001-0001-0005-0000-000000000001', 'b0000001-0001-0000-0000-000000000001', 5, 'Upper Body - Pull & Core', 'Upper Body - Pull & Core', 'training', 45);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000001-0001-0005-0000-000000000001', get_exercise_id('Lat Pulldown'), 1, 3, '10-12', 90, 'Trage spre piept, nu in spatele gatului. Strânge spatele.'),
('c0000001-0001-0005-0000-000000000001', get_exercise_id('Seated Cable Row'), 2, 3, '10-12', 90, 'Pieptul in fata, trage coatele inapoi.'),
('c0000001-0001-0005-0000-000000000001', get_exercise_id('Face Pulls'), 3, 3, '15', 60, 'Rotatie externa la varf. Excelent pentru postura.'),
('c0000001-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Curl'), 4, 3, '12', 60, 'Alternativ, miscare controlata.'),
('c0000001-0001-0005-0000-000000000001', get_exercise_id('Hanging Leg Raises'), 5, 3, '10-12', 45, 'Ridica genunchii spre piept, nu te balansa.');

-- Phase 1, Day 6-7: Rest
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type) VALUES
('c0000001-0001-0006-0000-000000000001', 'b0000001-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest'),
('c0000001-0001-0007-0000-000000000001', 'b0000001-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest');

-- Phase 2: Constructie (weeks 5-8)
INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description)
VALUES ('b0000001-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000001', 'Constructie', 'Building', 2, 4, 'Crestem volumul si greutatea. Focus pe progressive overload.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000001-0002-0001-0000-000000000001', 'b0000001-0002-0000-0000-000000000001', 1, 'Lower Body - Fesieri Heavy', 'Lower Body - Heavy Glutes', 'training', 60),
('c0000001-0002-0002-0000-000000000001', 'b0000001-0002-0000-0000-000000000001', 2, 'Upper Body Push & Core', 'Upper Body Push & Core', 'training', 50),
('c0000001-0002-0003-0000-000000000001', 'b0000001-0002-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL),
('c0000001-0002-0004-0000-000000000001', 'b0000001-0002-0000-0000-000000000001', 4, 'Lower Body - Volum Fesieri', 'Lower Body - Glute Volume', 'training', 60),
('c0000001-0002-0005-0000-000000000001', 'b0000001-0002-0000-0000-000000000001', 5, 'Upper Body Pull & Core', 'Upper Body Pull & Core', 'training', 50),
('c0000001-0002-0006-0000-000000000001', 'b0000001-0002-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000001-0002-0007-0000-000000000001', 'b0000001-0002-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes, progression_rule) VALUES
-- Day 1 Heavy Glutes
('c0000001-0002-0001-0000-000000000001', get_exercise_id('Hip Thrust'), 1, 4, '8-10', 120, 'Greutate mare, focus pe forta. Pauza 2s sus.', '+2.5kg/sapt'),
('c0000001-0002-0001-0000-000000000001', get_exercise_id('Romanian Deadlift'), 2, 4, '8-10', 90, 'Greutate crescuta fata de faza 1.', '+2.5kg/sapt'),
('c0000001-0002-0001-0000-000000000001', get_exercise_id('Bulgarian Split Squat'), 3, 3, '10/picior', 75, 'Adaugă greutate progresiv.', NULL),
('c0000001-0002-0001-0000-000000000001', get_exercise_id('Leg Curl'), 4, 4, '10-12', 60, 'Set final dropset.', NULL),
('c0000001-0002-0001-0000-000000000001', get_exercise_id('Hip Abductor Machine'), 5, 4, '12-15', 45, 'Creste greutatea fata de faza 1.', NULL),
('c0000001-0002-0001-0000-000000000001', get_exercise_id('Cable Crossover'), 6, 3, '15', 45, 'Kickback la cablu pt fesieri. Cablu jos.', NULL),
-- Day 2 Push
('c0000001-0002-0002-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 1, 4, '8-10', 90, NULL, NULL),
('c0000001-0002-0002-0000-000000000001', get_exercise_id('Lateral Raises'), 2, 4, '12-15', 60, NULL, NULL),
('c0000001-0002-0002-0000-000000000001', get_exercise_id('Arnold Press'), 3, 3, '10-12', 90, NULL, NULL),
('c0000001-0002-0002-0000-000000000001', get_exercise_id('Rope Pushdown'), 4, 3, '12-15', 60, NULL, NULL),
('c0000001-0002-0002-0000-000000000001', get_exercise_id('Plank'), 5, 3, '45-60s', 45, NULL, NULL),
-- Day 4 Volume Glutes
('c0000001-0002-0004-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 4, '10-12', 90, 'Squat profund, focus pe fesieri.', NULL),
('c0000001-0002-0004-0000-000000000001', get_exercise_id('Hip Thrust'), 2, 3, '15', 60, 'Greutate moderata, volum mare.', NULL),
('c0000001-0002-0004-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 3, 3, '12/picior', 60, 'Pas lung.', NULL),
('c0000001-0002-0004-0000-000000000001', get_exercise_id('Leg Press'), 4, 3, '15', 90, 'Picioare sus pe platforma.', NULL),
('c0000001-0002-0004-0000-000000000001', get_exercise_id('Hip Adductor Machine'), 5, 3, '15', 45, NULL, NULL),
('c0000001-0002-0004-0000-000000000001', get_exercise_id('Calf Raises'), 6, 4, '15-20', 45, NULL, NULL),
-- Day 5 Pull
('c0000001-0002-0005-0000-000000000001', get_exercise_id('Pull-ups'), 1, 3, '6-10', 120, 'Cu asistenta daca e nevoie.', NULL),
('c0000001-0002-0005-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 3, '10-12', 90, NULL, NULL),
('c0000001-0002-0005-0000-000000000001', get_exercise_id('Face Pulls'), 3, 3, '15', 60, NULL, NULL),
('c0000001-0002-0005-0000-000000000001', get_exercise_id('Hammer Curl'), 4, 3, '12', 60, NULL, NULL),
('c0000001-0002-0005-0000-000000000001', get_exercise_id('Cable Crunches'), 5, 3, '12-15', 45, NULL, NULL);

-- Phase 3: Intensificare (weeks 9-12)
INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description)
VALUES ('b0000001-0003-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000001', 'Intensificare', 'Intensification', 3, 4, 'Volum maxim saptamanile 9-11, deload saptamana 12.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000001-0003-0001-0000-000000000001', 'b0000001-0003-0000-0000-000000000001', 1, 'Lower Body - Fesieri Intensiv', 'Lower Body - Intensive Glutes', 'training', 65),
('c0000001-0003-0002-0000-000000000001', 'b0000001-0003-0000-0000-000000000001', 2, 'Upper Body & Core', 'Upper Body & Core', 'training', 50),
('c0000001-0003-0003-0000-000000000001', 'b0000001-0003-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL),
('c0000001-0003-0004-0000-000000000001', 'b0000001-0003-0000-0000-000000000001', 4, 'Lower Body - Fesieri & Quad', 'Lower Body - Glutes & Quads', 'training', 65),
('c0000001-0003-0005-0000-000000000001', 'b0000001-0003-0000-0000-000000000001', 5, 'Upper Body & Core', 'Upper Body & Core', 'training', 50),
('c0000001-0003-0006-0000-000000000001', 'b0000001-0003-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000001-0003-0007-0000-000000000001', 'b0000001-0003-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000001-0003-0001-0000-000000000001', get_exercise_id('Hip Thrust'), 1, 5, '6-8', 120, 'Greutate maxima. Ultimul set pana la failure.'),
('c0000001-0003-0001-0000-000000000001', get_exercise_id('Romanian Deadlift'), 2, 4, '8-10', 90, 'Progressive overload maxim.'),
('c0000001-0003-0001-0000-000000000001', get_exercise_id('Bulgarian Split Squat'), 3, 4, '8/picior', 75, 'Cu gantere grele.'),
('c0000001-0003-0001-0000-000000000001', get_exercise_id('Leg Curl'), 4, 4, '10-12', 60, 'Ultimele 2 seturi dropset.'),
('c0000001-0003-0001-0000-000000000001', get_exercise_id('Hip Abductor Machine'), 5, 4, '12-15', 45, 'Greutate mare.'),
('c0000001-0003-0001-0000-000000000001', get_exercise_id('Barbell Lunges'), 6, 3, '10/picior', 60, 'Pas lung, control maxim.'),
-- Day 2
('c0000001-0003-0002-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 1, 4, '8-10', 90, NULL),
('c0000001-0003-0002-0000-000000000001', get_exercise_id('Lateral Raises'), 2, 4, '12-15', 60, NULL),
('c0000001-0003-0002-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 3, 3, '10', 90, NULL),
('c0000001-0003-0002-0000-000000000001', get_exercise_id('Rope Pushdown'), 4, 3, '12-15', 60, NULL),
('c0000001-0003-0002-0000-000000000001', get_exercise_id('Russian Twists'), 5, 3, '20', 45, NULL),
-- Day 4
('c0000001-0003-0004-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 5, '6-8', 120, 'Greutate mare, squat profund.'),
('c0000001-0003-0004-0000-000000000001', get_exercise_id('Hip Thrust'), 2, 4, '10-12', 90, 'Volum moderat dupa squat greu.'),
('c0000001-0003-0004-0000-000000000001', get_exercise_id('Hack Squat'), 3, 3, '10-12', 90, NULL),
('c0000001-0003-0004-0000-000000000001', get_exercise_id('Leg Extension'), 4, 3, '12-15', 60, NULL),
('c0000001-0003-0004-0000-000000000001', get_exercise_id('Hip Adductor Machine'), 5, 3, '15', 45, NULL),
('c0000001-0003-0004-0000-000000000001', get_exercise_id('Calf Raises'), 6, 4, '15-20', 45, NULL),
-- Day 5
('c0000001-0003-0005-0000-000000000001', get_exercise_id('Lat Pulldown'), 1, 4, '8-10', 90, NULL),
('c0000001-0003-0005-0000-000000000001', get_exercise_id('Seated Cable Row'), 2, 4, '10-12', 90, NULL),
('c0000001-0003-0005-0000-000000000001', get_exercise_id('Face Pulls'), 3, 3, '15', 60, NULL),
('c0000001-0003-0005-0000-000000000001', get_exercise_id('EZ Bar Curl'), 4, 3, '10-12', 60, NULL),
('c0000001-0003-0005-0000-000000000001', get_exercise_id('Hanging Leg Raises'), 5, 3, '12-15', 45, NULL);


-- ==============================
-- PROGRAM 2: Upper Body Tonifiere (8 weeks, 3 days/week, feminin)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000002',
  'Upper Body Tonifiere', 'Upper Body Toning',
  'Program de 8 saptamani pentru brate si umeri tonifiati. Greutati moderate, repetari mai multe pentru definire fara volum excesiv.',
  'toning program for toned arms and shoulders with moderate weights and higher reps',
  'remodelare', 'feminin', 'beginner', 8, 3,
  ARRAY['dumbbell', 'cable', 'machine', 'bodyweight'],
  ARRAY['upper_toning', 'arm_toning'],
  2
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description)
VALUES ('b0000002-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000002', 'Tonifiere', 'Toning', 1, 4, 'Greutati moderate, repetari mari, pauze scurte.');
INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description)
VALUES ('b0000002-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000002', 'Definire', 'Definition', 2, 4, 'Crestem intensitatea, adaugam superseturi.');

-- Phase 1 Days
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000002-0001-0001-0000-000000000001', 'b0000002-0001-0000-0000-000000000001', 1, 'Umeri & Brate', 'Shoulders & Arms', 'training', 40),
('c0000002-0001-0002-0000-000000000001', 'b0000002-0001-0000-0000-000000000001', 2, 'Odihna', 'Rest', 'rest', NULL),
('c0000002-0001-0003-0000-000000000001', 'b0000002-0001-0000-0000-000000000001', 3, 'Piept & Spate', 'Chest & Back', 'training', 40),
('c0000002-0001-0004-0000-000000000001', 'b0000002-0001-0000-0000-000000000001', 4, 'Odihna', 'Rest', 'rest', NULL),
('c0000002-0001-0005-0000-000000000001', 'b0000002-0001-0000-0000-000000000001', 5, 'Full Upper Body', 'Full Upper Body', 'training', 45),
('c0000002-0001-0006-0000-000000000001', 'b0000002-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000002-0001-0007-0000-000000000001', 'b0000002-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
-- Day 1
('c0000002-0001-0001-0000-000000000001', get_exercise_id('Lateral Raises'), 1, 3, '15', 45, 'Greutate mica, control maxim.'),
('c0000002-0001-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 2, 3, '12', 60, NULL),
('c0000002-0001-0001-0000-000000000001', get_exercise_id('Front Raises'), 3, 3, '12', 45, 'Alternativ, pana la nivelul umerilor.'),
('c0000002-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Curl'), 4, 3, '12-15', 45, NULL),
('c0000002-0001-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Extension'), 5, 3, '12-15', 45, NULL),
-- Day 3
('c0000002-0001-0003-0000-000000000001', get_exercise_id('Push-ups'), 1, 3, '10-15', 60, 'Pe genunchi daca e nevoie.'),
('c0000002-0001-0003-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 3, '12', 60, NULL),
('c0000002-0001-0003-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 3, 3, '12', 60, NULL),
('c0000002-0001-0003-0000-000000000001', get_exercise_id('Lat Pulldown'), 4, 3, '12', 60, NULL),
('c0000002-0001-0003-0000-000000000001', get_exercise_id('Face Pulls'), 5, 3, '15', 45, NULL),
-- Day 5
('c0000002-0001-0005-0000-000000000001', get_exercise_id('Arnold Press'), 1, 3, '10-12', 60, NULL),
('c0000002-0001-0005-0000-000000000001', get_exercise_id('Cable Crossover'), 2, 3, '12-15', 45, 'Usor, simte contractia.'),
('c0000002-0001-0005-0000-000000000001', get_exercise_id('Seated Cable Row'), 3, 3, '12', 60, NULL),
('c0000002-0001-0005-0000-000000000001', get_exercise_id('Hammer Curl'), 4, 3, '12', 45, NULL),
('c0000002-0001-0005-0000-000000000001', get_exercise_id('Rope Pushdown'), 5, 3, '15', 45, NULL);

-- Phase 2 Days
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000002-0002-0001-0000-000000000001', 'b0000002-0002-0000-0000-000000000001', 1, 'Umeri & Brate Intensiv', 'Shoulders & Arms Intense', 'training', 45),
('c0000002-0002-0002-0000-000000000001', 'b0000002-0002-0000-0000-000000000001', 2, 'Odihna', 'Rest', 'rest', NULL),
('c0000002-0002-0003-0000-000000000001', 'b0000002-0002-0000-0000-000000000001', 3, 'Piept & Spate Intensiv', 'Chest & Back Intense', 'training', 45),
('c0000002-0002-0004-0000-000000000001', 'b0000002-0002-0000-0000-000000000001', 4, 'Odihna', 'Rest', 'rest', NULL),
('c0000002-0002-0005-0000-000000000001', 'b0000002-0002-0000-0000-000000000001', 5, 'Full Upper Body Intensiv', 'Full Upper Body Intense', 'training', 50),
('c0000002-0002-0006-0000-000000000001', 'b0000002-0002-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000002-0002-0007-0000-000000000001', 'b0000002-0002-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, superset_group, notes) VALUES
('c0000002-0002-0001-0000-000000000001', get_exercise_id('Lateral Raises'), 1, 4, '12-15', 45, 1, 'Superset cu front raises.'),
('c0000002-0002-0001-0000-000000000001', get_exercise_id('Front Raises'), 2, 4, '12-15', 45, 1, 'Superset cu lateral raises.'),
('c0000002-0002-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 3, 4, '10-12', 60, NULL, NULL),
('c0000002-0002-0001-0000-000000000001', get_exercise_id('Dumbbell Curl'), 4, 3, '12', 30, 2, 'Superset cu triceps.'),
('c0000002-0002-0001-0000-000000000001', get_exercise_id('Tricep Pushdown'), 5, 3, '12', 45, 2, 'Superset cu biceps.'),
('c0000002-0002-0003-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 1, 4, '10-12', 60, NULL, NULL),
('c0000002-0002-0003-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 4, '10-12', 60, NULL, NULL),
('c0000002-0002-0003-0000-000000000001', get_exercise_id('Cable Crossover'), 3, 3, '12-15', 45, 3, 'Superset cu lat pulldown.'),
('c0000002-0002-0003-0000-000000000001', get_exercise_id('Lat Pulldown'), 4, 3, '12-15', 60, 3, NULL),
('c0000002-0002-0003-0000-000000000001', get_exercise_id('Face Pulls'), 5, 3, '15', 45, NULL, NULL),
('c0000002-0002-0005-0000-000000000001', get_exercise_id('Arnold Press'), 1, 4, '10', 60, NULL, NULL),
('c0000002-0002-0005-0000-000000000001', get_exercise_id('Push-ups'), 2, 3, 'Max', 60, NULL, NULL),
('c0000002-0002-0005-0000-000000000001', get_exercise_id('Seated Cable Row'), 3, 4, '10-12', 60, NULL, NULL),
('c0000002-0002-0005-0000-000000000001', get_exercise_id('EZ Bar Curl'), 4, 3, '10-12', 30, 4, NULL),
('c0000002-0002-0005-0000-000000000001', get_exercise_id('Rope Pushdown'), 5, 3, '12-15', 45, 4, NULL);


-- ==============================
-- PROGRAM 3: Corectare Hip Dips (8 weeks, 4 days/week, feminin)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000003',
  'Corectare Hip Dips', 'Hip Dip Correction',
  'Program de 8 saptamani focusat pe gluteus medius si minimus pentru a umple zona hip dips. Include abductii, fandari laterale si exercitii cu banda.',
  'Targets gluteus medius and minimus to fill the hip dip area',
  'remodelare', 'feminin', 'beginner', 8, 4,
  ARRAY['dumbbell', 'machine', 'cable', 'band', 'bodyweight'],
  ARRAY['hip_dips', 'glute_medius', 'lower_body'],
  3
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description)
VALUES ('b0000003-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000003', 'Activare', 'Activation', 1, 4, 'Activam gluteus medius cu exercitii specifice si izolare.');
INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description)
VALUES ('b0000003-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000003', 'Crestere', 'Growth', 2, 4, 'Crestem volumul pe zona laterala a fesierilor.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000003-0001-0001-0000-000000000001', 'b0000003-0001-0000-0000-000000000001', 1, 'Glute Medius Focus', 'Glute Medius Focus', 'training', 50),
('c0000003-0001-0002-0000-000000000001', 'b0000003-0001-0000-0000-000000000001', 2, 'Upper Body Light', 'Upper Body Light', 'training', 35),
('c0000003-0001-0003-0000-000000000001', 'b0000003-0001-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL),
('c0000003-0001-0004-0000-000000000001', 'b0000003-0001-0000-0000-000000000001', 4, 'Lower Body Complet', 'Full Lower Body', 'training', 55),
('c0000003-0001-0005-0000-000000000001', 'b0000003-0001-0000-0000-000000000001', 5, 'Glute Medius & Core', 'Glute Medius & Core', 'training', 45),
('c0000003-0001-0006-0000-000000000001', 'b0000003-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000003-0001-0007-0000-000000000001', 'b0000003-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000003-0001-0001-0000-000000000001', get_exercise_id('Hip Abductor Machine'), 1, 4, '15-20', 60, 'Exercitiul principal. Contractie maxima la deschidere.'),
('c0000003-0001-0001-0000-000000000001', get_exercise_id('Hip Thrust'), 2, 4, '10-12', 90, 'Cu banda deasupra genunchilor.'),
('c0000003-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 3, 3, '10/picior', 60, 'Fandari laterale cu gantere.'),
('c0000003-0001-0001-0000-000000000001', get_exercise_id('Cable Lateral Raises'), 4, 3, '15/picior', 45, 'Kickback lateral la cablu. Cablu jos, trage lateral cu piciorul.'),
('c0000003-0001-0001-0000-000000000001', get_exercise_id('Glute Bridge'), 5, 3, '20', 45, 'Cu banda, un picior. 10/parte.'),
('c0000003-0001-0004-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 4, '10-12', 90, 'Squat complet, genunchi afara.'),
('c0000003-0001-0004-0000-000000000001', get_exercise_id('Romanian Deadlift'), 2, 3, '10-12', 90, NULL),
('c0000003-0001-0004-0000-000000000001', get_exercise_id('Bulgarian Split Squat'), 3, 3, '10/picior', 60, NULL),
('c0000003-0001-0004-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '12-15', 60, NULL),
('c0000003-0001-0004-0000-000000000001', get_exercise_id('Calf Raises'), 5, 3, '15-20', 45, NULL),
('c0000003-0001-0005-0000-000000000001', get_exercise_id('Hip Abductor Machine'), 1, 4, '15-20', 45, 'A doua sesiune de abductii pe saptamana.'),
('c0000003-0001-0005-0000-000000000001', get_exercise_id('Hip Adductor Machine'), 2, 3, '15', 45, NULL),
('c0000003-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 3, 3, '12/picior', 60, 'Curtsy lunges.'),
('c0000003-0001-0005-0000-000000000001', get_exercise_id('Plank'), 4, 3, '30-45s', 45, NULL),
('c0000003-0001-0005-0000-000000000001', get_exercise_id('Russian Twists'), 5, 3, '20', 45, NULL),
('c0000003-0001-0002-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 1, 3, '12', 60, NULL),
('c0000003-0001-0002-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 3, '12', 60, NULL),
('c0000003-0001-0002-0000-000000000001', get_exercise_id('Lateral Raises'), 3, 3, '15', 45, NULL),
('c0000003-0001-0002-0000-000000000001', get_exercise_id('Dumbbell Curl'), 4, 3, '12', 45, NULL);

-- Phase 2 (similar structure, higher volume) - abbreviated for brevity
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000003-0002-0001-0000-000000000001', 'b0000003-0002-0000-0000-000000000001', 1, 'Glute Medius Heavy', 'Glute Medius Heavy', 'training', 55),
('c0000003-0002-0002-0000-000000000001', 'b0000003-0002-0000-0000-000000000001', 2, 'Upper Body', 'Upper Body', 'training', 40),
('c0000003-0002-0003-0000-000000000001', 'b0000003-0002-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL),
('c0000003-0002-0004-0000-000000000001', 'b0000003-0002-0000-0000-000000000001', 4, 'Lower Body Complet', 'Full Lower Body', 'training', 60),
('c0000003-0002-0005-0000-000000000001', 'b0000003-0002-0000-0000-000000000001', 5, 'Glute Medius & Core', 'Glute Medius & Core', 'training', 50),
('c0000003-0002-0006-0000-000000000001', 'b0000003-0002-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000003-0002-0007-0000-000000000001', 'b0000003-0002-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000003-0002-0001-0000-000000000001', get_exercise_id('Hip Abductor Machine'), 1, 5, '12-15', 60, 'Greutate crescuta.'),
('c0000003-0002-0001-0000-000000000001', get_exercise_id('Hip Thrust'), 2, 4, '10-12', 90, 'Cu banda, greutate mai mare.'),
('c0000003-0002-0001-0000-000000000001', get_exercise_id('Bulgarian Split Squat'), 3, 4, '10/picior', 60, NULL),
('c0000003-0002-0001-0000-000000000001', get_exercise_id('Cable Lateral Raises'), 4, 4, '12/picior', 45, 'Kickback lateral.'),
('c0000003-0002-0001-0000-000000000001', get_exercise_id('Glute Bridge'), 5, 3, '15/picior', 45, 'Un picior la un moment dat.'),
('c0000003-0002-0004-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 4, '8-10', 120, 'Creste greutatea.'),
('c0000003-0002-0004-0000-000000000001', get_exercise_id('Romanian Deadlift'), 2, 4, '8-10', 90, NULL),
('c0000003-0002-0004-0000-000000000001', get_exercise_id('Leg Press'), 3, 3, '12-15', 90, NULL),
('c0000003-0002-0004-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '12-15', 60, NULL),
('c0000003-0002-0004-0000-000000000001', get_exercise_id('Calf Raises'), 5, 4, '15-20', 45, NULL),
('c0000003-0002-0005-0000-000000000001', get_exercise_id('Hip Abductor Machine'), 1, 4, '15-20', 45, NULL),
('c0000003-0002-0005-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 2, 3, '12/picior', 60, 'Curtsy lunges cu gantere.'),
('c0000003-0002-0005-0000-000000000001', get_exercise_id('Hip Adductor Machine'), 3, 3, '15', 45, NULL),
('c0000003-0002-0005-0000-000000000001', get_exercise_id('Plank'), 4, 3, '45-60s', 45, NULL),
('c0000003-0002-0005-0000-000000000001', get_exercise_id('Bicycle Crunches'), 5, 3, '20', 45, NULL),
('c0000003-0002-0002-0000-000000000001', get_exercise_id('Arnold Press'), 1, 3, '10-12', 60, NULL),
('c0000003-0002-0002-0000-000000000001', get_exercise_id('Lat Pulldown'), 2, 3, '10-12', 60, NULL),
('c0000003-0002-0002-0000-000000000001', get_exercise_id('Push-ups'), 3, 3, '12-15', 60, NULL),
('c0000003-0002-0002-0000-000000000001', get_exercise_id('Face Pulls'), 4, 3, '15', 45, NULL);


-- ==============================
-- PROGRAM 4: Brate Tonifiate (8 weeks, 3 days/week, feminin)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000004',
  'Brate Tonifiate', 'Toned Arms',
  'Program de 8 saptamani pentru brate suple si tonifiate. Combinatie de biceps, triceps si umeri cu repetari mari si pauze scurte.',
  'Toned arms with high-rep bicep, tricep and shoulder work',
  'remodelare', 'feminin', 'beginner', 8, 3,
  ARRAY['dumbbell', 'cable', 'bodyweight'],
  ARRAY['arm_toning', 'upper_toning'],
  4
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description) VALUES
('b0000004-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000004', 'Baza', 'Base', 1, 4, 'Repetari mari, pauze scurte, ardere.'),
('b0000004-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000004', 'Sculptare', 'Sculpt', 2, 4, 'Superseturi si circuit training.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000004-0001-0001-0000-000000000001', 'b0000004-0001-0000-0000-000000000001', 1, 'Brate & Umeri', 'Arms & Shoulders', 'training', 40),
('c0000004-0001-0002-0000-000000000001', 'b0000004-0001-0000-0000-000000000001', 2, 'Odihna', 'Rest', 'rest', NULL),
('c0000004-0001-0003-0000-000000000001', 'b0000004-0001-0000-0000-000000000001', 3, 'Push & Core', 'Push & Core', 'training', 40),
('c0000004-0001-0004-0000-000000000001', 'b0000004-0001-0000-0000-000000000001', 4, 'Odihna', 'Rest', 'rest', NULL),
('c0000004-0001-0005-0000-000000000001', 'b0000004-0001-0000-0000-000000000001', 5, 'Pull & Brate', 'Pull & Arms', 'training', 40),
('c0000004-0001-0006-0000-000000000001', 'b0000004-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000004-0001-0007-0000-000000000001', 'b0000004-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000004-0001-0001-0000-000000000001', get_exercise_id('Lateral Raises'), 1, 3, '15', 45, NULL),
('c0000004-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Curl'), 2, 3, '15', 45, NULL),
('c0000004-0001-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Extension'), 3, 3, '15', 45, NULL),
('c0000004-0001-0001-0000-000000000001', get_exercise_id('Hammer Curl'), 4, 3, '12', 45, NULL),
('c0000004-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Kickbacks'), 5, 3, '15', 45, NULL),
('c0000004-0001-0003-0000-000000000001', get_exercise_id('Push-ups'), 1, 3, '12-15', 60, NULL),
('c0000004-0001-0003-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 2, 3, '12', 60, NULL),
('c0000004-0001-0003-0000-000000000001', get_exercise_id('Tricep Pushdown'), 3, 3, '15', 45, NULL),
('c0000004-0001-0003-0000-000000000001', get_exercise_id('Plank'), 4, 3, '30-45s', 45, NULL),
('c0000004-0001-0003-0000-000000000001', get_exercise_id('Crunches'), 5, 3, '15', 45, NULL),
('c0000004-0001-0005-0000-000000000001', get_exercise_id('Lat Pulldown'), 1, 3, '12', 60, NULL),
('c0000004-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 3, '12', 60, NULL),
('c0000004-0001-0005-0000-000000000001', get_exercise_id('EZ Bar Curl'), 3, 3, '12-15', 45, NULL),
('c0000004-0001-0005-0000-000000000001', get_exercise_id('Rope Pushdown'), 4, 3, '15', 45, NULL),
('c0000004-0001-0005-0000-000000000001', get_exercise_id('Face Pulls'), 5, 3, '15', 45, NULL);

-- Phase 2 (supersets)
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000004-0002-0001-0000-000000000001', 'b0000004-0002-0000-0000-000000000001', 1, 'Brate Superset', 'Arms Superset', 'training', 40),
('c0000004-0002-0002-0000-000000000001', 'b0000004-0002-0000-0000-000000000001', 2, 'Odihna', 'Rest', 'rest', NULL),
('c0000004-0002-0003-0000-000000000001', 'b0000004-0002-0000-0000-000000000001', 3, 'Push Superset', 'Push Superset', 'training', 40),
('c0000004-0002-0004-0000-000000000001', 'b0000004-0002-0000-0000-000000000001', 4, 'Odihna', 'Rest', 'rest', NULL),
('c0000004-0002-0005-0000-000000000001', 'b0000004-0002-0000-0000-000000000001', 5, 'Pull & Brate Superset', 'Pull & Arms Superset', 'training', 40),
('c0000004-0002-0006-0000-000000000001', 'b0000004-0002-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000004-0002-0007-0000-000000000001', 'b0000004-0002-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, superset_group, notes) VALUES
('c0000004-0002-0001-0000-000000000001', get_exercise_id('Dumbbell Curl'), 1, 4, '12', 30, 1, 'Superset bi/tri.'),
('c0000004-0002-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Extension'), 2, 4, '12', 45, 1, NULL),
('c0000004-0002-0001-0000-000000000001', get_exercise_id('Hammer Curl'), 3, 3, '12', 30, 2, 'Superset.'),
('c0000004-0002-0001-0000-000000000001', get_exercise_id('Dumbbell Kickbacks'), 4, 3, '12', 45, 2, NULL),
('c0000004-0002-0001-0000-000000000001', get_exercise_id('Lateral Raises'), 5, 4, '15', 45, NULL, NULL),
('c0000004-0002-0003-0000-000000000001', get_exercise_id('Push-ups'), 1, 4, '12-15', 30, 3, 'Superset.'),
('c0000004-0002-0003-0000-000000000001', get_exercise_id('Tricep Pushdown'), 2, 4, '12-15', 45, 3, NULL),
('c0000004-0002-0003-0000-000000000001', get_exercise_id('Arnold Press'), 3, 4, '10-12', 60, NULL, NULL),
('c0000004-0002-0003-0000-000000000001', get_exercise_id('Plank'), 4, 3, '45-60s', 45, NULL, NULL),
('c0000004-0002-0005-0000-000000000001', get_exercise_id('Lat Pulldown'), 1, 4, '10-12', 30, 4, 'Superset.'),
('c0000004-0002-0005-0000-000000000001', get_exercise_id('EZ Bar Curl'), 2, 4, '10-12', 45, 4, NULL),
('c0000004-0002-0005-0000-000000000001', get_exercise_id('Seated Cable Row'), 3, 3, '12', 60, NULL, NULL),
('c0000004-0002-0005-0000-000000000001', get_exercise_id('Rope Pushdown'), 4, 3, '15', 45, NULL, NULL),
('c0000004-0002-0005-0000-000000000001', get_exercise_id('Face Pulls'), 5, 3, '15', 45, NULL, NULL);


-- ==============================
-- PROGRAM 5: Crestere Masa Musculara (12 weeks, 5 days/week, masculin)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000005',
  'Crestere Masa Musculara', 'Muscle Mass Gain',
  'Program clasic de hipertrofie pe 12 saptamani. Split Push/Pull/Legs cu volum progresiv, focus pe exercitii compuse si izolare.',
  'Classic PPL hypertrophy program with progressive volume',
  'masa', 'masculin', 'intermediate', 12, 5,
  ARRAY['barbell', 'dumbbell', 'machine', 'cable'],
  ARRAY['muscle_gain', 'hypertrophy', 'ppl'],
  5
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description) VALUES
('b0000005-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000005', 'Fundatie Hipertrofie', 'Hypertrophy Base', 1, 4, 'Volum moderat, tehnica perfecta, 8-12 reps.'),
('b0000005-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000005', 'Volum Progresiv', 'Progressive Volume', 2, 4, 'Crestem seturile si greutatea.'),
('b0000005-0003-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000005', 'Peak & Deload', 'Peak & Deload', 3, 4, 'Volum maxim sapt 9-11, deload sapt 12.');

-- Phase 1 Days (PPL + Upper + Lower)
INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000005-0001-0001-0000-000000000001', 'b0000005-0001-0000-0000-000000000001', 1, 'Push - Piept & Umeri & Triceps', 'Push - Chest & Shoulders & Triceps', 'training', 60),
('c0000005-0001-0002-0000-000000000001', 'b0000005-0001-0000-0000-000000000001', 2, 'Pull - Spate & Biceps', 'Pull - Back & Biceps', 'training', 60),
('c0000005-0001-0003-0000-000000000001', 'b0000005-0001-0000-0000-000000000001', 3, 'Legs - Picioare', 'Legs', 'training', 60),
('c0000005-0001-0004-0000-000000000001', 'b0000005-0001-0000-0000-000000000001', 4, 'Upper Body', 'Upper Body', 'training', 55),
('c0000005-0001-0005-0000-000000000001', 'b0000005-0001-0000-0000-000000000001', 5, 'Lower Body & Core', 'Lower Body & Core', 'training', 55),
('c0000005-0001-0006-0000-000000000001', 'b0000005-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000005-0001-0007-0000-000000000001', 'b0000005-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes, progression_rule) VALUES
-- Push
('c0000005-0001-0001-0000-000000000001', get_exercise_id('Barbell Bench Press'), 1, 4, '8-10', 120, 'Exercitiu principal. Control la coborare, explozie la ridicare.', '+2.5kg când faci 4x10'),
('c0000005-0001-0001-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 2, 3, '10-12', 90, NULL, NULL),
('c0000005-0001-0001-0000-000000000001', get_exercise_id('Overhead Barbell Press'), 3, 3, '8-10', 90, NULL, '+2.5kg când faci 3x10'),
('c0000005-0001-0001-0000-000000000001', get_exercise_id('Lateral Raises'), 4, 3, '12-15', 60, NULL, NULL),
('c0000005-0001-0001-0000-000000000001', get_exercise_id('Tricep Pushdown'), 5, 3, '10-12', 60, NULL, NULL),
('c0000005-0001-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Extension'), 6, 3, '10-12', 60, NULL, NULL),
-- Pull
('c0000005-0001-0002-0000-000000000001', get_exercise_id('Barbell Row'), 1, 4, '8-10', 120, 'Trage spre buric, spate drept.', '+2.5kg când faci 4x10'),
('c0000005-0001-0002-0000-000000000001', get_exercise_id('Pull-ups'), 2, 3, '6-10', 90, 'Adauga greutate cand faci 3x10.', NULL),
('c0000005-0001-0002-0000-000000000001', get_exercise_id('Seated Cable Row'), 3, 3, '10-12', 90, NULL, NULL),
('c0000005-0001-0002-0000-000000000001', get_exercise_id('Face Pulls'), 4, 3, '15', 60, NULL, NULL),
('c0000005-0001-0002-0000-000000000001', get_exercise_id('Barbell Curl'), 5, 3, '10-12', 60, NULL, NULL),
('c0000005-0001-0002-0000-000000000001', get_exercise_id('Hammer Curl'), 6, 3, '10-12', 60, NULL, NULL),
-- Legs
('c0000005-0001-0003-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 4, '8-10', 120, NULL, '+2.5kg când faci 4x10'),
('c0000005-0001-0003-0000-000000000001', get_exercise_id('Romanian Deadlift'), 2, 3, '10-12', 90, NULL, NULL),
('c0000005-0001-0003-0000-000000000001', get_exercise_id('Leg Press'), 3, 3, '12-15', 90, NULL, NULL),
('c0000005-0001-0003-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '10-12', 60, NULL, NULL),
('c0000005-0001-0003-0000-000000000001', get_exercise_id('Leg Extension'), 5, 3, '12-15', 60, NULL, NULL),
('c0000005-0001-0003-0000-000000000001', get_exercise_id('Calf Raises'), 6, 4, '15-20', 45, NULL, NULL),
-- Upper
('c0000005-0001-0004-0000-000000000001', get_exercise_id('Incline Barbell Bench Press'), 1, 3, '8-10', 90, NULL, NULL),
('c0000005-0001-0004-0000-000000000001', get_exercise_id('Lat Pulldown'), 2, 3, '10-12', 90, NULL, NULL),
('c0000005-0001-0004-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 3, 3, '10-12', 60, NULL, NULL),
('c0000005-0001-0004-0000-000000000001', get_exercise_id('Dumbbell Row'), 4, 3, '10-12', 60, NULL, NULL),
('c0000005-0001-0004-0000-000000000001', get_exercise_id('Cable Crossover'), 5, 3, '12-15', 45, NULL, NULL),
('c0000005-0001-0004-0000-000000000001', get_exercise_id('Dumbbell Curl'), 6, 3, '10-12', 45, NULL, NULL),
-- Lower & Core
('c0000005-0001-0005-0000-000000000001', get_exercise_id('Front Squat'), 1, 3, '8-10', 120, NULL, NULL),
('c0000005-0001-0005-0000-000000000001', get_exercise_id('Hip Thrust'), 2, 3, '10-12', 90, NULL, NULL),
('c0000005-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 3, 3, '10/picior', 60, NULL, NULL),
('c0000005-0001-0005-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '12-15', 60, NULL, NULL),
('c0000005-0001-0005-0000-000000000001', get_exercise_id('Hanging Leg Raises'), 5, 3, '10-12', 45, NULL, NULL),
('c0000005-0001-0005-0000-000000000001', get_exercise_id('Ab Rollout'), 6, 3, '10', 45, NULL, NULL);


-- ==============================
-- PROGRAM 6: Forta Pura (12 weeks, 4 days/week, masculin)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000006',
  'Forta Pura', 'Pure Strength',
  'Program de forta pe 12 saptamani bazat pe cele 4 ridicari principale: Squat, Bench, Deadlift, OHP. Seturi grele, repetari putine, progresie liniara.',
  'Strength program based on 4 main lifts with linear progression',
  'performanta', 'masculin', 'intermediate', 12, 4,
  ARRAY['barbell', 'dumbbell', 'machine'],
  ARRAY['strength', 'powerlifting'],
  6
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description) VALUES
('b0000006-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000006', 'Fundatie Forta', 'Strength Base', 1, 4, '5x5 pe compuse, tehnica perfecta.'),
('b0000006-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000006', 'Progresie', 'Progression', 2, 4, 'Crestem greutatea, scadem repetarile pe compuse.'),
('b0000006-0003-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000006', 'Peak', 'Peak', 3, 4, 'Greutati maxime, testare 1RM sapt 11, deload sapt 12.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000006-0001-0001-0000-000000000001', 'b0000006-0001-0000-0000-000000000001', 1, 'Squat & Accesorii', 'Squat & Accessories', 'training', 65),
('c0000006-0001-0002-0000-000000000001', 'b0000006-0001-0000-0000-000000000001', 2, 'Bench Press & Accesorii', 'Bench Press & Accessories', 'training', 60),
('c0000006-0001-0003-0000-000000000001', 'b0000006-0001-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL),
('c0000006-0001-0004-0000-000000000001', 'b0000006-0001-0000-0000-000000000001', 4, 'Deadlift & Accesorii', 'Deadlift & Accessories', 'training', 65),
('c0000006-0001-0005-0000-000000000001', 'b0000006-0001-0000-0000-000000000001', 5, 'OHP & Accesorii', 'OHP & Accessories', 'training', 60),
('c0000006-0001-0006-0000-000000000001', 'b0000006-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000006-0001-0007-0000-000000000001', 'b0000006-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes, progression_rule) VALUES
('c0000006-0001-0001-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 5, '5', 180, 'Adancime completa. Pauza 3 min intre seturi.', '+2.5kg/sapt'),
('c0000006-0001-0001-0000-000000000001', get_exercise_id('Front Squat'), 2, 3, '8', 120, 'Exercitiu auxiliar.', NULL),
('c0000006-0001-0001-0000-000000000001', get_exercise_id('Leg Press'), 3, 3, '10-12', 90, NULL, NULL),
('c0000006-0001-0001-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '10-12', 60, NULL, NULL),
('c0000006-0001-0001-0000-000000000001', get_exercise_id('Plank'), 5, 3, '45-60s', 60, NULL, NULL),
('c0000006-0001-0002-0000-000000000001', get_exercise_id('Barbell Bench Press'), 1, 5, '5', 180, NULL, '+2.5kg/sapt'),
('c0000006-0001-0002-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 2, 3, '8-10', 90, NULL, NULL),
('c0000006-0001-0002-0000-000000000001', get_exercise_id('Dumbbell Flyes'), 3, 3, '12', 60, NULL, NULL),
('c0000006-0001-0002-0000-000000000001', get_exercise_id('Tricep Pushdown'), 4, 3, '10-12', 60, NULL, NULL),
('c0000006-0001-0002-0000-000000000001', get_exercise_id('Dips'), 5, 3, '8-12', 90, NULL, NULL),
('c0000006-0001-0004-0000-000000000001', get_exercise_id('Deadlift'), 1, 5, '5', 180, 'Forma perfecta. Nu sacrifica tehnica pentru greutate.', '+2.5kg/sapt'),
('c0000006-0001-0004-0000-000000000001', get_exercise_id('Barbell Row'), 2, 3, '8', 120, NULL, NULL),
('c0000006-0001-0004-0000-000000000001', get_exercise_id('Pull-ups'), 3, 3, '6-10', 90, NULL, NULL),
('c0000006-0001-0004-0000-000000000001', get_exercise_id('Barbell Curl'), 4, 3, '10-12', 60, NULL, NULL),
('c0000006-0001-0004-0000-000000000001', get_exercise_id('Hyperextensions'), 5, 3, '12-15', 60, NULL, NULL),
('c0000006-0001-0005-0000-000000000001', get_exercise_id('Overhead Barbell Press'), 1, 5, '5', 180, NULL, '+1-2kg/sapt'),
('c0000006-0001-0005-0000-000000000001', get_exercise_id('Arnold Press'), 2, 3, '8-10', 90, NULL, NULL),
('c0000006-0001-0005-0000-000000000001', get_exercise_id('Lateral Raises'), 3, 3, '12-15', 60, NULL, NULL),
('c0000006-0001-0005-0000-000000000001', get_exercise_id('Face Pulls'), 4, 3, '15', 60, NULL, NULL),
('c0000006-0001-0005-0000-000000000001', get_exercise_id('Barbell Shrugs'), 5, 3, '10-12', 60, NULL, NULL);


-- ==============================
-- PROGRAM 7: Ardere Grasimi (8 weeks, 4 days/week, all)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000007',
  'Ardere Grasimi', 'Fat Burn',
  'Program de 8 saptamani combinand antrenament cu greutati si circuit training. Pauze scurte, exercitii compuse, tempo ridicat.',
  'Combination weight training and circuit training for fat loss',
  'slabesc', 'all', 'intermediate', 8, 4,
  ARRAY['barbell', 'dumbbell', 'machine', 'bodyweight', 'kettlebell'],
  ARRAY['fat_loss', 'hiit', 'circuit'],
  7
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description) VALUES
('b0000007-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000007', 'Ardere', 'Burn', 1, 4, 'Circuite cu greutati si bodyweight, pauze scurte.'),
('b0000007-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000007', 'Intensificare', 'Intensification', 2, 4, 'Mai multe seturi, mai putin rest, superseturi.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000007-0001-0001-0000-000000000001', 'b0000007-0001-0000-0000-000000000001', 1, 'Full Body Circuit A', 'Full Body Circuit A', 'training', 45),
('c0000007-0001-0002-0000-000000000001', 'b0000007-0001-0000-0000-000000000001', 2, 'Upper Body Burn', 'Upper Body Burn', 'training', 40),
('c0000007-0001-0003-0000-000000000001', 'b0000007-0001-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL),
('c0000007-0001-0004-0000-000000000001', 'b0000007-0001-0000-0000-000000000001', 4, 'Lower Body Burn', 'Lower Body Burn', 'training', 45),
('c0000007-0001-0005-0000-000000000001', 'b0000007-0001-0000-0000-000000000001', 5, 'Full Body Circuit B', 'Full Body Circuit B', 'training', 45),
('c0000007-0001-0006-0000-000000000001', 'b0000007-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000007-0001-0007-0000-000000000001', 'b0000007-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000007-0001-0001-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 4, '10-12', 60, 'Greutate moderata, tempo rapid.'),
('c0000007-0001-0001-0000-000000000001', get_exercise_id('Barbell Bench Press'), 2, 4, '10-12', 60, NULL),
('c0000007-0001-0001-0000-000000000001', get_exercise_id('Barbell Row'), 3, 4, '10-12', 60, NULL),
('c0000007-0001-0001-0000-000000000001', get_exercise_id('Kettlebell Swing'), 4, 3, '15-20', 45, 'Explozie din solduri.'),
('c0000007-0001-0001-0000-000000000001', get_exercise_id('Burpees'), 5, 3, '10', 45, NULL),
('c0000007-0001-0001-0000-000000000001', get_exercise_id('Plank'), 6, 3, '30-45s', 30, NULL),
('c0000007-0001-0002-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 1, 3, '12', 45, NULL),
('c0000007-0001-0002-0000-000000000001', get_exercise_id('Push-ups'), 2, 3, '15-20', 30, NULL),
('c0000007-0001-0002-0000-000000000001', get_exercise_id('Lat Pulldown'), 3, 3, '12', 45, NULL),
('c0000007-0001-0002-0000-000000000001', get_exercise_id('Dumbbell Curl'), 4, 3, '12', 30, NULL),
('c0000007-0001-0002-0000-000000000001', get_exercise_id('Tricep Pushdown'), 5, 3, '12', 30, NULL),
('c0000007-0001-0004-0000-000000000001', get_exercise_id('Deadlift'), 1, 4, '8-10', 90, NULL),
('c0000007-0001-0004-0000-000000000001', get_exercise_id('Leg Press'), 2, 3, '12-15', 60, NULL),
('c0000007-0001-0004-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 3, 3, '10/picior', 45, NULL),
('c0000007-0001-0004-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '12', 45, NULL),
('c0000007-0001-0004-0000-000000000001', get_exercise_id('Calf Raises'), 5, 3, '15-20', 30, NULL),
('c0000007-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Thrusters'), 1, 4, '12', 45, 'Squat + overhead press in aceeasi miscare.'),
('c0000007-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 4, '10-12', 45, NULL),
('c0000007-0001-0005-0000-000000000001', get_exercise_id('Kettlebell Swing'), 3, 3, '15-20', 45, NULL),
('c0000007-0001-0005-0000-000000000001', get_exercise_id('Jump Rope'), 4, 3, '60s', 30, NULL),
('c0000007-0001-0005-0000-000000000001', get_exercise_id('Russian Twists'), 5, 3, '20', 30, NULL);


-- ==============================
-- PROGRAM 8: Fitness General (8 weeks, 3 days/week, all)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000008',
  'Fitness General', 'General Fitness',
  'Program echilibrat de 8 saptamani pentru sanatate generala. 3 antrenamente full body pe saptamana, exercitii compuse si functionale.',
  'Balanced 3-day full body program for general health',
  'mentin', 'all', 'beginner', 8, 3,
  ARRAY['dumbbell', 'machine', 'bodyweight'],
  ARRAY['general_fitness', 'full_body', 'beginner'],
  8
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description) VALUES
('b0000008-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000008', 'Start', 'Start', 1, 4, 'Invata miscarile de baza, construieste consistenta.'),
('b0000008-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000008', 'Progres', 'Progress', 2, 4, 'Creste volumul si complexitatea.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000008-0001-0001-0000-000000000001', 'b0000008-0001-0000-0000-000000000001', 1, 'Full Body A', 'Full Body A', 'training', 45),
('c0000008-0001-0002-0000-000000000001', 'b0000008-0001-0000-0000-000000000001', 2, 'Odihna', 'Rest', 'rest', NULL),
('c0000008-0001-0003-0000-000000000001', 'b0000008-0001-0000-0000-000000000001', 3, 'Full Body B', 'Full Body B', 'training', 45),
('c0000008-0001-0004-0000-000000000001', 'b0000008-0001-0000-0000-000000000001', 4, 'Odihna', 'Rest', 'rest', NULL),
('c0000008-0001-0005-0000-000000000001', 'b0000008-0001-0000-0000-000000000001', 5, 'Full Body C', 'Full Body C', 'training', 45),
('c0000008-0001-0006-0000-000000000001', 'b0000008-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000008-0001-0007-0000-000000000001', 'b0000008-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000008-0001-0001-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 3, '10', 90, 'Sau goblet squat cu gantera.'),
('c0000008-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Bench Press'), 2, 3, '10', 90, NULL),
('c0000008-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Row'), 3, 3, '10', 90, NULL),
('c0000008-0001-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 4, 3, '10', 60, NULL),
('c0000008-0001-0001-0000-000000000001', get_exercise_id('Plank'), 5, 3, '30s', 45, NULL),
('c0000008-0001-0003-0000-000000000001', get_exercise_id('Romanian Deadlift'), 1, 3, '10', 90, NULL),
('c0000008-0001-0003-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 2, 3, '10', 90, NULL),
('c0000008-0001-0003-0000-000000000001', get_exercise_id('Lat Pulldown'), 3, 3, '10', 90, NULL),
('c0000008-0001-0003-0000-000000000001', get_exercise_id('Lateral Raises'), 4, 3, '12', 60, NULL),
('c0000008-0001-0003-0000-000000000001', get_exercise_id('Crunches'), 5, 3, '15', 45, NULL),
('c0000008-0001-0005-0000-000000000001', get_exercise_id('Leg Press'), 1, 3, '12', 90, NULL),
('c0000008-0001-0005-0000-000000000001', get_exercise_id('Push-ups'), 2, 3, '12-15', 60, NULL),
('c0000008-0001-0005-0000-000000000001', get_exercise_id('Seated Cable Row'), 3, 3, '10', 90, NULL),
('c0000008-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Curl'), 4, 3, '12', 45, NULL),
('c0000008-0001-0005-0000-000000000001', get_exercise_id('Tricep Pushdown'), 5, 3, '12', 45, NULL);


-- ==============================
-- PROGRAM 9: Longevitate Activa (12 weeks, 3 days/week, all)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000009',
  'Longevitate Activa', 'Active Longevity',
  'Program de 12 saptamani pentru sanatate pe termen lung. Combina antrenament de forta moderat cu mobilitate si exercitii functionale. Bazat pe cercetari despre longevitate.',
  'Long-term health program combining moderate strength, mobility and functional training',
  'longevitate', 'all', 'beginner', 12, 3,
  ARRAY['dumbbell', 'bodyweight', 'machine'],
  ARRAY['longevity', 'mobility', 'functional'],
  9
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description) VALUES
('b0000009-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000009', 'Fundatie', 'Foundation', 1, 4, 'Mobilitate, echilibru si forta de baza.'),
('b0000009-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000009', 'Dezvoltare', 'Development', 2, 4, 'Crestem forta mentinand mobilitatea.'),
('b0000009-0003-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000009', 'Sustinere', 'Maintenance', 3, 4, 'Rutina sustenabila pe termen lung.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000009-0001-0001-0000-000000000001', 'b0000009-0001-0000-0000-000000000001', 1, 'Forta & Mobilitate A', 'Strength & Mobility A', 'training', 45),
('c0000009-0001-0002-0000-000000000001', 'b0000009-0001-0000-0000-000000000001', 2, 'Odihna', 'Rest', 'rest', NULL),
('c0000009-0001-0003-0000-000000000001', 'b0000009-0001-0000-0000-000000000001', 3, 'Forta & Mobilitate B', 'Strength & Mobility B', 'training', 45),
('c0000009-0001-0004-0000-000000000001', 'b0000009-0001-0000-0000-000000000001', 4, 'Odihna', 'Rest', 'rest', NULL),
('c0000009-0001-0005-0000-000000000001', 'b0000009-0001-0000-0000-000000000001', 5, 'Functional & Core', 'Functional & Core', 'training', 40),
('c0000009-0001-0006-0000-000000000001', 'b0000009-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000009-0001-0007-0000-000000000001', 'b0000009-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes) VALUES
('c0000009-0001-0001-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 3, '8-10', 90, 'Greutate moderata, forma perfecta.'),
('c0000009-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 3, '10', 60, NULL),
('c0000009-0001-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 3, 3, '10', 60, NULL),
('c0000009-0001-0001-0000-000000000001', get_exercise_id('Plank'), 4, 3, '30-45s', 45, NULL),
('c0000009-0001-0001-0000-000000000001', get_exercise_id('Hyperextensions'), 5, 3, '12', 45, 'Excelent pentru spate si postura.'),
('c0000009-0001-0003-0000-000000000001', get_exercise_id('Romanian Deadlift'), 1, 3, '8-10', 90, NULL),
('c0000009-0001-0003-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 2, 3, '10', 60, NULL),
('c0000009-0001-0003-0000-000000000001', get_exercise_id('Lat Pulldown'), 3, 3, '10', 60, NULL),
('c0000009-0001-0003-0000-000000000001', get_exercise_id('Face Pulls'), 4, 3, '15', 45, 'Foarte important pt postura si sanatatea umerilor.'),
('c0000009-0001-0003-0000-000000000001', get_exercise_id('Calf Raises'), 5, 3, '15', 45, NULL),
('c0000009-0001-0005-0000-000000000001', get_exercise_id('Kettlebell Swing'), 1, 3, '15', 45, 'Miscare functionala de baza.'),
('c0000009-0001-0005-0000-000000000001', get_exercise_id('Dumbbell Lunges'), 2, 3, '8/picior', 60, NULL),
('c0000009-0001-0005-0000-000000000001', get_exercise_id('Push-ups'), 3, 3, '12-15', 45, NULL),
('c0000009-0001-0005-0000-000000000001', get_exercise_id('Hanging Leg Raises'), 4, 3, '10', 45, NULL),
('c0000009-0001-0005-0000-000000000001', get_exercise_id('Glute Bridge'), 5, 3, '15', 45, 'Activare fesieri si stabilitate..');


-- ==============================
-- PROGRAM 10: Full Body Remodelare (8 weeks, 4 days/week, all)
-- ==============================
INSERT INTO workout_programs (id, name, name_en, description, description_en, goal, gender_target, difficulty, duration_weeks, sessions_per_week, equipment_needed, tags, sort_order)
VALUES (
  'a0000001-0000-0000-0000-000000000010',
  'Full Body Remodelare', 'Full Body Recomp',
  'Program de 8 saptamani pentru recompozitie corporala. Combina antrenament de forta cu volum moderat si deficit caloric mic pentru a construi muschi si a arde grasime simultan.',
  'Body recomposition: build muscle while losing fat',
  'remodelare', 'all', 'intermediate', 8, 4,
  ARRAY['barbell', 'dumbbell', 'machine', 'cable'],
  ARRAY['recomp', 'lean', 'body_recomposition'],
  10
);

INSERT INTO program_phases (id, program_id, name, name_en, phase_number, duration_weeks, description) VALUES
('b0000010-0001-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000010', 'Recompozitie', 'Recomposition', 1, 4, 'Upper/Lower split, volum moderat, focus pe compuse.'),
('b0000010-0002-0000-0000-000000000001', 'a0000001-0000-0000-0000-000000000010', 'Definire', 'Definition', 2, 4, 'Volum crescut, superseturi, pauze mai scurte.');

INSERT INTO program_days (id, phase_id, day_number, name, name_en, day_type, estimated_duration_min) VALUES
('c0000010-0001-0001-0000-000000000001', 'b0000010-0001-0000-0000-000000000001', 1, 'Upper Body A', 'Upper Body A', 'training', 50),
('c0000010-0001-0002-0000-000000000001', 'b0000010-0001-0000-0000-000000000001', 2, 'Lower Body A', 'Lower Body A', 'training', 50),
('c0000010-0001-0003-0000-000000000001', 'b0000010-0001-0000-0000-000000000001', 3, 'Odihna', 'Rest', 'rest', NULL),
('c0000010-0001-0004-0000-000000000001', 'b0000010-0001-0000-0000-000000000001', 4, 'Upper Body B', 'Upper Body B', 'training', 50),
('c0000010-0001-0005-0000-000000000001', 'b0000010-0001-0000-0000-000000000001', 5, 'Lower Body B', 'Lower Body B', 'training', 50),
('c0000010-0001-0006-0000-000000000001', 'b0000010-0001-0000-0000-000000000001', 6, 'Odihna', 'Rest', 'rest', NULL),
('c0000010-0001-0007-0000-000000000001', 'b0000010-0001-0000-0000-000000000001', 7, 'Odihna', 'Rest', 'rest', NULL);

INSERT INTO program_exercises (program_day_id, exercise_id, exercise_order, target_sets, target_reps, rest_seconds, notes, progression_rule) VALUES
-- Upper A (Push focus)
('c0000010-0001-0001-0000-000000000001', get_exercise_id('Barbell Bench Press'), 1, 4, '8-10', 90, NULL, '+2.5kg când faci 4x10'),
('c0000010-0001-0001-0000-000000000001', get_exercise_id('Dumbbell Row'), 2, 3, '10-12', 90, NULL, NULL),
('c0000010-0001-0001-0000-000000000001', get_exercise_id('Overhead Dumbbell Press'), 3, 3, '10-12', 60, NULL, NULL),
('c0000010-0001-0001-0000-000000000001', get_exercise_id('Lat Pulldown'), 4, 3, '10-12', 60, NULL, NULL),
('c0000010-0001-0001-0000-000000000001', get_exercise_id('Lateral Raises'), 5, 3, '12-15', 45, NULL, NULL),
('c0000010-0001-0001-0000-000000000001', get_exercise_id('Tricep Pushdown'), 6, 3, '12', 45, NULL, NULL),
-- Lower A
('c0000010-0001-0002-0000-000000000001', get_exercise_id('Barbell Squat'), 1, 4, '8-10', 120, NULL, '+2.5kg când faci 4x10'),
('c0000010-0001-0002-0000-000000000001', get_exercise_id('Romanian Deadlift'), 2, 3, '10-12', 90, NULL, NULL),
('c0000010-0001-0002-0000-000000000001', get_exercise_id('Leg Press'), 3, 3, '12-15', 90, NULL, NULL),
('c0000010-0001-0002-0000-000000000001', get_exercise_id('Leg Curl'), 4, 3, '10-12', 60, NULL, NULL),
('c0000010-0001-0002-0000-000000000001', get_exercise_id('Calf Raises'), 5, 3, '15-20', 45, NULL, NULL),
('c0000010-0001-0002-0000-000000000001', get_exercise_id('Plank'), 6, 3, '30-45s', 45, NULL, NULL),
-- Upper B (Pull focus)
('c0000010-0001-0004-0000-000000000001', get_exercise_id('Pull-ups'), 1, 3, '6-10', 90, 'Cu asistenta daca e nevoie.', NULL),
('c0000010-0001-0004-0000-000000000001', get_exercise_id('Incline Dumbbell Press'), 2, 3, '10-12', 90, NULL, NULL),
('c0000010-0001-0004-0000-000000000001', get_exercise_id('Seated Cable Row'), 3, 3, '10-12', 60, NULL, NULL),
('c0000010-0001-0004-0000-000000000001', get_exercise_id('Arnold Press'), 4, 3, '10-12', 60, NULL, NULL),
('c0000010-0001-0004-0000-000000000001', get_exercise_id('Face Pulls'), 5, 3, '15', 45, NULL, NULL),
('c0000010-0001-0004-0000-000000000001', get_exercise_id('Dumbbell Curl'), 6, 3, '12', 45, NULL, NULL),
-- Lower B
('c0000010-0001-0005-0000-000000000001', get_exercise_id('Deadlift'), 1, 4, '6-8', 120, NULL, '+2.5kg când faci 4x8'),
('c0000010-0001-0005-0000-000000000001', get_exercise_id('Bulgarian Split Squat'), 2, 3, '10/picior', 60, NULL, NULL),
('c0000010-0001-0005-0000-000000000001', get_exercise_id('Hip Thrust'), 3, 3, '10-12', 90, NULL, NULL),
('c0000010-0001-0005-0000-000000000001', get_exercise_id('Leg Extension'), 4, 3, '12-15', 60, NULL, NULL),
('c0000010-0001-0005-0000-000000000001', get_exercise_id('Hanging Leg Raises'), 5, 3, '10-12', 45, NULL, NULL),
('c0000010-0001-0005-0000-000000000001', get_exercise_id('Russian Twists'), 6, 3, '20', 45, NULL, NULL);


-- ============================================
-- CLEANUP: Drop helper function
-- ============================================
DROP FUNCTION IF EXISTS get_exercise_id(TEXT);
