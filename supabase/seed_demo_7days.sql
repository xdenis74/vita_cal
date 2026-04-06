-- ============================================================================
-- SEED: 7 zile de date demo pentru testare Longevity Score
-- ============================================================================
-- INSTRUCȚIUNI:
-- 1. Creează un cont în app (ex: demo@vitacal.com / Demo123456)
-- 2. Mergi în Supabase Dashboard > Authentication > Users
-- 3. Copiază UUID-ul userului
-- 4. Înlocuiește 'REPLACE_WITH_USER_ID' de mai jos cu UUID-ul copiat
-- 5. Rulează tot scriptul în SQL Editor
-- ============================================================================

DO $$
DECLARE
  uid uuid := 'REPLACE_WITH_USER_ID';
  d date;
  day_offset int;
  meal_id_breakfast uuid;
  meal_id_lunch uuid;
  meal_id_dinner uuid;
  meal_id_snack uuid;
  -- Longevity calc variables
  v_cal int;
  v_cal_target int := 2100;
  v_health_score numeric;
  v_meals_logged int;
  v_water int;
  v_water_target int := 8;
  v_exercises_done int;
  v_exercises_total int := 6;
  v_sleep numeric;
  v_sleep_target numeric := 8.0;
  v_streak int;
  -- Score components
  s_nutrition numeric;
  s_hydration numeric;
  s_movement numeric;
  s_sleep numeric;
  s_consistency numeric;
  s_total numeric;
  -- Temp
  cal_ratio numeric;
  dur_score numeric;
  tgt_score numeric;
BEGIN

  -- Update profile with 7-day streak and proper targets
  UPDATE profiles SET
    current_streak = 7,
    longevity_score = 74,
    daily_calorie_target = 2100,
    protein_target = 160,
    carbs_target = 210,
    fat_target = 70,
    water_goal_glasses = 8,
    meals_per_day = 3
  WHERE id = uid;

  -- Loop through 7 days (6 days ago -> today)
  FOR day_offset IN REVERSE 6..0 LOOP
    d := current_date - day_offset;
    v_streak := 7 - day_offset;

    -- ========================================================================
    -- MEALS (3 per day + optional snack)
    -- ========================================================================

    -- Mic dejun (breakfast) ~400-500 cal
    meal_id_breakfast := gen_random_uuid();
    INSERT INTO meals (id, user_id, meal_type, total_calories, total_protein, total_carbs, total_fat, health_score, ai_tip, proverb_key, logged_at)
    VALUES (
      meal_id_breakfast, uid, 'Mic dejun',
      CASE day_offset
        WHEN 6 THEN 420 WHEN 5 THEN 380 WHEN 4 THEN 450
        WHEN 3 THEN 400 WHEN 2 THEN 470 WHEN 1 THEN 390 ELSE 440
      END,
      CASE day_offset
        WHEN 6 THEN 28 WHEN 5 THEN 22 WHEN 4 THEN 32
        WHEN 3 THEN 26 WHEN 2 THEN 30 WHEN 1 THEN 24 ELSE 29
      END,
      CASE day_offset
        WHEN 6 THEN 45 WHEN 5 THEN 50 WHEN 4 THEN 40
        WHEN 3 THEN 48 WHEN 2 THEN 42 WHEN 1 THEN 52 ELSE 44
      END,
      CASE day_offset
        WHEN 6 THEN 14 WHEN 5 THEN 12 WHEN 4 THEN 18
        WHEN 3 THEN 13 WHEN 2 THEN 20 WHEN 1 THEN 11 ELSE 16
      END,
      CASE day_offset
        WHEN 6 THEN 8 WHEN 5 THEN 7 WHEN 4 THEN 9
        WHEN 3 THEN 8 WHEN 2 THEN 8 WHEN 1 THEN 7 ELSE 9
      END,
      'Mic dejun echilibrat! Proteinele te vor ajuta sa ramai satula mai mult timp.',
      'proverb_morning',
      d + interval '8 hours' + (day_offset * interval '12 minutes')
    );

    -- Breakfast items
    IF day_offset IN (6, 3, 0) THEN
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_breakfast, 'Ouă ochiuri', '2 bucăți', 180, 14, 2, 12),
        (meal_id_breakfast, 'Pâine integrală', '2 felii', 140, 8, 24, 2),
        (meal_id_breakfast, 'Avocado', '50g', 80, 1, 4, 7),
        (meal_id_breakfast, 'Roșii cherry', '5 bucăți', 20, 1, 4, 0);
    ELSIF day_offset IN (5, 1) THEN
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_breakfast, 'Iaurt grecesc', '200g', 130, 12, 8, 6),
        (meal_id_breakfast, 'Granola', '40g', 180, 5, 28, 6),
        (meal_id_breakfast, 'Banană', '1 bucată', 90, 1, 22, 0);
    ELSE
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_breakfast, 'Omletă cu legume', '3 ouă', 250, 20, 6, 16),
        (meal_id_breakfast, 'Brânză feta', '30g', 80, 4, 1, 6),
        (meal_id_breakfast, 'Pâine', '1 felie', 100, 4, 18, 2);
    END IF;

    -- Prânz (lunch) ~650-800 cal
    meal_id_lunch := gen_random_uuid();
    INSERT INTO meals (id, user_id, meal_type, total_calories, total_protein, total_carbs, total_fat, health_score, ai_tip, proverb_key, logged_at)
    VALUES (
      meal_id_lunch, uid, 'Prânz',
      CASE day_offset
        WHEN 6 THEN 720 WHEN 5 THEN 680 WHEN 4 THEN 750
        WHEN 3 THEN 700 WHEN 2 THEN 780 WHEN 1 THEN 660 ELSE 740
      END,
      CASE day_offset
        WHEN 6 THEN 45 WHEN 5 THEN 40 WHEN 4 THEN 50
        WHEN 3 THEN 42 WHEN 2 THEN 48 WHEN 1 THEN 38 ELSE 46
      END,
      CASE day_offset
        WHEN 6 THEN 65 WHEN 5 THEN 70 WHEN 4 THEN 60
        WHEN 3 THEN 68 WHEN 2 THEN 62 WHEN 1 THEN 72 ELSE 64
      END,
      CASE day_offset
        WHEN 6 THEN 25 WHEN 5 THEN 22 WHEN 4 THEN 30
        WHEN 3 THEN 24 WHEN 2 THEN 32 WHEN 1 THEN 20 ELSE 28
      END,
      CASE day_offset
        WHEN 6 THEN 9 WHEN 5 THEN 8 WHEN 4 THEN 8
        WHEN 3 THEN 9 WHEN 2 THEN 7 WHEN 1 THEN 8 ELSE 9
      END,
      'Prânz bogat în proteine și fibre! Excelent pentru energie susținută.',
      'proverb_lunch',
      d + interval '13 hours' + (day_offset * interval '8 minutes')
    );

    -- Lunch items
    IF day_offset IN (6, 2) THEN
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_lunch, 'Piept de pui la grătar', '200g', 330, 62, 0, 7),
        (meal_id_lunch, 'Orez brun', '150g gătit', 180, 4, 38, 2),
        (meal_id_lunch, 'Salată mixtă', '200g', 80, 3, 12, 1),
        (meal_id_lunch, 'Ulei de măsline', '1 lingură', 120, 0, 0, 14);
    ELSIF day_offset IN (5, 0) THEN
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_lunch, 'Somon la cuptor', '180g', 350, 40, 0, 20),
        (meal_id_lunch, 'Cartofi copți', '200g', 180, 4, 40, 0),
        (meal_id_lunch, 'Broccoli', '150g', 50, 4, 8, 1),
        (meal_id_lunch, 'Lămâie + sos', '30ml', 40, 0, 4, 3);
    ELSIF day_offset IN (4, 1) THEN
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_lunch, 'Ciorbă de legume cu pui', '400ml', 280, 24, 20, 10),
        (meal_id_lunch, 'Pâine', '2 felii', 200, 6, 36, 2),
        (meal_id_lunch, 'Salată de varză', '150g', 60, 2, 10, 1),
        (meal_id_lunch, 'Smântână', '30g', 60, 1, 2, 5);
    ELSE
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_lunch, 'Paste cu sos de roșii și carne', '350g', 480, 30, 50, 16),
        (meal_id_lunch, 'Parmezan', '20g', 80, 7, 1, 6),
        (meal_id_lunch, 'Salată verde', '100g', 30, 2, 4, 0),
        (meal_id_lunch, 'Ulei de măsline', '1 lingurită', 40, 0, 0, 5);
    END IF;

    -- Cină (dinner) ~550-650 cal
    meal_id_dinner := gen_random_uuid();
    INSERT INTO meals (id, user_id, meal_type, total_calories, total_protein, total_carbs, total_fat, health_score, ai_tip, proverb_key, logged_at)
    VALUES (
      meal_id_dinner, uid, 'Cină',
      CASE day_offset
        WHEN 6 THEN 580 WHEN 5 THEN 550 WHEN 4 THEN 620
        WHEN 3 THEN 560 WHEN 2 THEN 600 WHEN 1 THEN 540 ELSE 590
      END,
      CASE day_offset
        WHEN 6 THEN 38 WHEN 5 THEN 35 WHEN 4 THEN 42
        WHEN 3 THEN 36 WHEN 2 THEN 40 WHEN 1 THEN 34 ELSE 39
      END,
      CASE day_offset
        WHEN 6 THEN 50 WHEN 5 THEN 55 WHEN 4 THEN 48
        WHEN 3 THEN 52 WHEN 2 THEN 46 WHEN 1 THEN 56 ELSE 49
      END,
      CASE day_offset
        WHEN 6 THEN 18 WHEN 5 THEN 15 WHEN 4 THEN 22
        WHEN 3 THEN 16 WHEN 2 THEN 24 WHEN 1 THEN 14 ELSE 20
      END,
      CASE day_offset
        WHEN 6 THEN 8 WHEN 5 THEN 9 WHEN 4 THEN 7
        WHEN 3 THEN 8 WHEN 2 THEN 8 WHEN 1 THEN 9 ELSE 8
      END,
      'Cină ușoară și nutritivă. Perfect pentru un somn odihnitor!',
      'proverb_evening',
      d + interval '19 hours' + (day_offset * interval '5 minutes')
    );

    -- Dinner items
    IF day_offset IN (6, 3) THEN
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_dinner, 'Pește alb la cuptor', '200g', 220, 40, 0, 6),
        (meal_id_dinner, 'Legume la grătar', '250g', 120, 4, 20, 3),
        (meal_id_dinner, 'Hummus', '60g', 100, 5, 10, 6),
        (meal_id_dinner, 'Pâine pita', '1 bucată', 140, 5, 26, 2);
    ELSIF day_offset IN (5, 0) THEN
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_dinner, 'Supă cremă de dovleac', '350ml', 180, 6, 25, 6),
        (meal_id_dinner, 'Piept de curcan', '150g', 200, 35, 0, 5),
        (meal_id_dinner, 'Salată cu nuci', '150g', 160, 6, 10, 10);
    ELSE
      INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
        (meal_id_dinner, 'Tofu stir-fry cu legume', '300g', 320, 22, 30, 14),
        (meal_id_dinner, 'Orez jasmine', '120g gătit', 150, 3, 32, 0),
        (meal_id_dinner, 'Sos soia', '15ml', 10, 1, 1, 0),
        (meal_id_dinner, 'Ulei de susan', '1 lingurită', 40, 0, 0, 5);
    END IF;

    -- Gustare (snack) on some days ~150-250 cal
    IF day_offset IN (6, 4, 2, 0) THEN
      meal_id_snack := gen_random_uuid();
      INSERT INTO meals (id, user_id, meal_type, total_calories, total_protein, total_carbs, total_fat, health_score, ai_tip, proverb_key, logged_at)
      VALUES (
        meal_id_snack, uid, 'Gustare',
        CASE day_offset
          WHEN 6 THEN 200 WHEN 4 THEN 180 WHEN 2 THEN 220 ELSE 190
        END,
        CASE day_offset
          WHEN 6 THEN 8 WHEN 4 THEN 6 WHEN 2 THEN 10 ELSE 7
        END,
        CASE day_offset
          WHEN 6 THEN 25 WHEN 4 THEN 28 WHEN 2 THEN 22 ELSE 26
        END,
        CASE day_offset
          WHEN 6 THEN 8 WHEN 4 THEN 6 WHEN 2 THEN 10 ELSE 7
        END,
        7,
        'Gustare inteligentă! Combinația de fibre și proteine menține glicemia stabilă.',
        'proverb_snack',
        d + interval '16 hours'
      );

      IF day_offset IN (6, 0) THEN
        INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
          (meal_id_snack, 'Măr', '1 bucată', 80, 0, 20, 0),
          (meal_id_snack, 'Unt de arahide', '1 lingură', 100, 4, 4, 8);
      ELSE
        INSERT INTO meal_items (meal_id, name, quantity, calories, protein, carbs, fat) VALUES
          (meal_id_snack, 'Mix de nuci', '30g', 180, 6, 8, 14);
      END IF;
    END IF;

    -- ========================================================================
    -- WATER LOGS (6-8 glasses per day)
    -- ========================================================================
    INSERT INTO water_logs (user_id, glasses, target, log_date) VALUES (
      uid,
      CASE day_offset
        WHEN 6 THEN 7 WHEN 5 THEN 8 WHEN 4 THEN 8
        WHEN 3 THEN 6 WHEN 2 THEN 8 WHEN 1 THEN 7 ELSE 8
      END,
      8,
      d
    ) ON CONFLICT (user_id, log_date) DO UPDATE SET
      glasses = EXCLUDED.glasses,
      target = EXCLUDED.target;

    -- ========================================================================
    -- WELLNESS COMPLETIONS (3-5 exercises per day)
    -- ========================================================================
    -- Everyone gets stretching and mers_dupa_masa
    INSERT INTO wellness_completions (user_id, exercise_id, completed_date) VALUES
      (uid, 'stretching', d),
      (uid, 'mers_dupa_masa', d)
    ON CONFLICT (user_id, exercise_id, completed_date) DO NOTHING;

    -- Add more exercises based on the day
    IF day_offset IN (6, 4, 2, 0) THEN
      INSERT INTO wellness_completions (user_id, exercise_id, completed_date) VALUES
        (uid, 'genuflexiuni', d),
        (uid, 'plank', d),
        (uid, 'respiratie', d)
      ON CONFLICT (user_id, exercise_id, completed_date) DO NOTHING;
    ELSIF day_offset IN (5, 1) THEN
      INSERT INTO wellness_completions (user_id, exercise_id, completed_date) VALUES
        (uid, 'glute_bridge', d),
        (uid, 'respiratie', d)
      ON CONFLICT (user_id, exercise_id, completed_date) DO NOTHING;
    ELSE
      INSERT INTO wellness_completions (user_id, exercise_id, completed_date) VALUES
        (uid, 'genuflexiuni', d)
      ON CONFLICT (user_id, exercise_id, completed_date) DO NOTHING;
    END IF;

    -- ========================================================================
    -- DAILY HEALTH LOGS (calculated scores)
    -- ========================================================================

    -- Get values for this day
    v_water := CASE day_offset
      WHEN 6 THEN 7 WHEN 5 THEN 8 WHEN 4 THEN 8
      WHEN 3 THEN 6 WHEN 2 THEN 8 WHEN 1 THEN 7 ELSE 8
    END;

    v_exercises_done := CASE
      WHEN day_offset IN (6, 4, 2, 0) THEN 5
      WHEN day_offset IN (5, 1) THEN 4
      ELSE 3
    END;

    v_sleep := CASE day_offset
      WHEN 6 THEN 7.5 WHEN 5 THEN 8.0 WHEN 4 THEN 7.0
      WHEN 3 THEN 6.5 WHEN 2 THEN 8.5 WHEN 1 THEN 7.5 ELSE 7.8
    END;

    -- Meals logged count
    v_meals_logged := CASE
      WHEN day_offset IN (6, 4, 2, 0) THEN 4  -- 3 meals + snack
      ELSE 3
    END;

    -- Total calories for the day
    SELECT COALESCE(SUM(total_calories), 0) INTO v_cal
    FROM meals WHERE user_id = uid AND logged_at::date = d;

    -- Average health score
    SELECT COALESCE(AVG(health_score), 0) INTO v_health_score
    FROM meals WHERE user_id = uid AND logged_at::date = d AND health_score > 0;

    -- ── NUTRITION (20 pts) ──
    cal_ratio := v_cal::numeric / v_cal_target;
    s_nutrition := (8.0 * GREATEST(0, 1.0 - ABS(cal_ratio - 1.0)))  -- calorie adherence
                 + (LEAST(v_health_score, 10) * 0.8)                  -- AI health score
                 + LEAST(4, v_meals_logged * 1.33);                    -- macro balance
    s_nutrition := LEAST(s_nutrition, 20);

    -- ── HYDRATION (10 pts) ──
    s_hydration := 10.0 * LEAST(1.0, v_water::numeric / v_water_target);

    -- ── MOVEMENT (20 pts) ── (no HealthKit, scale to 20)
    s_movement := 20.0 * LEAST(1.0, v_exercises_done::numeric / v_exercises_total);

    -- ── SLEEP (20 pts) ──
    IF v_sleep >= 7 AND v_sleep <= 9 THEN
      dur_score := 15.0;
    ELSIF v_sleep < 7 THEN
      dur_score := 15.0 * GREATEST(0, (v_sleep - 2.0) / 5.0);
    ELSE
      dur_score := GREATEST(8, 15.0 - (v_sleep - 9.0) * 2.33);
    END IF;
    tgt_score := 5.0 * GREATEST(0, 1.0 - ABS(v_sleep / v_sleep_target - 1.0));
    s_sleep := LEAST(dur_score + tgt_score, 20);

    -- ── CONSISTENCY (20 pts) ──
    s_consistency := LEAST(20,
      7.0                                                    -- meals logged
      + (CASE WHEN v_exercises_done > 0 THEN 4.0 ELSE 0 END)  -- exercise
      + (CASE WHEN v_sleep >= 6 THEN 4.0 ELSE 0 END)          -- sleep
      + LEAST(5.0, v_streak * 0.5)                              -- streak bonus
    );

    s_total := LEAST(100, s_nutrition + s_hydration + s_movement + s_sleep + s_consistency);

    INSERT INTO daily_health_logs (
      user_id, log_date, steps, resting_heart_rate, hrv_ms,
      active_energy_kcal, sleep_hours, sleep_target,
      water_glasses, water_target, meals_logged, avg_health_score,
      total_calories, calorie_target, exercises_completed, exercises_total,
      score_nutrition, score_hydration, score_movement, score_sleep,
      score_recovery, score_consistency, total_score, healthkit_connected
    ) VALUES (
      uid, d, NULL, NULL, NULL,
      NULL, v_sleep, v_sleep_target,
      v_water, v_water_target, v_meals_logged, v_health_score,
      v_cal, v_cal_target, v_exercises_done, v_exercises_total,
      ROUND(s_nutrition, 2), ROUND(s_hydration, 2), ROUND(s_movement, 2), ROUND(s_sleep, 2),
      0, ROUND(s_consistency, 2), ROUND(s_total, 2), false
    ) ON CONFLICT (user_id, log_date) DO UPDATE SET
      sleep_hours = EXCLUDED.sleep_hours,
      water_glasses = EXCLUDED.water_glasses,
      water_target = EXCLUDED.water_target,
      meals_logged = EXCLUDED.meals_logged,
      avg_health_score = EXCLUDED.avg_health_score,
      total_calories = EXCLUDED.total_calories,
      calorie_target = EXCLUDED.calorie_target,
      exercises_completed = EXCLUDED.exercises_completed,
      exercises_total = EXCLUDED.exercises_total,
      score_nutrition = EXCLUDED.score_nutrition,
      score_hydration = EXCLUDED.score_hydration,
      score_movement = EXCLUDED.score_movement,
      score_sleep = EXCLUDED.score_sleep,
      score_recovery = EXCLUDED.score_recovery,
      score_consistency = EXCLUDED.score_consistency,
      total_score = EXCLUDED.total_score;

  END LOOP;

  RAISE NOTICE 'Seed complete! 7 days of demo data inserted for user %', uid;
END $$;
