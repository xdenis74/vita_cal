-- Migration: Add rich exercise descriptions to exercise_library
-- Date: 2026-03-31
-- Description: Adds primary/secondary muscles, instructions (RO/EN), tips, and common mistakes for all exercises

-- ============================================================
-- STEP 1: Add new columns
-- ============================================================

ALTER TABLE exercise_library ADD COLUMN IF NOT EXISTS muscles_primary TEXT;
ALTER TABLE exercise_library ADD COLUMN IF NOT EXISTS muscles_secondary TEXT;
ALTER TABLE exercise_library ADD COLUMN IF NOT EXISTS instructions_en TEXT;
ALTER TABLE exercise_library ADD COLUMN IF NOT EXISTS tips TEXT;
ALTER TABLE exercise_library ADD COLUMN IF NOT EXISTS tips_en TEXT;
ALTER TABLE exercise_library ADD COLUMN IF NOT EXISTS common_mistakes TEXT;
ALTER TABLE exercise_library ADD COLUMN IF NOT EXISTS common_mistakes_en TEXT;

-- ============================================================
-- STEP 2: Update all exercises with rich content
-- ============================================================

-- ************************************************************
-- CHEST EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe bancă cu picioarele ferm pe sol. 2. Apucă bara la lățimea umerilor sau puțin mai lat. 3. Coboară bara controlat până la piept. 4. Împinge bara înapoi sus până la extensia completă a brațelor. 5. Menține omoplații retrași pe tot parcursul mișcării.',
  instructions_en = '1. Lie flat on the bench with feet firmly on the floor. 2. Grip the bar at shoulder width or slightly wider. 3. Lower the bar with control to your chest. 4. Press the bar back up to full arm extension. 5. Keep shoulder blades retracted throughout the movement.',
  muscles_primary = 'Piept (pectoral mare)',
  muscles_secondary = 'Triceps, Deltoid anterior',
  tips = 'Ține omoplații retrași și pieptul sus. Coboară bara controlat până la partea inferioară a pieptului. Împinge picioarele în sol pentru stabilitate.',
  tips_en = 'Keep shoulder blades retracted and chest up. Lower the bar with control to the lower chest. Drive feet into the floor for stability.',
  common_mistakes = 'Ridicarea fesierilor de pe bancă. Coborârea prea rapidă a barei. Prinderea prea îngustă sau prea largă.',
  common_mistakes_en = 'Lifting hips off the bench. Lowering the bar too fast. Gripping too narrow or too wide.'
WHERE name_en = 'Barbell Bench Press';

UPDATE exercise_library SET
  instructions = '1. Reglează banca la un unghi de 30-45 de grade. 2. Întinde-te pe bancă și apucă bara la lățimea umerilor. 3. Coboară bara controlat până la partea superioară a pieptului. 4. Împinge bara înapoi sus până la extensia completă. 5. Menține omoplații lipiți de bancă.',
  instructions_en = '1. Set the bench to a 30-45 degree angle. 2. Lie back on the bench and grip the bar at shoulder width. 3. Lower the bar with control to the upper chest. 4. Press the bar back up to full extension. 5. Keep shoulder blades pinned to the bench.',
  muscles_primary = 'Piept superior (pectoral mare - porțiunea claviculară)',
  muscles_secondary = 'Triceps, Deltoid anterior',
  tips = 'Nu ridica unghiul peste 45 de grade pentru a menține accentul pe piept. Coboară bara spre claviculă. Menține arcul natural al spatelui.',
  tips_en = 'Do not raise the angle above 45 degrees to keep the focus on the chest. Lower the bar toward the collarbone. Maintain the natural arch of the back.',
  common_mistakes = 'Unghiul bancii prea mare (devine presă de umeri). Coborârea barei prea jos pe piept. Ridicarea umerilor de pe bancă.',
  common_mistakes_en = 'Bench angle too steep (turns into a shoulder press). Lowering the bar too low on the chest. Lifting shoulders off the bench.'
WHERE name_en = 'Incline Barbell Bench Press';

UPDATE exercise_library SET
  instructions = '1. Reglează banca în poziție declinată și fixează picioarele. 2. Apucă bara la lățimea umerilor. 3. Coboară bara controlat până la partea inferioară a pieptului. 4. Împinge bara înapoi sus până la extensia completă. 5. Menține spatele lipit de bancă.',
  instructions_en = '1. Set the bench to a decline position and secure your feet. 2. Grip the bar at shoulder width. 3. Lower the bar with control to the lower chest. 4. Press the bar back up to full extension. 5. Keep your back flat against the bench.',
  muscles_primary = 'Piept inferior (pectoral mare - porțiunea sternală)',
  muscles_secondary = 'Triceps, Deltoid anterior',
  tips = 'Controlează bara în ambele direcții. Cere ajutor la ridicarea barei din suport. Nu folosi un unghi prea abrupt.',
  tips_en = 'Control the bar in both directions. Ask for a spotter to hand off the bar. Do not use too steep of a decline.',
  common_mistakes = 'Folosirea unui unghi prea mare de declin. Coborârea barei spre gât. Lipsa controlului la coborâre.',
  common_mistakes_en = 'Using too steep of a decline angle. Lowering the bar toward the neck. Lack of control on the descent.'
WHERE name_en = 'Decline Barbell Bench Press';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe bancă cu câte un ganteră în fiecare mână. 2. Începe cu ganterele deasupra pieptului, brațele întinse. 3. Coboară ganterele controlat pe lângă piept. 4. Împinge ganterele înapoi sus apropiind-le una de alta. 5. Menține omoplații retrași.',
  instructions_en = '1. Lie flat on the bench with a dumbbell in each hand. 2. Start with the dumbbells above your chest, arms extended. 3. Lower the dumbbells with control to the sides of your chest. 4. Press the dumbbells back up, bringing them closer together. 5. Keep shoulder blades retracted.',
  muscles_primary = 'Piept (pectoral mare)',
  muscles_secondary = 'Triceps, Deltoid anterior',
  tips = 'Rotește ușor ganterele spre interior în vârf. Coboară mai adânc decât la bara pentru un stretch mai bun. Controlează greutatea pe tot parcursul.',
  tips_en = 'Slightly rotate the dumbbells inward at the top. Lower deeper than with a barbell for a better stretch. Control the weight throughout.',
  common_mistakes = 'Ganterele se ciocnesc sus cu forță. Coborârea prea rapidă. Folosirea unei greutăți prea mari cu formă proastă.',
  common_mistakes_en = 'Clanking dumbbells together at the top. Lowering too fast. Using too much weight with poor form.'
WHERE name_en = 'Dumbbell Bench Press';

UPDATE exercise_library SET
  instructions = '1. Reglează banca la 30-45 de grade și ia ganterele. 2. Întinde-te pe bancă cu ganterele la nivelul umerilor. 3. Împinge ganterele sus și spre centru. 4. Coboară controlat până la nivelul pieptului. 5. Menține coatele la un unghi de aproximativ 45 de grade.',
  instructions_en = '1. Set the bench to 30-45 degrees and grab the dumbbells. 2. Lie back with the dumbbells at shoulder level. 3. Press the dumbbells up and toward the center. 4. Lower with control to chest level. 5. Keep elbows at approximately a 45-degree angle.',
  muscles_primary = 'Piept superior (pectoral mare - porțiunea claviculară)',
  muscles_secondary = 'Triceps, Deltoid anterior',
  tips = 'Concentrează-te pe contracția pieptului superior. Nu ridica unghiul bancii peste 45 de grade. Menține o ușoară retragere a omoplațiilor.',
  tips_en = 'Focus on the upper chest contraction. Do not raise the bench angle above 45 degrees. Maintain a slight shoulder blade retraction.',
  common_mistakes = 'Unghiul bancii prea mare. Împingerea cu umerii în loc de piept. Folosirea impulsului în loc de mișcare controlată.',
  common_mistakes_en = 'Bench angle too steep. Pressing with the shoulders instead of the chest. Using momentum instead of controlled movement.'
WHERE name_en = 'Incline Dumbbell Press';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe bancă cu câte un ganteră în fiecare mână. 2. Începe cu brațele întinse deasupra pieptului, palmele față în față. 3. Coboară ganterele în arc larg, cu coatele ușor flexate. 4. Coboară până simți un stretch în piept. 5. Revino pe aceeași traiectorie strângând pieptul.',
  instructions_en = '1. Lie flat on the bench with a dumbbell in each hand. 2. Start with arms extended above the chest, palms facing each other. 3. Lower the dumbbells in a wide arc with slightly bent elbows. 4. Lower until you feel a stretch in the chest. 5. Return along the same path, squeezing the chest.',
  muscles_primary = 'Piept (pectoral mare)',
  muscles_secondary = 'Deltoid anterior, Biceps (stabilizator)',
  tips = 'Menține o ușoară flexie constantă în coate. Concentrează-te pe stretchul și contracția pieptului. Controlează faza negativă.',
  tips_en = 'Maintain a slight constant bend in the elbows. Focus on the chest stretch and contraction. Control the negative phase.',
  common_mistakes = 'Coatele prea drepte (stres pe articulație). Coborârea prea adâncă. Folosirea unei greutăți prea mari.',
  common_mistakes_en = 'Elbows too straight (joint stress). Lowering too deep. Using too much weight.'
WHERE name_en = 'Dumbbell Flyes';

UPDATE exercise_library SET
  instructions = '1. Reglează banca la 30-45 de grade cu câte un ganteră în fiecare mână. 2. Începe cu brațele întinse deasupra pieptului, palmele față în față. 3. Coboară ganterele în arc larg cu coatele ușor flexate. 4. Coboară până simți stretch în pieptul superior. 5. Revino strângând pieptul.',
  instructions_en = '1. Set the bench to 30-45 degrees with a dumbbell in each hand. 2. Start with arms extended above the chest, palms facing each other. 3. Lower the dumbbells in a wide arc with slightly bent elbows. 4. Lower until you feel a stretch in the upper chest. 5. Return by squeezing the chest.',
  muscles_primary = 'Piept superior (pectoral mare - porțiunea claviculară)',
  muscles_secondary = 'Deltoid anterior, Biceps (stabilizator)',
  tips = 'Menține unghiul coatelor constant pe tot parcursul. Concentrează-te pe stretchul pieptului superior. Folosește o greutate moderată.',
  tips_en = 'Keep the elbow angle constant throughout. Focus on the upper chest stretch. Use a moderate weight.',
  common_mistakes = 'Transformarea într-o presă cu gantera (coatele se flexează prea mult). Unghiul bancii prea mare. Pierderea controlului la coborâre.',
  common_mistakes_en = 'Turning it into a dumbbell press (elbows bend too much). Bench angle too steep. Losing control on the descent.'
WHERE name_en = 'Incline Dumbbell Flyes';

UPDATE exercise_library SET
  instructions = '1. Reglează scripetele la înălțimea umerilor sau mai sus. 2. Apucă mânerele și fă un pas înainte. 3. Cu coatele ușor flexate, adu mâinile împreună în fața pieptului. 4. Strânge pieptul la vârf. 5. Revino controlat la poziția de start.',
  instructions_en = '1. Set the pulleys at shoulder height or above. 2. Grab the handles and step forward. 3. With slightly bent elbows, bring your hands together in front of your chest. 4. Squeeze the chest at the top. 5. Return with control to the starting position.',
  muscles_primary = 'Piept (pectoral mare)',
  muscles_secondary = 'Deltoid anterior, Biceps (stabilizator)',
  tips = 'Menține o ușoară flexie în coate. Concentrează-te pe contracția pieptului, nu pe mișcarea brațelor. Controlează faza de întoarcere.',
  tips_en = 'Maintain a slight bend in the elbows. Focus on the chest contraction, not the arm movement. Control the return phase.',
  common_mistakes = 'Folosirea impulsului corpului. Flexarea excesivă a coatelor. Aplicarea unei greutăți prea mari.',
  common_mistakes_en = 'Using body momentum. Excessive elbow bending. Applying too much weight.'
WHERE name_en = 'Cable Crossover';

UPDATE exercise_library SET
  instructions = '1. Poziționează-te cu mâinile la lățimea umerilor pe sol. 2. Menține corpul drept de la cap la călcâie. 3. Coboară pieptul spre sol flexând coatele. 4. Coboară până pieptul aproape atinge solul. 5. Împinge înapoi sus până la extensia completă.',
  instructions_en = '1. Place your hands shoulder-width apart on the floor. 2. Keep your body straight from head to heels. 3. Lower your chest toward the floor by bending your elbows. 4. Lower until your chest almost touches the floor. 5. Push back up to full extension.',
  muscles_primary = 'Piept (pectoral mare)',
  muscles_secondary = 'Triceps, Deltoid anterior, Core',
  tips = 'Menține abdomenul contractat pe tot parcursul. Coatele la 45 de grade, nu la 90. Respiră: inspiri la coborâre, expiri la urcare.',
  tips_en = 'Keep your core engaged throughout. Elbows at 45 degrees, not 90. Breathe: inhale on the way down, exhale on the way up.',
  common_mistakes = 'Lăsarea șoldurilor în jos (arcuirea spatelui). Amplitudinea incompletă. Coatele prea deschise la 90 de grade.',
  common_mistakes_en = 'Letting hips sag (arching the back). Incomplete range of motion. Elbows flared out at 90 degrees.'
WHERE name_en = 'Push-ups';

UPDATE exercise_library SET
  instructions = '1. Reglează scaunul și greutatea pe aparat. 2. Așază-te cu spatele lipit de spătar. 3. Apucă mânerele la nivelul pieptului. 4. Împinge mânerele înainte până la extensia brațelor. 5. Revino controlat la poziția de start.',
  instructions_en = '1. Adjust the seat and weight on the machine. 2. Sit with your back against the pad. 3. Grip the handles at chest level. 4. Push the handles forward to arm extension. 5. Return with control to the starting position.',
  muscles_primary = 'Piept (pectoral mare)',
  muscles_secondary = 'Triceps, Deltoid anterior',
  tips = 'Menține spatele lipit de spătar. Concentrează-te pe contracția pieptului. Nu bloca coatele în extensie completă.',
  tips_en = 'Keep your back against the pad. Focus on the chest contraction. Do not lock out elbows at full extension.',
  common_mistakes = 'Ridicarea umerilor spre urechi. Folosirea impulsului. Blocarea coatelor în extensie.',
  common_mistakes_en = 'Shrugging shoulders toward ears. Using momentum. Locking elbows at extension.'
WHERE name_en = 'Machine Chest Press';

-- ************************************************************
-- BACK EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Apucă bara de tracțiuni cu prindere pronată (palmele înainte) la lățimea umerilor sau mai lat. 2. Atârnă cu brațele complet întinse. 3. Trage-te în sus ducând pieptul spre bară. 4. Urcă până bărbia trece de bară. 5. Coboară controlat la poziția de start.',
  instructions_en = '1. Grip the pull-up bar with an overhand grip (palms facing away) at shoulder width or wider. 2. Hang with arms fully extended. 3. Pull yourself up, driving your chest toward the bar. 4. Rise until your chin passes the bar. 5. Lower with control to the starting position.',
  muscles_primary = 'Dorsal mare, Rotund mare',
  muscles_secondary = 'Biceps, Romboid, Trapez inferior',
  tips = 'Inițiază mișcarea retrăgând omoplații. Evită legănarea corpului. Concentrează-te pe a duce coatele în jos și spre spate.',
  tips_en = 'Initiate the movement by retracting the shoulder blades. Avoid swinging the body. Focus on driving elbows down and back.',
  common_mistakes = 'Legănarea corpului pentru impuls. Amplitudinea incompletă (nu treci bărbia de bară). Lipsa controlului la coborâre.',
  common_mistakes_en = 'Swinging the body for momentum. Incomplete range of motion (chin not clearing the bar). Lack of control on the descent.'
WHERE name_en = 'Pull-ups';

UPDATE exercise_library SET
  instructions = '1. Apucă bara cu prindere supinată (palmele spre tine) la lățimea umerilor. 2. Atârnă cu brațele complet întinse. 3. Trage-te în sus ducând pieptul spre bară. 4. Urcă până bărbia trece de bară. 5. Coboară controlat.',
  instructions_en = '1. Grip the bar with an underhand grip (palms facing you) at shoulder width. 2. Hang with arms fully extended. 3. Pull yourself up, driving your chest toward the bar. 4. Rise until your chin passes the bar. 5. Lower with control.',
  muscles_primary = 'Dorsal mare, Biceps',
  muscles_secondary = 'Romboid, Trapez inferior, Brahial',
  tips = 'Menține coatele aproape de corp. Concentrează-te pe strângerea spatelui sus. Coboară complet pentru stretch maxim.',
  tips_en = 'Keep elbows close to the body. Focus on squeezing the back at the top. Lower fully for maximum stretch.',
  common_mistakes = 'Folosirea excesivă a bicepșilor fără a angaja spatele. Legănarea corpului. Amplitudinea incompletă.',
  common_mistakes_en = 'Over-relying on biceps without engaging the back. Swinging the body. Incomplete range of motion.'
WHERE name_en = 'Chin-ups';

UPDATE exercise_library SET
  instructions = '1. Stai cu picioarele la lățimea umerilor, genunchii ușor flexați. 2. Apleacă-te de la șold până trunchiul e aproape paralel cu solul. 3. Apucă bara la lățimea umerilor. 4. Trage bara spre abdomenul inferior, strângând omoplații. 5. Coboară bara controlat.',
  instructions_en = '1. Stand with feet shoulder-width apart, knees slightly bent. 2. Hinge at the hips until your torso is nearly parallel to the floor. 3. Grip the bar at shoulder width. 4. Pull the bar toward your lower abdomen, squeezing the shoulder blades. 5. Lower the bar with control.',
  muscles_primary = 'Dorsal mare, Romboid, Trapez',
  muscles_secondary = 'Biceps, Erector spinal, Deltoid posterior',
  tips = 'Menține spatele drept pe tot parcursul. Trage bara spre buric, nu spre piept. Strânge omoplații în vârf.',
  tips_en = 'Keep your back straight throughout. Pull the bar toward your navel, not your chest. Squeeze shoulder blades at the top.',
  common_mistakes = 'Rotunjirea spatelui. Ridicarea trunchiului prea mult în timpul tragerii. Folosirea impulsului.',
  common_mistakes_en = 'Rounding the back. Raising the torso too much during the pull. Using momentum.'
WHERE name_en = 'Barbell Row';

UPDATE exercise_library SET
  instructions = '1. Pune un genunchi și o mână pe bancă pentru sprijin. 2. Cu cealaltă mână, ia gantera de pe sol. 3. Trage gantera spre șold, ducând cotul în sus. 4. Strânge omoplatul sus. 5. Coboară controlat.',
  instructions_en = '1. Place one knee and one hand on the bench for support. 2. With the other hand, pick up the dumbbell from the floor. 3. Pull the dumbbell toward your hip, driving your elbow up. 4. Squeeze the shoulder blade at the top. 5. Lower with control.',
  muscles_primary = 'Dorsal mare, Romboid',
  muscles_secondary = 'Biceps, Trapez, Deltoid posterior',
  tips = 'Menține spatele drept și paralel cu solul. Concentrează-te pe tragerea cotului, nu a mâinii. Evită rotația trunchiului.',
  tips_en = 'Keep your back straight and parallel to the floor. Focus on pulling the elbow, not the hand. Avoid torso rotation.',
  common_mistakes = 'Rotația trunchiului pentru a ridica greutatea. Folosirea impulsului. Amplitudinea incompletă.',
  common_mistakes_en = 'Rotating the torso to lift the weight. Using momentum. Incomplete range of motion.'
WHERE name_en = 'Dumbbell Row';

UPDATE exercise_library SET
  instructions = '1. Așază-te la aparat cu genunchii fixați sub pad. 2. Apucă bara largă cu prindere pronată, mai lat decât umerii. 3. Trage bara spre partea superioară a pieptului. 4. Strânge omoplații împreună în partea de jos. 5. Revino controlat la extensia completă.',
  instructions_en = '1. Sit at the machine with knees secured under the pad. 2. Grip the wide bar with an overhand grip, wider than shoulders. 3. Pull the bar toward the upper chest. 4. Squeeze the shoulder blades together at the bottom. 5. Return with control to full extension.',
  muscles_primary = 'Dorsal mare, Rotund mare',
  muscles_secondary = 'Biceps, Romboid, Trapez inferior',
  tips = 'Nu te lăsa pe spate exagerat. Concentrează-te pe coborârea coatelor, nu pe tragerea cu mâinile. Menține pieptul ridicat.',
  tips_en = 'Do not lean back excessively. Focus on driving elbows down, not pulling with hands. Keep your chest up.',
  common_mistakes = 'Înclinarea excesivă pe spate. Tragerea cu bicepșii în loc de spate. Eliberarea bruscă a greutății.',
  common_mistakes_en = 'Excessive leaning back. Pulling with biceps instead of back. Releasing the weight abruptly.'
WHERE name_en = 'Lat Pulldown';

UPDATE exercise_library SET
  instructions = '1. Așază-te la aparat cu picioarele pe platformă și genunchii ușor flexați. 2. Apucă mânerul cu ambele mâini. 3. Trage mânerul spre abdomen, strângând omoplații. 4. Menține pieptul ridicat și spatele drept. 5. Revino controlat la extensia completă.',
  instructions_en = '1. Sit at the machine with feet on the platform and knees slightly bent. 2. Grip the handle with both hands. 3. Pull the handle toward your abdomen, squeezing shoulder blades. 4. Keep your chest up and back straight. 5. Return with control to full extension.',
  muscles_primary = 'Dorsal mare, Romboid, Trapez',
  muscles_secondary = 'Biceps, Erector spinal',
  tips = 'Menține pieptul ridicat și umerii jos. Trage cotele înapoi, nu mâinile. Menține o ușoară flexie în genunchi.',
  tips_en = 'Keep your chest up and shoulders down. Pull elbows back, not hands. Maintain a slight bend in the knees.',
  common_mistakes = 'Balansarea trunchiului înainte și înapoi. Rotunjirea umerilor. Tragerea cu bicepșii.',
  common_mistakes_en = 'Rocking the torso back and forth. Rounding the shoulders. Pulling with the biceps.'
WHERE name_en = 'Seated Cable Row';

UPDATE exercise_library SET
  instructions = '1. Încarcă aparatul T-bar sau fixează bara într-un colț. 2. Stai deasupra barei cu picioarele la lățimea umerilor. 3. Apleacă-te de la șold, spatele drept, și apucă mânerul. 4. Trage bara spre piept strângând omoplații. 5. Coboară controlat.',
  instructions_en = '1. Load the T-bar machine or wedge a barbell into a corner. 2. Stand over the bar with feet shoulder-width apart. 3. Hinge at the hips, back straight, and grip the handle. 4. Pull the bar toward your chest, squeezing shoulder blades. 5. Lower with control.',
  muscles_primary = 'Dorsal mare, Romboid, Trapez',
  muscles_secondary = 'Biceps, Erector spinal, Deltoid posterior',
  tips = 'Menține spatele drept și pieptul ridicat. Trage spre abdomen, nu spre piept. Concentrează-te pe contracția spatelui.',
  tips_en = 'Keep your back straight and chest up. Pull toward the abdomen, not the chest. Focus on the back contraction.',
  common_mistakes = 'Rotunjirea spatelui. Ridicarea excesivă a trunchiului. Folosirea impulsului de la picioare.',
  common_mistakes_en = 'Rounding the back. Raising the torso excessively. Using leg momentum.'
WHERE name_en = 'T-Bar Row';

UPDATE exercise_library SET
  instructions = '1. Poziționează-te cu fața în jos pe aparatul de hiperextensii, șoldurile pe pad. 2. Încrucișează brațele pe piept sau pune mâinile la ceafă. 3. Coboară trunchiul controlat până la un unghi de 90 de grade. 4. Ridică trunchiul până corpul e drept. 5. Nu te hiperexinde dincolo de linia dreaptă.',
  instructions_en = '1. Position yourself face down on the hyperextension bench, hips on the pad. 2. Cross your arms over your chest or place hands behind your head. 3. Lower your torso with control to a 90-degree angle. 4. Raise your torso until your body is straight. 5. Do not hyperextend beyond a straight line.',
  muscles_primary = 'Erector spinal, Fesieri',
  muscles_secondary = 'Ischiogambieri',
  tips = 'Controlează mișcarea pe tot parcursul. Nu te ridica peste linia dreaptă a corpului. Contractă fesierii în vârf.',
  tips_en = 'Control the movement throughout. Do not rise past a straight body line. Contract the glutes at the top.',
  common_mistakes = 'Hiperextensia spatelui. Mișcarea prea rapidă. Folosirea impulsului în loc de control.',
  common_mistakes_en = 'Hyperextending the back. Moving too fast. Using momentum instead of control.'
WHERE name_en = 'Hyperextensions';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe bancă cu fața în sus, ținând o ganteră cu ambele mâini deasupra pieptului. 2. Cu coatele ușor flexate, coboară gantera înapoi dincolo de cap. 3. Coboară până simți un stretch în dorsal și piept. 4. Trage gantera înapoi deasupra pieptului. 5. Menține coatele la același unghi pe tot parcursul.',
  instructions_en = '1. Lie face up on the bench, holding a dumbbell with both hands above your chest. 2. With slightly bent elbows, lower the dumbbell back beyond your head. 3. Lower until you feel a stretch in the lats and chest. 4. Pull the dumbbell back above your chest. 5. Keep elbows at the same angle throughout.',
  muscles_primary = 'Dorsal mare, Piept (pectoral mare)',
  muscles_secondary = 'Triceps, Rotund mare, Dințat anterior',
  tips = 'Menține o flexie constantă în coate. Concentrează-te pe stretchul dorsalului. Folosește o greutate moderată.',
  tips_en = 'Maintain a constant bend in the elbows. Focus on the lat stretch. Use a moderate weight.',
  common_mistakes = 'Flexarea excesivă a coatelor (devine extensie de triceps). Coborârea prea adâncă. Arcuirea excesivă a spatelui.',
  common_mistakes_en = 'Excessive elbow bending (turns into a tricep extension). Lowering too deep. Excessive arching of the back.'
WHERE name_en = 'Dumbbell Pullover';

-- ************************************************************
-- SHOULDER EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu bara pe piept, prindere la lățimea umerilor. 2. Împinge bara deasupra capului până la extensia completă. 3. Menține abdomenul contractat și spatele drept. 4. Coboară bara controlat înapoi la piept. 5. Nu folosi impuls din picioare.',
  instructions_en = '1. Stand with the bar on your chest, grip at shoulder width. 2. Press the bar overhead to full extension. 3. Keep your core engaged and back straight. 4. Lower the bar with control back to chest. 5. Do not use leg drive.',
  muscles_primary = 'Deltoid anterior, Deltoid lateral',
  muscles_secondary = 'Triceps, Trapez superior, Dințat anterior',
  tips = 'Contractă fesierii și abdomenul pentru stabilitate. Împinge capul ușor înainte după ce bara trece de frunte. Menține încheieturile drepte.',
  tips_en = 'Squeeze glutes and core for stability. Push head slightly forward once bar clears the forehead. Keep wrists straight.',
  common_mistakes = 'Arcuirea excesivă a spatelui. Folosirea impulsului din picioare. Împingerea barei înainte în loc de deasupra capului.',
  common_mistakes_en = 'Excessive back arching. Using leg drive for momentum. Pressing the bar forward instead of overhead.'
WHERE name_en = 'Overhead Barbell Press';

UPDATE exercise_library SET
  instructions = '1. Stai pe bancă sau în picioare cu ganterele la nivelul umerilor. 2. Palmele orientate înainte, coatele sub gantere. 3. Împinge ganterele deasupra capului. 4. Apropiie ganterele ușor în vârf fără a le ciocni. 5. Coboară controlat la nivelul umerilor.',
  instructions_en = '1. Sit on a bench or stand with dumbbells at shoulder level. 2. Palms facing forward, elbows under dumbbells. 3. Press the dumbbells overhead. 4. Bring the dumbbells slightly closer at the top without clanking. 5. Lower with control to shoulder level.',
  muscles_primary = 'Deltoid anterior, Deltoid lateral',
  muscles_secondary = 'Triceps, Trapez superior',
  tips = 'Menține coatele direct sub gantere. Nu bloca coatele complet în vârf. Controlează faza de coborâre.',
  tips_en = 'Keep elbows directly under the dumbbells. Do not fully lock out elbows at the top. Control the lowering phase.',
  common_mistakes = 'Arcuirea spatelui. Coatele deplasate înainte. Folosirea impulsului.',
  common_mistakes_en = 'Arching the back. Elbows drifting forward. Using momentum.'
WHERE name_en = 'Overhead Dumbbell Press';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu câte un ganteră în fiecare mână, pe lângă corp. 2. Cu coatele ușor flexate, ridică ganterele lateral. 3. Ridică până brațele sunt paralele cu solul. 4. Menține o secundă sus. 5. Coboară controlat.',
  instructions_en = '1. Stand with a dumbbell in each hand, at your sides. 2. With slightly bent elbows, raise the dumbbells laterally. 3. Raise until arms are parallel to the floor. 4. Hold for a second at the top. 5. Lower with control.',
  muscles_primary = 'Deltoid lateral',
  muscles_secondary = 'Deltoid anterior, Trapez superior',
  tips = 'Conduce mișcarea cu coatele, nu cu mâinile. Gândește-te că torni apă dintr-o cană la vârf. Folosește o greutate mai mică cu formă perfectă.',
  tips_en = 'Lead the movement with elbows, not hands. Think of pouring water from a pitcher at the top. Use lighter weight with perfect form.',
  common_mistakes = 'Ridicarea umerilor spre urechi (trapez preia). Folosirea impulsului corpului. Greutate prea mare cu formă proastă.',
  common_mistakes_en = 'Shrugging shoulders toward ears (traps take over). Using body momentum. Too much weight with bad form.'
WHERE name_en = 'Lateral Raises';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu ganterele în fața coapselor, palmele spre corp. 2. Cu coatele ușor flexate, ridică ganterele înainte. 3. Ridică până brațele sunt paralele cu solul. 4. Menține o secundă sus. 5. Coboară controlat.',
  instructions_en = '1. Stand with dumbbells in front of your thighs, palms facing your body. 2. With slightly bent elbows, raise the dumbbells forward. 3. Raise until arms are parallel to the floor. 4. Hold for a second at the top. 5. Lower with control.',
  muscles_primary = 'Deltoid anterior',
  muscles_secondary = 'Deltoid lateral, Piept superior',
  tips = 'Nu ridica peste nivelul umerilor. Alternează brațele sau ridică simultan. Controlează faza de coborâre.',
  tips_en = 'Do not raise above shoulder level. Alternate arms or raise simultaneously. Control the lowering phase.',
  common_mistakes = 'Ridicarea prea sus (trapez preia). Balansarea corpului. Folosirea impulsului.',
  common_mistakes_en = 'Raising too high (traps take over). Swaying the body. Using momentum.'
WHERE name_en = 'Front Raises';

UPDATE exercise_library SET
  instructions = '1. Atașează o frânghie la scripetele la nivelul feței. 2. Apucă capetele frânghiei cu prindere neutră. 3. Trage frânghia spre față, separând capetele. 4. Strânge omoplații și rotește extern umerii. 5. Revino controlat.',
  instructions_en = '1. Attach a rope to the cable at face height. 2. Grip the rope ends with a neutral grip. 3. Pull the rope toward your face, separating the ends. 4. Squeeze shoulder blades and externally rotate shoulders. 5. Return with control.',
  muscles_primary = 'Deltoid posterior, Romboid, Trapez mijlociu',
  muscles_secondary = 'Rotatori externi, Infraspinos',
  tips = 'Trage spre urechi, nu spre gură. Concentrează-te pe rotația externă la vârf. Menține coatele ridicate.',
  tips_en = 'Pull toward ears, not mouth. Focus on external rotation at the top. Keep elbows elevated.',
  common_mistakes = 'Tragerea prea jos (devine rowing). Folosirea unei greutăți prea mari. Lipsa rotației externe.',
  common_mistakes_en = 'Pulling too low (becomes a row). Using too much weight. Lack of external rotation.'
WHERE name_en = 'Face Pulls';

UPDATE exercise_library SET
  instructions = '1. Stai lateral lângă scripete cu mânerul în mâna depărtată. 2. Scripetele reglat la nivelul inferior. 3. Cu cotul ușor flexat, ridică brațul lateral. 4. Ridică până la nivelul umerilor. 5. Coboară controlat.',
  instructions_en = '1. Stand sideways next to the cable with the handle in the far hand. 2. Cable set at the low position. 3. With a slightly bent elbow, raise your arm laterally. 4. Raise to shoulder level. 5. Lower with control.',
  muscles_primary = 'Deltoid lateral',
  muscles_secondary = 'Deltoid anterior, Trapez superior',
  tips = 'Menține tensiunea constantă din cablu. Conduce cu cotul. Folosește o greutate ușoară pentru control maxim.',
  tips_en = 'Maintain constant cable tension. Lead with the elbow. Use a light weight for maximum control.',
  common_mistakes = 'Folosirea impulsului corpului. Ridicarea umerilor. Flexarea excesivă a cotului.',
  common_mistakes_en = 'Using body momentum. Shrugging the shoulders. Excessive elbow bending.'
WHERE name_en = 'Cable Lateral Raises';

UPDATE exercise_library SET
  instructions = '1. Stai pe bancă cu ganterele la nivelul umerilor, palmele spre tine. 2. Împinge ganterele sus rotind palmele progresiv. 3. În vârf palmele să fie orientate înainte. 4. Coboară rotind palmele înapoi spre tine. 5. Termină cu palmele spre față la nivelul umerilor.',
  instructions_en = '1. Sit on a bench with dumbbells at shoulder level, palms facing you. 2. Press the dumbbells up while progressively rotating palms. 3. At the top, palms should face forward. 4. Lower while rotating palms back toward you. 5. Finish with palms facing you at shoulder level.',
  muscles_primary = 'Deltoid anterior, Deltoid lateral',
  muscles_secondary = 'Triceps, Trapez superior',
  tips = 'Rotația să fie fluidă pe tot parcursul. Coboară ganterele până la nivelul bărbiei. Controlează viteza mișcării.',
  tips_en = 'Rotation should be fluid throughout. Lower the dumbbells to chin level. Control the speed of the movement.',
  common_mistakes = 'Rotația bruscă în loc de graduală. Amplitudinea incompletă. Arcuirea spatelui.',
  common_mistakes_en = 'Abrupt rotation instead of gradual. Incomplete range of motion. Arching the back.'
WHERE name_en = 'Arnold Press';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu câte un ganteră în fiecare mână, pe lângă corp. 2. Ridică umerii direct în sus, spre urechi. 3. Menține o secundă în vârf strângând trapezul. 4. Coboară controlat. 5. Nu roti umerii.',
  instructions_en = '1. Stand with a dumbbell in each hand, at your sides. 2. Shrug your shoulders straight up, toward your ears. 3. Hold for a second at the top, squeezing the traps. 4. Lower with control. 5. Do not roll your shoulders.',
  muscles_primary = 'Trapez superior',
  muscles_secondary = 'Trapez mijlociu, Ridicător al scapulei',
  tips = 'Ridică direct în sus, nu înainte sau înapoi. Menține brațele drepte. Ține contracția în vârf.',
  tips_en = 'Shrug straight up, not forward or back. Keep arms straight. Hold the contraction at the top.',
  common_mistakes = 'Rotirea umerilor (risc de accidentare). Folosirea impulsului. Amplitudinea incompletă.',
  common_mistakes_en = 'Rolling the shoulders (injury risk). Using momentum. Incomplete range of motion.'
WHERE name_en = 'Dumbbell Shrugs';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu bara în fața coapselor, prindere la lățimea umerilor. 2. Ridică umerii direct în sus, spre urechi. 3. Menține o secundă în vârf. 4. Coboară controlat. 5. Menține brațele drepte pe tot parcursul.',
  instructions_en = '1. Stand with the bar in front of your thighs, shoulder-width grip. 2. Shrug your shoulders straight up, toward your ears. 3. Hold for a second at the top. 4. Lower with control. 5. Keep arms straight throughout.',
  muscles_primary = 'Trapez superior',
  muscles_secondary = 'Trapez mijlociu, Ridicător al scapulei',
  tips = 'Menține bara aproape de corp. Ridică umerii cât mai sus posibil. Nu folosi flexia coatelor.',
  tips_en = 'Keep the bar close to your body. Shrug as high as possible. Do not use elbow flexion.',
  common_mistakes = 'Flexarea coatelor pentru a ajuta la ridicare. Impulsul corpului. Mișcarea prea rapidă.',
  common_mistakes_en = 'Bending elbows to assist the shrug. Body momentum. Moving too fast.'
WHERE name_en = 'Barbell Shrugs';

-- ************************************************************
-- BICEPS EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu bara la nivelul coapselor, prindere supinată la lățimea umerilor. 2. Menține coatele lipite de corp. 3. Flexează brațele ridicând bara spre umeri. 4. Strânge bicepșii în vârf. 5. Coboară controlat.',
  instructions_en = '1. Stand with the bar at thigh level, underhand grip at shoulder width. 2. Keep elbows pinned to your sides. 3. Curl the bar up toward your shoulders. 4. Squeeze the biceps at the top. 5. Lower with control.',
  muscles_primary = 'Biceps brahial',
  muscles_secondary = 'Brahial, Brahioradial',
  tips = 'Menține coatele fixe pe lângă corp. Nu te lăsa pe spate. Controlează faza de coborâre (3 secunde).',
  tips_en = 'Keep elbows fixed at your sides. Do not lean back. Control the lowering phase (3 seconds).',
  common_mistakes = 'Balansarea corpului pentru impuls. Coatele se deplasează înainte. Coborârea prea rapidă.',
  common_mistakes_en = 'Swinging the body for momentum. Elbows drifting forward. Lowering too fast.'
WHERE name_en = 'Barbell Curl';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu câte un ganteră în fiecare mână, palmele înainte. 2. Menține coatele lipite de corp. 3. Flexează brațele ridicând ganterele spre umeri. 4. Rotește ușor încheietura spre exterior în vârf. 5. Coboară controlat.',
  instructions_en = '1. Stand with a dumbbell in each hand, palms facing forward. 2. Keep elbows pinned to your sides. 3. Curl the dumbbells up toward your shoulders. 4. Slightly supinate the wrist at the top. 5. Lower with control.',
  muscles_primary = 'Biceps brahial',
  muscles_secondary = 'Brahial, Brahioradial',
  tips = 'Alternează brațele sau ridică simultan. Strânge bicepșii puternic în vârf. Nu balansa corpul.',
  tips_en = 'Alternate arms or curl simultaneously. Squeeze biceps hard at the top. Do not swing the body.',
  common_mistakes = 'Folosirea impulsului corpului. Coatele se ridică de lângă corp. Amplitudinea incompletă.',
  common_mistakes_en = 'Using body momentum. Elbows lifting away from the body. Incomplete range of motion.'
WHERE name_en = 'Dumbbell Curl';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu câte un ganteră în fiecare mână, palmele față în față (prindere neutră). 2. Menține coatele lipite de corp. 3. Flexează brațele ridicând ganterele spre umeri. 4. Menține prinderea neutră pe tot parcursul. 5. Coboară controlat.',
  instructions_en = '1. Stand with a dumbbell in each hand, palms facing each other (neutral grip). 2. Keep elbows pinned to your sides. 3. Curl the dumbbells up toward your shoulders. 4. Maintain the neutral grip throughout. 5. Lower with control.',
  muscles_primary = 'Brahial, Brahioradial',
  muscles_secondary = 'Biceps brahial',
  tips = 'Menține palmele mereu față în față. Concentrează-te pe brahial (partea exterioară a brațului). Nu balansa corpul.',
  tips_en = 'Keep palms always facing each other. Focus on the brachialis (outer arm). Do not swing the body.',
  common_mistakes = 'Rotirea încheieturii în timpul mișcării. Folosirea impulsului. Coatele se deplasează înainte.',
  common_mistakes_en = 'Rotating the wrist during the movement. Using momentum. Elbows drifting forward.'
WHERE name_en = 'Hammer Curl';

UPDATE exercise_library SET
  instructions = '1. Stai pe bancă cu picioarele depărtate, un ganteră într-o mână. 2. Sprijină cotul pe interiorul coapsei. 3. Flexează brațul ridicând gantera spre umăr. 4. Strânge bicepsul puternic în vârf. 5. Coboară controlat până la extensia completă.',
  instructions_en = '1. Sit on a bench with legs apart, dumbbell in one hand. 2. Rest your elbow against the inner thigh. 3. Curl the dumbbell up toward your shoulder. 4. Squeeze the bicep hard at the top. 5. Lower with control to full extension.',
  muscles_primary = 'Biceps brahial',
  muscles_secondary = 'Brahial',
  tips = 'Izolează complet bicepsul. Nu ridica cotul de pe coapsa. Concentrează-te pe contracția de vârf.',
  tips_en = 'Completely isolate the bicep. Do not lift elbow off the thigh. Focus on the peak contraction.',
  common_mistakes = 'Folosirea umerilor pentru a ajuta. Cotul se ridică de pe coapsa. Amplitudinea incompletă.',
  common_mistakes_en = 'Using the shoulders to assist. Elbow lifting off the thigh. Incomplete range of motion.'
WHERE name_en = 'Concentration Curl';

UPDATE exercise_library SET
  instructions = '1. Apucă bara EZ cu prindere supinată pe curbele interioare. 2. Stai în picioare cu coatele lipite de corp. 3. Flexează brațele ridicând bara spre umeri. 4. Strânge bicepșii în vârf. 5. Coboară controlat.',
  instructions_en = '1. Grip the EZ bar with an underhand grip on the inner curves. 2. Stand with elbows pinned to your sides. 3. Curl the bar up toward your shoulders. 4. Squeeze the biceps at the top. 5. Lower with control.',
  muscles_primary = 'Biceps brahial',
  muscles_secondary = 'Brahial, Brahioradial',
  tips = 'Bara EZ reduce stresul pe încheieturi. Menține coatele fixe. Folosește o mișcare lentă și controlată.',
  tips_en = 'The EZ bar reduces wrist stress. Keep elbows fixed. Use a slow, controlled movement.',
  common_mistakes = 'Balansarea corpului. Coatele se deplasează. Viteza prea mare.',
  common_mistakes_en = 'Swinging the body. Elbows drifting. Speed too fast.'
WHERE name_en = 'EZ Bar Curl';

UPDATE exercise_library SET
  instructions = '1. Stai în fața scripetelor cu mânerul atașat jos. 2. Apucă mânerul cu prindere supinată. 3. Menține coatele lipite de corp și flexează brațele. 4. Strânge bicepșii în vârf. 5. Coboară controlat menținând tensiunea.',
  instructions_en = '1. Stand facing the cable machine with the handle attached low. 2. Grip the handle with an underhand grip. 3. Keep elbows pinned to your sides and curl. 4. Squeeze the biceps at the top. 5. Lower with control, maintaining tension.',
  muscles_primary = 'Biceps brahial',
  muscles_secondary = 'Brahial, Brahioradial',
  tips = 'Cablul menține tensiunea constantă. Nu te apleca înapoi. Concentrează-te pe contracția de vârf.',
  tips_en = 'The cable maintains constant tension. Do not lean back. Focus on the peak contraction.',
  common_mistakes = 'Înclinarea pe spate. Coatele se ridică. Mișcarea prea rapidă.',
  common_mistakes_en = 'Leaning back. Elbows rising. Moving too fast.'
WHERE name_en = 'Cable Curl';

UPDATE exercise_library SET
  instructions = '1. Reglează banca la 45 de grade și așază-te cu câte un ganteră în fiecare mână. 2. Lasă brațele să atârne pe lângă bancă, palmele înainte. 3. Flexează brațele ridicând ganterele spre umeri. 4. Strânge bicepșii în vârf. 5. Coboară controlat la extensia completă.',
  instructions_en = '1. Set the bench to 45 degrees and sit back with a dumbbell in each hand. 2. Let arms hang by the bench, palms facing forward. 3. Curl the dumbbells up toward your shoulders. 4. Squeeze the biceps at the top. 5. Lower with control to full extension.',
  muscles_primary = 'Biceps brahial (cap lung)',
  muscles_secondary = 'Brahial',
  tips = 'Unghiul stretchează capul lung al bicepsului. Coboară complet pentru stretch maxim. Nu mișca coatele înainte.',
  tips_en = 'The angle stretches the long head of the bicep. Lower fully for maximum stretch. Do not move elbows forward.',
  common_mistakes = 'Ridicarea coatelor înainte. Amplitudinea incompletă la coborâre. Balansarea corpului de pe bancă.',
  common_mistakes_en = 'Lifting elbows forward. Incomplete range of motion on the descent. Swinging the body off the bench.'
WHERE name_en = 'Incline Dumbbell Curl';

-- ************************************************************
-- TRICEPS EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Stai în fața scripetelor cu bara sau mânerul V atașat sus. 2. Apucă mânerul cu prindere pronată. 3. Menține coatele lipite de corp. 4. Împinge mânerul în jos până la extensia completă a brațelor. 5. Revino controlat.',
  instructions_en = '1. Stand facing the cable machine with a bar or V-handle attached high. 2. Grip the handle with an overhand grip. 3. Keep elbows pinned to your sides. 4. Push the handle down to full arm extension. 5. Return with control.',
  muscles_primary = 'Triceps (toate cele trei capete)',
  muscles_secondary = 'Anconeu',
  tips = 'Menține coatele fixe și lipite de corp. Strânge tricepșii la extensia completă. Controlează faza de întoarcere.',
  tips_en = 'Keep elbows fixed and close to the body. Squeeze triceps at full extension. Control the return phase.',
  common_mistakes = 'Coatele se deplasează înainte. Înclinarea trunchiului peste mâner. Folosirea impulsului.',
  common_mistakes_en = 'Elbows drifting forward. Leaning the torso over the handle. Using momentum.'
WHERE name_en = 'Tricep Pushdown';

UPDATE exercise_library SET
  instructions = '1. Atașează frânghia la scripetele sus. 2. Apucă capetele frânghiei cu prindere neutră. 3. Menține coatele lipite de corp. 4. Împinge frânghia în jos separând capetele la extensia completă. 5. Revino controlat.',
  instructions_en = '1. Attach the rope to the high pulley. 2. Grip the rope ends with a neutral grip. 3. Keep elbows pinned to your sides. 4. Push the rope down, separating the ends at full extension. 5. Return with control.',
  muscles_primary = 'Triceps (cap lateral și medial)',
  muscles_secondary = 'Anconeu',
  tips = 'Separă capetele frânghiei la extensie pentru contracție maximă. Menține coatele fixe. Pauză scurtă la extensie completă.',
  tips_en = 'Separate the rope ends at extension for maximum contraction. Keep elbows fixed. Brief pause at full extension.',
  common_mistakes = 'Coatele se ridică. Nu se separă frânghia la final. Trunchiul se apleacă prea mult.',
  common_mistakes_en = 'Elbows rising. Not separating the rope at the end. Torso leaning too much.'
WHERE name_en = 'Rope Pushdown';

UPDATE exercise_library SET
  instructions = '1. Apucă barele paralele și ridică-te cu brațele întinse. 2. Apleacă-te ușor înainte pentru a accentua pieptul sau stai drept pentru triceps. 3. Coboară corpul flexând coatele până la un unghi de 90 de grade. 4. Împinge înapoi sus până la extensia completă. 5. Controlează mișcarea pe tot parcursul.',
  instructions_en = '1. Grip the parallel bars and lift yourself with arms extended. 2. Lean slightly forward to emphasize chest or stay upright for triceps. 3. Lower your body by bending elbows to a 90-degree angle. 4. Push back up to full extension. 5. Control the movement throughout.',
  muscles_primary = 'Triceps, Piept inferior',
  muscles_secondary = 'Deltoid anterior',
  tips = 'Stai drept pentru accent pe triceps, aplecat pentru piept. Nu coborî prea adânc (risc pentru umeri). Menține coatele aproape de corp.',
  tips_en = 'Stay upright for tricep emphasis, lean forward for chest. Do not go too deep (shoulder risk). Keep elbows close to the body.',
  common_mistakes = 'Coborârea prea adâncă (stres pe umeri). Coatele se deschid lateral. Mișcarea incompletă.',
  common_mistakes_en = 'Going too deep (shoulder stress). Elbows flaring out. Incomplete movement.'
WHERE name_en = 'Dips';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe bancă cu bara EZ sau bara dreaptă deasupra pieptului. 2. Apucă bara cu prindere la lățimea umerilor. 3. Coboară bara spre frunte flexând doar coatele. 4. Coboară controlat până bara e la nivelul frunții. 5. Extinde brațele revenind la poziția de start.',
  instructions_en = '1. Lie on the bench with an EZ bar or straight bar above your chest. 2. Grip the bar at shoulder width. 3. Lower the bar toward your forehead by bending only at the elbows. 4. Lower with control until the bar is at forehead level. 5. Extend your arms back to the starting position.',
  muscles_primary = 'Triceps (cap lung și lateral)',
  muscles_secondary = 'Anconeu',
  tips = 'Menține coatele fixe spre tavan. Coboară bara puțin în spatele frunții pentru stretch mai bun. Folosește bara EZ pentru confort.',
  tips_en = 'Keep elbows pointing toward the ceiling. Lower the bar slightly behind the forehead for better stretch. Use an EZ bar for comfort.',
  common_mistakes = 'Coatele se deschid lateral. Coborârea barei spre nas (periculos). Folosirea unei greutăți prea mari.',
  common_mistakes_en = 'Elbows flaring out. Lowering the bar toward the nose (dangerous). Using too much weight.'
WHERE name_en = 'Skull Crushers';

UPDATE exercise_library SET
  instructions = '1. Stai pe bancă sau în picioare cu o ganteră ținută vertical deasupra capului cu ambele mâini. 2. Menține coatele aproape de cap, orientate înainte. 3. Coboară gantera în spatele capului flexând coatele. 4. Coboară până simți stretch în triceps. 5. Extinde brațele revenind sus.',
  instructions_en = '1. Sit on a bench or stand with one dumbbell held vertically overhead with both hands. 2. Keep elbows close to your head, pointing forward. 3. Lower the dumbbell behind your head by bending your elbows. 4. Lower until you feel a stretch in the triceps. 5. Extend your arms back up.',
  muscles_primary = 'Triceps (cap lung)',
  muscles_secondary = 'Anconeu',
  tips = 'Menține coatele strânse și orientate înainte. Coboară lent pentru stretch maxim. Nu lăsa coatele să se deschidă.',
  tips_en = 'Keep elbows tight and pointing forward. Lower slowly for maximum stretch. Do not let elbows flare.',
  common_mistakes = 'Coatele se deschid lateral. Arcuirea spatelui. Folosirea impulsului.',
  common_mistakes_en = 'Elbows flaring out. Arching the back. Using momentum.'
WHERE name_en = 'Overhead Dumbbell Extension';

UPDATE exercise_library SET
  instructions = '1. Apleacă-te înainte de la șold cu un ganteră într-o mână. 2. Menține cotul ridicat la nivelul trunchiului. 3. Extinde antebrațul în spate până brațul e complet drept. 4. Strânge tricepsul în vârf. 5. Revino controlat flexând cotul.',
  instructions_en = '1. Hinge forward at the hip with a dumbbell in one hand. 2. Keep your elbow raised at torso level. 3. Extend the forearm back until the arm is fully straight. 4. Squeeze the tricep at the top. 5. Return with control by bending the elbow.',
  muscles_primary = 'Triceps (cap lateral)',
  muscles_secondary = 'Anconeu',
  tips = 'Menține cotul ridicat și fix pe tot parcursul. Extinde complet brațul. Controlează faza de întoarcere.',
  tips_en = 'Keep the elbow elevated and fixed throughout. Fully extend the arm. Control the return phase.',
  common_mistakes = 'Cotul coboară în timpul extensiei. Amplitudinea incompletă. Balansarea ganterai.',
  common_mistakes_en = 'Elbow dropping during extension. Incomplete range of motion. Swinging the dumbbell.'
WHERE name_en = 'Dumbbell Kickbacks';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe bancă cu prindere la lățimea umerilor sau mai îngustă. 2. Coboară bara controlat spre partea inferioară a pieptului. 3. Menține coatele aproape de corp. 4. Împinge bara sus până la extensia completă. 5. Concentrează-te pe lucrul tricepșilor.',
  instructions_en = '1. Lie on the bench with a shoulder-width or narrower grip. 2. Lower the bar with control to the lower chest. 3. Keep elbows close to your body. 4. Press the bar up to full extension. 5. Focus on the triceps doing the work.',
  muscles_primary = 'Triceps',
  muscles_secondary = 'Piept, Deltoid anterior',
  tips = 'Prinderea la lățimea umerilor, nu mai îngustă. Coatele aproape de corp. Coboară bara spre partea inferioară a sternului.',
  tips_en = 'Grip at shoulder width, not narrower. Elbows close to the body. Lower the bar to the lower sternum.',
  common_mistakes = 'Prindere prea îngustă (stres pe încheieturi). Coatele se deschid lateral. Coborârea barei spre gât.',
  common_mistakes_en = 'Grip too narrow (wrist stress). Elbows flaring out. Lowering the bar toward the neck.'
WHERE name_en = 'Close Grip Bench Press';

-- ************************************************************
-- LEG EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Poziționează bara pe trapez și ridic-o din rack. 2. Picioarele la lățimea umerilor, degetele ușor în exterior. 3. Coboară controlat împingând șoldurile înapoi și flexând genunchii. 4. Coboară până coapsele sunt paralele cu solul sau mai jos. 5. Împinge prin călcâie și revino sus.',
  instructions_en = '1. Position the bar on your traps and unrack it. 2. Feet shoulder-width apart, toes slightly out. 3. Lower with control by pushing hips back and bending knees. 4. Lower until thighs are parallel to the floor or below. 5. Drive through your heels and return up.',
  muscles_primary = 'Cvadriceps, Fesieri',
  muscles_secondary = 'Ischiogambieri, Erector spinal, Core',
  tips = 'Menține pieptul ridicat și spatele drept. Genunchii merg în direcția degetelor de la picioare. Împinge din călcâie.',
  tips_en = 'Keep chest up and back straight. Knees track over the toes. Drive through the heels.',
  common_mistakes = 'Genunchii se duc spre interior (valgus). Ridicarea călcâielor de pe sol. Rotunjirea spatelui inferior.',
  common_mistakes_en = 'Knees caving inward (valgus). Heels rising off the floor. Rounding the lower back.'
WHERE name_en = 'Barbell Squat';

UPDATE exercise_library SET
  instructions = '1. Poziționează bara pe deltoizii anteriori cu coatele ridicate. 2. Picioarele la lățimea umerilor. 3. Coboară controlat menținând trunchiul drept. 4. Coboară până coapsele sunt paralele cu solul. 5. Împinge prin călcâie și revino sus.',
  instructions_en = '1. Position the bar on the front delts with elbows raised high. 2. Feet shoulder-width apart. 3. Lower with control, keeping the torso upright. 4. Lower until thighs are parallel to the floor. 5. Drive through your heels and return up.',
  muscles_primary = 'Cvadriceps, Fesieri',
  muscles_secondary = 'Core, Erector spinal, Deltoid anterior (stabilizator)',
  tips = 'Menține coatele ridicate pe tot parcursul. Trunchiul mai vertical decât la genuflexiunea clasică. Mobilitate bună a încheieturii necesară.',
  tips_en = 'Keep elbows high throughout. Torso more upright than in a back squat. Good wrist mobility required.',
  common_mistakes = 'Coatele coboară (bara alunecă). Aplecarea excesivă înainte. Genunchii se duc spre interior.',
  common_mistakes_en = 'Elbows dropping (bar slides). Excessive forward lean. Knees caving inward.'
WHERE name_en = 'Front Squat';

UPDATE exercise_library SET
  instructions = '1. Așază-te pe aparatul leg press cu spatele lipit de spătar. 2. Picioarele pe platformă la lățimea umerilor. 3. Deblochează siguranța și coboară platforma flexând genunchii. 4. Coboară până genunchii sunt la 90 de grade. 5. Împinge platforma înapoi sus fără a bloca genunchii.',
  instructions_en = '1. Sit on the leg press machine with your back against the pad. 2. Feet on the platform shoulder-width apart. 3. Release the safety and lower the platform by bending your knees. 4. Lower until knees are at 90 degrees. 5. Push the platform back up without locking the knees.',
  muscles_primary = 'Cvadriceps, Fesieri',
  muscles_secondary = 'Ischiogambieri',
  tips = 'Nu bloca genunchii la extensie. Menține genunchii în linie cu degetele. Spatele mereu lipit de spătar.',
  tips_en = 'Do not lock knees at extension. Keep knees aligned with toes. Back always against the pad.',
  common_mistakes = 'Blocarea genunchilor. Ridicarea fesierilor de pe scaun. Coborârea prea adâncă (spatele se rotunjește).',
  common_mistakes_en = 'Locking the knees. Hips rising off the seat. Going too deep (back rounds).'
WHERE name_en = 'Leg Press';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu câte un ganteră în fiecare mână. 2. Fă un pas mare înainte. 3. Coboară corpul flexând ambii genunchi la 90 de grade. 4. Genunchiul din spate aproape atinge solul. 5. Împinge prin călcâiul piciorului din față și revino.',
  instructions_en = '1. Stand with a dumbbell in each hand. 2. Take a large step forward. 3. Lower your body by bending both knees to 90 degrees. 4. Back knee almost touches the floor. 5. Push through the front heel and return.',
  muscles_primary = 'Cvadriceps, Fesieri',
  muscles_secondary = 'Ischiogambieri, Core (stabilizator)',
  tips = 'Pasul suficient de mare pentru a evita genunchiul peste degete. Menține trunchiul drept. Împinge din călcâiul din față.',
  tips_en = 'Step far enough to keep the knee behind the toes. Keep the torso upright. Push through the front heel.',
  common_mistakes = 'Pasul prea scurt (genunchiul trece de degete). Pierderea echilibrului lateral. Trunchiul se apleacă înainte.',
  common_mistakes_en = 'Step too short (knee passes over toes). Losing lateral balance. Torso leaning forward.'
WHERE name_en = 'Dumbbell Lunges';

UPDATE exercise_library SET
  instructions = '1. Poziționează bara pe trapez. 2. Fă un pas mare înainte cu un picior. 3. Coboară corpul flexând ambii genunchi la 90 de grade. 4. Genunchiul din spate aproape atinge solul. 5. Împinge prin călcâiul din față și revino.',
  instructions_en = '1. Position the bar on your traps. 2. Take a large step forward with one leg. 3. Lower your body by bending both knees to 90 degrees. 4. Back knee almost touches the floor. 5. Push through the front heel and return.',
  muscles_primary = 'Cvadriceps, Fesieri',
  muscles_secondary = 'Ischiogambieri, Erector spinal, Core',
  tips = 'Menține pieptul ridicat și bara stabilă. Controlează coborârea. Alternează picioarele sau fă toate repetările pe un picior.',
  tips_en = 'Keep chest up and bar stable. Control the descent. Alternate legs or complete all reps on one leg.',
  common_mistakes = 'Pierderea echilibrului din cauza barei. Pasul prea scurt. Trunchiul se apleacă excesiv.',
  common_mistakes_en = 'Losing balance due to the bar. Step too short. Excessive torso lean.'
WHERE name_en = 'Barbell Lunges';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare cu bara sau ganterele în fața coapselor. 2. Cu genunchii ușor flexați, apleacă-te de la șold împingând fesele înapoi. 3. Coboară greutatea de-a lungul picioarelor. 4. Coboară până simți stretch în ischiogambieri. 5. Revino sus prin extensia șoldurilor.',
  instructions_en = '1. Stand with a barbell or dumbbells in front of your thighs. 2. With slightly bent knees, hinge at the hips pushing your glutes back. 3. Lower the weight along your legs. 4. Lower until you feel a stretch in your hamstrings. 5. Return up by extending the hips.',
  muscles_primary = 'Ischiogambieri, Fesieri',
  muscles_secondary = 'Erector spinal',
  tips = 'Menține bara aproape de picioare pe tot parcursul. Flexia vine din șold, nu din spate. Genunchii rămân la același unghi.',
  tips_en = 'Keep the bar close to your legs throughout. The hinge comes from the hip, not the back. Knees stay at the same angle.',
  common_mistakes = 'Rotunjirea spatelui. Flexarea excesivă a genunchilor (devine genuflexiune). Bara departe de picioare.',
  common_mistakes_en = 'Rounding the back. Excessive knee bending (turns into a squat). Bar too far from the legs.'
WHERE name_en = 'Romanian Deadlift';

UPDATE exercise_library SET
  instructions = '1. Așază-te pe aparatul de extensie cu spatele lipit de spătar. 2. Plasează perna pe tibie, deasupra gleznelor. 3. Extinde genunchii ridicând greutatea. 4. Strânge cvadricepsul în extensia completă. 5. Coboară controlat.',
  instructions_en = '1. Sit on the leg extension machine with your back against the pad. 2. Place the pad on your shins, above the ankles. 3. Extend your knees to raise the weight. 4. Squeeze the quads at full extension. 5. Lower with control.',
  muscles_primary = 'Cvadriceps',
  muscles_secondary = '-',
  tips = 'Menține spatele lipit de spătar. Strânge cvadricepsul puternic în vârf. Controlează faza negativă.',
  tips_en = 'Keep your back against the pad. Squeeze quads hard at the top. Control the negative phase.',
  common_mistakes = 'Folosirea impulsului. Ridicarea fesierilor de pe scaun. Hiperextensia genunchilor.',
  common_mistakes_en = 'Using momentum. Lifting hips off the seat. Hyperextending the knees.'
WHERE name_en = 'Leg Extension';

UPDATE exercise_library SET
  instructions = '1. Întinde-te cu fața în jos pe aparat cu perna pe tendoanele lui Ahile. 2. Apucă mânerele pentru stabilitate. 3. Flexează genunchii aducând perna spre fese. 4. Strânge ischiogambierii în vârf. 5. Coboară controlat.',
  instructions_en = '1. Lie face down on the machine with the pad on your Achilles tendons. 2. Grip the handles for stability. 3. Curl your knees, bringing the pad toward your glutes. 4. Squeeze the hamstrings at the top. 5. Lower with control.',
  muscles_primary = 'Ischiogambieri',
  muscles_secondary = 'Gambe (gastrocnemian)',
  tips = 'Nu ridica șoldurile de pe aparat. Controlează faza negativă. Strânge ischiogambierii puternic în vârf.',
  tips_en = 'Do not lift hips off the machine. Control the negative phase. Squeeze hamstrings hard at the top.',
  common_mistakes = 'Ridicarea șoldurilor de pe aparat. Coborârea prea rapidă. Folosirea impulsului.',
  common_mistakes_en = 'Lifting hips off the machine. Lowering too fast. Using momentum.'
WHERE name_en = 'Leg Curl';

UPDATE exercise_library SET
  instructions = '1. Așază-te cu spatele sprijinit de bancă, bara pe cresta iliacă. 2. Picioarele pe sol la lățimea umerilor. 3. Împinge șoldurile sus strângând fesierii. 4. Ridică până corpul e drept de la umeri la genunchi. 5. Coboară controlat.',
  instructions_en = '1. Sit with your back against a bench, barbell on your hip crease. 2. Feet on the floor shoulder-width apart. 3. Drive your hips up, squeezing the glutes. 4. Rise until your body is straight from shoulders to knees. 5. Lower with control.',
  muscles_primary = 'Fesieri (gluteus maximus)',
  muscles_secondary = 'Ischiogambieri, Core',
  tips = 'Strânge fesierii puternic în vârf. Menține bărbia spre piept pentru a evita hiperextensia. Pauză de 2 secunde sus.',
  tips_en = 'Squeeze glutes hard at the top. Keep chin tucked to avoid hyperextension. 2-second pause at the top.',
  common_mistakes = 'Hiperextensia spatelui în vârf. Picioarele prea aproape sau prea departe. Lipsa contracției fesierilor.',
  common_mistakes_en = 'Hyperextending the back at the top. Feet too close or too far. Lack of glute contraction.'
WHERE name_en = 'Hip Thrust';

UPDATE exercise_library SET
  instructions = '1. Stai pe aparatul de ridicări pe vârfuri cu umerii sub paduri. 2. Picioarele la lățimea umerilor pe marginea platformei. 3. Ridică-te pe vârfurile picioarelor cât mai sus. 4. Menține contracția 1-2 secunde. 5. Coboară controlat sub nivelul platformei pentru stretch.',
  instructions_en = '1. Stand on the calf raise machine with shoulders under the pads. 2. Feet shoulder-width apart on the edge of the platform. 3. Rise up on your toes as high as possible. 4. Hold the contraction for 1-2 seconds. 5. Lower with control below the platform for a stretch.',
  muscles_primary = 'Gambe (gastrocnemian, solear)',
  muscles_secondary = '-',
  tips = 'Amplitudine completă - coboară cât mai jos, ridică cât mai sus. Ține contracția în vârf. Variază poziția picioarelor.',
  tips_en = 'Full range of motion - lower as far down, rise as high as possible. Hold the contraction at the top. Vary foot position.',
  common_mistakes = 'Amplitudinea incompletă. Mișcarea prea rapidă fără contracție. Flexarea genunchilor.',
  common_mistakes_en = 'Incomplete range of motion. Moving too fast without contraction. Bending the knees.'
WHERE name_en = 'Calf Raises';

UPDATE exercise_library SET
  instructions = '1. Pozitionează-te pe aparatul Hack Squat cu spatele pe spătar. 2. Picioarele pe platformă la lățimea umerilor. 3. Deblochează siguranța și coboară flexând genunchii. 4. Coboară până coapsele sunt paralele sau mai jos. 5. Împinge sus prin călcâie.',
  instructions_en = '1. Position yourself on the Hack Squat machine with your back on the pad. 2. Feet on the platform shoulder-width apart. 3. Release the safety and lower by bending your knees. 4. Lower until thighs are parallel or below. 5. Push up through the heels.',
  muscles_primary = 'Cvadriceps, Fesieri',
  muscles_secondary = 'Ischiogambieri',
  tips = 'Menține spatele lipit de spătar. Nu bloca genunchii în extensie. Poziția picioarelor modifică accentul muscular.',
  tips_en = 'Keep your back against the pad. Do not lock knees at extension. Foot position changes the muscle emphasis.',
  common_mistakes = 'Ridicarea călcâielor. Blocarea genunchilor. Spatele se ridică de pe spătar.',
  common_mistakes_en = 'Lifting the heels. Locking the knees. Back lifting off the pad.'
WHERE name_en = 'Hack Squat';

UPDATE exercise_library SET
  instructions = '1. Stai cu spatele la bancă, un picior pe bancă în spate. 2. Ține gantere în mâini sau bara pe spate. 3. Coboară flexând genunchiul din față la 90 de grade. 4. Genunchiul din spate coboară spre sol. 5. Împinge prin călcâiul din față și revino sus.',
  instructions_en = '1. Stand with your back to a bench, one foot on the bench behind you. 2. Hold dumbbells in your hands or a bar on your back. 3. Lower by bending the front knee to 90 degrees. 4. Back knee lowers toward the floor. 5. Push through the front heel and return up.',
  muscles_primary = 'Cvadriceps, Fesieri',
  muscles_secondary = 'Ischiogambieri, Core (stabilizator)',
  tips = 'Menține trunchiul drept. Distanța potrivită de la bancă. Concentrează-te pe piciorul din față.',
  tips_en = 'Keep the torso upright. Proper distance from the bench. Focus on the front leg.',
  common_mistakes = 'Genunchiul trece de degete. Prea aproape sau prea departe de bancă. Pierderea echilibrului.',
  common_mistakes_en = 'Knee passing over toes. Too close or too far from the bench. Losing balance.'
WHERE name_en = 'Bulgarian Split Squat';

UPDATE exercise_library SET
  instructions = '1. Așază-te pe aparatul de adducție cu spatele lipit de spătar. 2. Plasează picioarele pe paduri, genunchii depărtați. 3. Strânge picioarele împreună împingând padurile. 4. Menține contracția 1 secundă. 5. Revino controlat la poziția de start.',
  instructions_en = '1. Sit on the adductor machine with your back against the pad. 2. Place your legs on the pads, knees apart. 3. Squeeze your legs together by pushing the pads. 4. Hold the contraction for 1 second. 5. Return with control to the starting position.',
  muscles_primary = 'Adductori (interior coapsă)',
  muscles_secondary = 'Gracilis, Pectineu',
  tips = 'Controlează mișcarea pe tot parcursul. Nu folosi impuls. Menține spatele lipit de spătar.',
  tips_en = 'Control the movement throughout. Do not use momentum. Keep your back against the pad.',
  common_mistakes = 'Folosirea impulsului. Mișcarea prea rapidă. Ridicarea de pe scaun.',
  common_mistakes_en = 'Using momentum. Moving too fast. Lifting off the seat.'
WHERE name_en = 'Hip Adductor Machine';

UPDATE exercise_library SET
  instructions = '1. Așază-te pe aparatul de abducție cu spatele lipit de spătar. 2. Plasează picioarele pe paduri, genunchii împreună. 3. Împinge picioarele în lateral depărtând padurile. 4. Menține contracția 1 secundă. 5. Revino controlat.',
  instructions_en = '1. Sit on the abductor machine with your back against the pad. 2. Place your legs on the pads, knees together. 3. Push your legs outward, spreading the pads. 4. Hold the contraction for 1 second. 5. Return with control.',
  muscles_primary = 'Abductori (fesierul mijlociu, tensor fascia lata)',
  muscles_secondary = 'Fesier mic',
  tips = 'Concentrează-te pe contracția fesierilor. Nu te lăsa pe spate. Controlează faza de întoarcere.',
  tips_en = 'Focus on the glute contraction. Do not lean back. Control the return phase.',
  common_mistakes = 'Folosirea impulsului. Mișcarea prea rapidă. Înclinarea trunchiului pentru a ajuta.',
  common_mistakes_en = 'Using momentum. Moving too fast. Leaning the torso to assist.'
WHERE name_en = 'Hip Abductor Machine';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe spate cu genunchii flexați și picioarele pe sol. 2. Mâinile pe lângă corp. 3. Împinge șoldurile sus strângând fesierii. 4. Ridică până corpul e drept de la umeri la genunchi. 5. Coboară controlat.',
  instructions_en = '1. Lie on your back with knees bent and feet on the floor. 2. Arms at your sides. 3. Drive your hips up, squeezing the glutes. 4. Rise until your body is straight from shoulders to knees. 5. Lower with control.',
  muscles_primary = 'Fesieri (gluteus maximus)',
  muscles_secondary = 'Ischiogambieri, Core',
  tips = 'Strânge fesierii puternic în vârf. Pauză de 2-3 secunde sus. Picioarele la lățimea umerilor.',
  tips_en = 'Squeeze glutes hard at the top. 2-3 second pause at the top. Feet shoulder-width apart.',
  common_mistakes = 'Hiperextensia spatelui. Picioarele prea departe (ischiogambierii preiau). Lipsa contracției în vârf.',
  common_mistakes_en = 'Hyperextending the back. Feet too far (hamstrings take over). Lack of contraction at the top.'
WHERE name_en = 'Glute Bridge';

-- ************************************************************
-- CORE EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Poziționează-te pe antebrațe și vârfurile picioarelor. 2. Corpul drept de la cap la călcâie. 3. Contractă abdomenul și fesierii. 4. Menține poziția pe durata setată. 5. Nu lăsa șoldurile să cadă sau să se ridice.',
  instructions_en = '1. Position yourself on your forearms and toes. 2. Body straight from head to heels. 3. Contract your abs and glutes. 4. Hold the position for the set duration. 5. Do not let hips sag or rise.',
  muscles_primary = 'Rectus abdominis, Transversus abdominis',
  muscles_secondary = 'Oblici, Erector spinal, Deltoid (stabilizator)',
  tips = 'Gândește-te că tragi buricul spre coloană. Menține respirația normală. Fesierii și abdomenul contractate.',
  tips_en = 'Think of pulling your belly button toward your spine. Maintain normal breathing. Keep glutes and abs contracted.',
  common_mistakes = 'Șoldurile cad în jos (arcuirea spatelui). Șoldurile ridicate prea sus. Reținerea respirației.',
  common_mistakes_en = 'Hips sagging down (back arching). Hips raised too high. Holding your breath.'
WHERE name_en = 'Plank';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe spate cu genunchii flexați și picioarele pe sol. 2. Mâinile la ceafă sau pe piept. 3. Ridică umerii de pe sol contractând abdomenul. 4. Expiră în timpul ridicării. 5. Coboară controlat fără a relaxa complet.',
  instructions_en = '1. Lie on your back with knees bent and feet on the floor. 2. Hands behind your head or on your chest. 3. Raise your shoulders off the floor by contracting the abs. 4. Exhale during the raise. 5. Lower with control without fully relaxing.',
  muscles_primary = 'Rectus abdominis (porțiunea superioară)',
  muscles_secondary = 'Oblici',
  tips = 'Nu trage de gât cu mâinile. Menține privirea spre tavan. Expiră la urcare, inspiră la coborâre.',
  tips_en = 'Do not pull on your neck with hands. Keep gaze toward the ceiling. Exhale on the way up, inhale on the way down.',
  common_mistakes = 'Tragerea de gât. Folosirea impulsului. Amplitudinea prea mică.',
  common_mistakes_en = 'Pulling on the neck. Using momentum. Range of motion too small.'
WHERE name_en = 'Crunches';

UPDATE exercise_library SET
  instructions = '1. Atârnă de bara de tracțiuni cu brațele întinse. 2. Contractă abdomenul și ridică picioarele întinse. 3. Ridică picioarele până sunt paralele cu solul sau mai sus. 4. Menține o secundă sus. 5. Coboară controlat.',
  instructions_en = '1. Hang from the pull-up bar with arms extended. 2. Contract your abs and raise your straight legs. 3. Raise legs until they are parallel to the floor or higher. 4. Hold for a second at the top. 5. Lower with control.',
  muscles_primary = 'Rectus abdominis (porțiunea inferioară), Flexori ai șoldului',
  muscles_secondary = 'Oblici, Antebrațe (prindere)',
  tips = 'Evită legănarea corpului. Ridică genunchii dacă picioarele drepte sunt prea dificile. Controlează coborârea.',
  tips_en = 'Avoid swinging the body. Raise knees if straight legs are too difficult. Control the descent.',
  common_mistakes = 'Legănarea corpului pentru impuls. Folosirea flexorilor de șold în exces. Coborârea bruscă.',
  common_mistakes_en = 'Swinging the body for momentum. Over-relying on hip flexors. Abrupt descent.'
WHERE name_en = 'Hanging Leg Raises';

UPDATE exercise_library SET
  instructions = '1. Stai pe sol cu genunchii flexați, picioarele ușor ridicate sau pe sol. 2. Ține o ganteră sau o minge medicinală la piept. 3. Rotește trunchiul spre stânga atingând greutatea de sol. 4. Rotește spre dreapta atingând greutatea de sol. 5. Alternează controlat.',
  instructions_en = '1. Sit on the floor with knees bent, feet slightly raised or on the floor. 2. Hold a dumbbell or medicine ball at your chest. 3. Rotate your torso to the left, touching the weight to the floor. 4. Rotate to the right, touching the weight to the floor. 5. Alternate with control.',
  muscles_primary = 'Oblici',
  muscles_secondary = 'Rectus abdominis, Flexori ai șoldului',
  tips = 'Rotația vine din trunchi, nu din brațe. Menține pieptul ridicat. Ridică picioarele pentru dificultate crescută.',
  tips_en = 'Rotation comes from the torso, not the arms. Keep chest up. Raise feet for increased difficulty.',
  common_mistakes = 'Rotația doar din brațe fără a angaja oblicii. Viteza prea mare. Rotunjirea spatelui.',
  common_mistakes_en = 'Rotating only from the arms without engaging obliques. Speed too fast. Rounding the back.'
WHERE name_en = 'Russian Twists';

UPDATE exercise_library SET
  instructions = '1. Îngenunchează pe sol cu roata ab în fața ta. 2. Apucă mânerele roții. 3. Rostogolește roata înainte extinzând corpul. 4. Extinde cât poți menținând abdomenul contractat. 5. Trage roata înapoi revenind la genunchi.',
  instructions_en = '1. Kneel on the floor with the ab wheel in front of you. 2. Grip the wheel handles. 3. Roll the wheel forward, extending your body. 4. Extend as far as you can while keeping abs contracted. 5. Pull the wheel back, returning to the knees.',
  muscles_primary = 'Rectus abdominis, Transversus abdominis',
  muscles_secondary = 'Oblici, Dorsal mare, Deltoid',
  tips = 'Menține abdomenul contractat pe tot parcursul. Nu lăsa șoldurile să cadă. Începe cu distanțe scurte.',
  tips_en = 'Keep abs contracted throughout. Do not let hips sag. Start with short distances.',
  common_mistakes = 'Arcuirea spatelui (lipsa controlului abdominal). Extinderea prea departe. Folosirea brațelor în loc de abdomen.',
  common_mistakes_en = 'Arching the back (lack of ab control). Extending too far. Using arms instead of abs.'
WHERE name_en = 'Ab Rollout';

UPDATE exercise_library SET
  instructions = '1. Atașează frânghia la scripetele sus. 2. Îngenunchează față de scripete ținând frânghia la ceafă. 3. Flexează trunchiul aducând coatele spre genunchi. 4. Contractă puternic abdomenul. 5. Revino controlat la poziția de start.',
  instructions_en = '1. Attach the rope to the high pulley. 2. Kneel facing the cable, holding the rope behind your head. 3. Crunch your torso, bringing elbows toward your knees. 4. Contract the abs hard. 5. Return with control to the starting position.',
  muscles_primary = 'Rectus abdominis',
  muscles_secondary = 'Oblici',
  tips = 'Flexia vine din trunchi, nu din șold. Menține mâinile fixe la ceafă. Expiră la contracție.',
  tips_en = 'The crunch comes from the torso, not the hips. Keep hands fixed behind your head. Exhale during the contraction.',
  common_mistakes = 'Flexia din șold în loc de trunchi. Tragerea cu brațele. Greutatea prea mare.',
  common_mistakes_en = 'Hinging from the hips instead of the torso. Pulling with the arms. Too much weight.'
WHERE name_en = 'Cable Crunches';

UPDATE exercise_library SET
  instructions = '1. Întinde-te pe spate cu mâinile la ceafă. 2. Ridică umerii de pe sol. 3. Adu cotul drept spre genunchiul stâng rotind trunchiul. 4. Alternează cu cotul stâng spre genunchiul drept. 5. Menține mișcarea continuă și controlată.',
  instructions_en = '1. Lie on your back with hands behind your head. 2. Raise your shoulders off the floor. 3. Bring your right elbow toward your left knee, rotating the torso. 4. Alternate with left elbow toward right knee. 5. Maintain continuous and controlled movement.',
  muscles_primary = 'Oblici, Rectus abdominis',
  muscles_secondary = 'Flexori ai șoldului',
  tips = 'Rotația vine din trunchi, nu doar din coate. Menține piciorul opus întins. Controlează viteza.',
  tips_en = 'Rotation comes from the torso, not just the elbows. Keep the opposite leg extended. Control the speed.',
  common_mistakes = 'Tragerea de gât. Mișcarea prea rapidă fără control. Rotația doar din coate.',
  common_mistakes_en = 'Pulling on the neck. Moving too fast without control. Rotating only from the elbows.'
WHERE name_en = 'Bicycle Crunches';

-- ************************************************************
-- CARDIO EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Pornește banda și selectează viteza și înclinația dorită. 2. Începe cu mers rapid pentru încălzire (2-3 minute). 3. Crește treptat viteza la ritmul dorit. 4. Menține o postură dreaptă și o respirație ritmică. 5. Reduce treptat viteza la final pentru răcire.',
  instructions_en = '1. Start the treadmill and select your desired speed and incline. 2. Begin with a brisk walk for warm-up (2-3 minutes). 3. Gradually increase speed to your desired pace. 4. Maintain upright posture and rhythmic breathing. 5. Gradually reduce speed at the end for cool-down.',
  muscles_primary = 'Cvadriceps, Ischiogambieri, Gambe',
  muscles_secondary = 'Fesieri, Core, Flexori ai șoldului',
  tips = 'Menține privirea înainte, nu în jos. Aterizează pe mijlocul piciorului. Nu te ține de balustrade.',
  tips_en = 'Keep your gaze forward, not down. Land on your midfoot. Do not hold onto the handrails.',
  common_mistakes = 'Ținerea de balustrade (reduce intensitatea). Pasul prea lung. Lipsa încălzirii.',
  common_mistakes_en = 'Holding onto handrails (reduces intensity). Overstriding. Lack of warm-up.'
WHERE name_en = 'Treadmill Running';

UPDATE exercise_library SET
  instructions = '1. Reglează înălțimea scaunului (genunchiul ușor flexat la extensie). 2. Ajustează rezistența dorită. 3. Începe să pedalezi menținând un ritm constant. 4. Menține spatele drept și abdomenul contractat. 5. Variază rezistența și ritmul după program.',
  instructions_en = '1. Adjust seat height (knee slightly bent at extension). 2. Set your desired resistance. 3. Start pedaling at a steady cadence. 4. Keep your back straight and core engaged. 5. Vary resistance and cadence according to your program.',
  muscles_primary = 'Cvadriceps, Ischiogambieri',
  muscles_secondary = 'Gambe, Fesieri',
  tips = 'Înălțimea corectă a scaunului previne durerea de genunchi. Menține un ritm de 70-100 RPM. Nu te lăsa pe ghidon.',
  tips_en = 'Correct seat height prevents knee pain. Maintain a cadence of 70-100 RPM. Do not lean on the handlebars.',
  common_mistakes = 'Scaunul prea jos sau prea sus. Pedalarea cu rezistență prea mică. Înclinarea excesivă pe ghidon.',
  common_mistakes_en = 'Seat too low or too high. Pedaling with too little resistance. Excessive leaning on the handlebars.'
WHERE name_en = 'Stationary Bike';

UPDATE exercise_library SET
  instructions = '1. Urcă pe eliptic și apucă mânerele. 2. Începe să miști picioarele într-o mișcare eliptică. 3. Reglează rezistența și înclinația. 4. Menține o postură dreaptă. 5. Folosește și mânerele pentru un antrenament complet.',
  instructions_en = '1. Step onto the elliptical and grip the handles. 2. Begin moving your legs in an elliptical motion. 3. Adjust resistance and incline. 4. Maintain upright posture. 5. Use the handles as well for a full-body workout.',
  muscles_primary = 'Cvadriceps, Ischiogambieri, Fesieri',
  muscles_secondary = 'Gambe, Biceps, Triceps (prin mânere)',
  tips = 'Împinge din călcâie pentru fesieri. Nu te sprijini pe mânere. Menține spatele drept.',
  tips_en = 'Push through heels for glute engagement. Do not lean on the handles. Keep your back straight.',
  common_mistakes = 'Sprijinirea greutății pe mânere. Rezistență prea mică. Postura aplecată.',
  common_mistakes_en = 'Resting weight on the handles. Too little resistance. Hunched posture.'
WHERE name_en = 'Elliptical';

UPDATE exercise_library SET
  instructions = '1. Ține capetele corzii la nivelul șoldurilor. 2. Rotește coarda din încheieturi, nu din brațe. 3. Sari ușor de pe vârfurile picioarelor. 4. Menține coatele aproape de corp. 5. Aterizează moale pe vârfuri.',
  instructions_en = '1. Hold rope ends at hip level. 2. Rotate the rope from your wrists, not arms. 3. Jump lightly on the balls of your feet. 4. Keep elbows close to your body. 5. Land softly on the balls of your feet.',
  muscles_primary = 'Gambe, Cvadriceps',
  muscles_secondary = 'Core, Umeri, Antebrațe',
  tips = 'Sări doar câțiva centimetri de pe sol. Menține ritmul constant. Începe cu sesiuni scurte.',
  tips_en = 'Jump only a few inches off the ground. Maintain a steady rhythm. Start with short sessions.',
  common_mistakes = 'Săriturile prea înalte. Aterizarea pe călcâie. Rotirea din umeri în loc de încheieturi.',
  common_mistakes_en = 'Jumping too high. Landing on heels. Rotating from shoulders instead of wrists.'
WHERE name_en = 'Jump Rope';

UPDATE exercise_library SET
  instructions = '1. Reglează pedalele și fixează picioarele. 2. Apucă mânerul cu brațele întinse. 3. Împinge cu picioarele întâi, apoi trage cu brațele. 4. La întoarcere, întâi brațele, apoi picioarele. 5. Menține un ritm constant și fluid.',
  instructions_en = '1. Adjust the foot straps and secure your feet. 2. Grip the handle with arms extended. 3. Push with legs first, then pull with arms. 4. On the return, arms first, then legs. 5. Maintain a steady and fluid rhythm.',
  muscles_primary = 'Cvadriceps, Dorsal mare, Ischiogambieri',
  muscles_secondary = 'Biceps, Core, Deltoid, Fesieri',
  tips = 'Succesiunea: picioare - corp - brațe, apoi invers. Menține spatele drept. Nu trage doar cu brațele.',
  tips_en = 'Sequence: legs - body - arms, then reverse. Keep your back straight. Do not pull with arms only.',
  common_mistakes = 'Tragerea doar cu brațele. Rotunjirea spatelui. Secvența incorectă a mișcării.',
  common_mistakes_en = 'Pulling with arms only. Rounding the back. Incorrect movement sequence.'
WHERE name_en = 'Rowing Machine';

UPDATE exercise_library SET
  instructions = '1. Încălzește-te 5-10 minute cu mers rapid. 2. Începe să alergi la un ritm confortabil. 3. Menține o postură dreaptă cu privirea înainte. 4. Respiră ritmic (inspiră pe nas, expiră pe gură). 5. Termină cu 5 minute de mers pentru răcire.',
  instructions_en = '1. Warm up for 5-10 minutes with brisk walking. 2. Start running at a comfortable pace. 3. Maintain upright posture with gaze forward. 4. Breathe rhythmically (inhale through nose, exhale through mouth). 5. Finish with 5 minutes of walking for cool-down.',
  muscles_primary = 'Cvadriceps, Ischiogambieri, Gambe',
  muscles_secondary = 'Fesieri, Core, Flexori ai șoldului',
  tips = 'Aterizează pe mijlocul piciorului sub centrul de greutate. Pași scurți și rapizi. Hidratează-te adecvat.',
  tips_en = 'Land on your midfoot under your center of gravity. Short and quick steps. Hydrate adequately.',
  common_mistakes = 'Aterizarea pe călcâi. Pasul prea lung. Lipsa încălzirii și a răcirii.',
  common_mistakes_en = 'Heel striking. Overstriding. Lack of warm-up and cool-down.'
WHERE name_en = 'Outdoor Running';

-- ************************************************************
-- FULL BODY EXERCISES
-- ************************************************************

UPDATE exercise_library SET
  instructions = '1. Stai în fața barei cu picioarele la lățimea șoldurilor. 2. Apleacă-te și apucă bara la lățimea umerilor. 3. Ridică bara ținând spatele drept și împingând din picioare. 4. Extinde complet șoldurile și genunchii în vârf. 5. Coboară bara controlat pe aceeași traiectorie.',
  instructions_en = '1. Stand in front of the bar with feet hip-width apart. 2. Bend down and grip the bar at shoulder width. 3. Lift the bar keeping your back straight and driving through your legs. 4. Fully extend hips and knees at the top. 5. Lower the bar with control along the same path.',
  muscles_primary = 'Ischiogambieri, Fesieri, Erector spinal',
  muscles_secondary = 'Cvadriceps, Trapez, Dorsal mare, Core, Antebrațe',
  tips = 'Bara mereu lipită de picioare. Spatele drept pe tot parcursul. Împinge pământul cu picioarele.',
  tips_en = 'Bar always close to the legs. Back straight throughout. Push the floor away with your legs.',
  common_mistakes = 'Rotunjirea spatelui. Bara departe de corp. Ridicarea cu spatele în loc de picioare.',
  common_mistakes_en = 'Rounding the back. Bar drifting away from the body. Lifting with the back instead of the legs.'
WHERE name_en = 'Deadlift';

UPDATE exercise_library SET
  instructions = '1. Ridică bara de pe sol într-un clean (la piept). 2. Stabilizează bara pe deltoizii anteriori. 3. Împinge bara deasupra capului cu presă militară. 4. Blochează brațele sus. 5. Coboară bara controlat la piept și apoi la sol.',
  instructions_en = '1. Lift the bar from the floor into a clean (to the chest). 2. Stabilize the bar on the front delts. 3. Press the bar overhead with a military press. 4. Lock out arms overhead. 5. Lower the bar with control to chest and then to the floor.',
  muscles_primary = 'Cvadriceps, Fesieri, Deltoid, Trapez',
  muscles_secondary = 'Triceps, Core, Erector spinal, Ischiogambieri',
  tips = 'Faza de clean trebuie să fie explozivă. Stabilizează-te înainte de presă. Menține abdomenul contractat pe tot parcursul.',
  tips_en = 'The clean phase should be explosive. Stabilize before the press. Keep your core engaged throughout.',
  common_mistakes = 'Lipsa stabilizării între clean și presă. Forma proastă la clean. Arcuirea spatelui la presă.',
  common_mistakes_en = 'Lack of stabilization between clean and press. Poor form on the clean. Back arching on the press.'
WHERE name_en = 'Clean and Press';

UPDATE exercise_library SET
  instructions = '1. Stai în picioare, apoi coboară într-o genuflexiune. 2. Pune mâinile pe sol și aruncă picioarele înapoi în poziție de plank. 3. Fă o flotare (opțional). 4. Sari cu picioarele înapoi spre mâini. 5. Sari exploziv sus cu brațele deasupra capului.',
  instructions_en = '1. Stand, then drop into a squat. 2. Place hands on the floor and jump feet back to plank position. 3. Perform a push-up (optional). 4. Jump feet back toward hands. 5. Jump explosively up with arms overhead.',
  muscles_primary = 'Cvadriceps, Piept, Core',
  muscles_secondary = 'Fesieri, Ischiogambieri, Triceps, Deltoid',
  tips = 'Menține un ritm constant. Aterizează moale la fiecare repetare. Adaptează intensitatea la nivelul tău.',
  tips_en = 'Maintain a steady rhythm. Land softly on each rep. Adapt intensity to your level.',
  common_mistakes = 'Forma proastă din cauza oboselii. Aterizarea dură pe genunchi. Lipsa controlului în faza de plank.',
  common_mistakes_en = 'Poor form due to fatigue. Hard landing on knees. Lack of control in the plank phase.'
WHERE name_en = 'Burpees';

UPDATE exercise_library SET
  instructions = '1. Stai cu picioarele la lățimea umerilor, kettlebell-ul între picioare. 2. Apleacă-te de la șold și apucă kettlebell-ul. 3. Balansează kettlebell-ul înapoi între picioare. 4. Extinde exploziv șoldurile aruncând kettlebell-ul înainte la nivelul umerilor. 5. Lasă kettlebell-ul să revină între picioare și repetă.',
  instructions_en = '1. Stand with feet shoulder-width apart, kettlebell between your legs. 2. Hinge at the hips and grip the kettlebell. 3. Swing the kettlebell back between your legs. 4. Explosively extend your hips, swinging the kettlebell forward to shoulder height. 5. Let the kettlebell swing back between your legs and repeat.',
  muscles_primary = 'Fesieri, Ischiogambieri, Erector spinal',
  muscles_secondary = 'Core, Deltoid, Antebrațe, Cvadriceps',
  tips = 'Puterea vine din șolduri, nu din brațe. Menține spatele drept. Strânge fesierii exploziv la extensie.',
  tips_en = 'Power comes from the hips, not the arms. Keep your back straight. Squeeze glutes explosively at extension.',
  common_mistakes = 'Ridicarea cu spatele în loc de șolduri. Genuflexiune în loc de hip hinge. Hiperextensia spatelui în vârf.',
  common_mistakes_en = 'Lifting with the back instead of hips. Squatting instead of hip hinging. Hyperextending the back at the top.'
WHERE name_en = 'Kettlebell Swing';

UPDATE exercise_library SET
  instructions = '1. Stai cu ganterele la nivelul umerilor, picioarele la lățimea umerilor. 2. Coboară într-o genuflexiune. 3. La urcare, folosește impulsul pentru a împinge ganterele deasupra capului. 4. Blochează brațele sus. 5. Coboară ganterele la umeri și repetă.',
  instructions_en = '1. Stand with dumbbells at shoulder level, feet shoulder-width apart. 2. Lower into a squat. 3. On the way up, use the momentum to press dumbbells overhead. 4. Lock out arms overhead. 5. Lower dumbbells to shoulders and repeat.',
  muscles_primary = 'Cvadriceps, Fesieri, Deltoid',
  muscles_secondary = 'Triceps, Core, Ischiogambieri',
  tips = 'Mișcarea trebuie să fie fluidă din genuflexiune în presă. Menține abdomenul contractat. Folosește impulsul din picioare.',
  tips_en = 'The movement should flow smoothly from squat to press. Keep your core engaged. Use the leg drive.',
  common_mistakes = 'Separarea genuflexiunii de presă (două mișcări distincte). Arcuirea spatelui la presă. Genunchii spre interior.',
  common_mistakes_en = 'Separating the squat from the press (two distinct movements). Arching the back on the press. Knees caving in.'
WHERE name_en = 'Dumbbell Thrusters';

UPDATE exercise_library SET
  instructions = '1. Stai cu bara pe sol, picioarele la lățimea șoldurilor. 2. Apucă bara lat, brațele drepte. 3. Ridică bara exploziv de pe sol, extinzând șoldurile și genunchii. 4. Trage bara deasupra capului într-o singură mișcare fluidă. 5. Prinde bara deasupra capului cu brațele blocate, genunchii ușor flexați.',
  instructions_en = '1. Stand with the bar on the floor, feet hip-width apart. 2. Grip the bar wide, arms straight. 3. Explosively lift the bar off the floor, extending hips and knees. 4. Pull the bar overhead in one fluid motion. 5. Catch the bar overhead with locked arms, knees slightly bent.',
  muscles_primary = 'Cvadriceps, Fesieri, Trapez, Deltoid',
  muscles_secondary = 'Ischiogambieri, Erector spinal, Core, Triceps',
  tips = 'Mișcarea trebuie să fie explozivă și fluidă. Bara rămâne aproape de corp. Începe cu greutate ușoară pentru a învăța tehnica.',
  tips_en = 'The movement should be explosive and fluid. The bar stays close to the body. Start with light weight to learn the technique.',
  common_mistakes = 'Tragerea cu brațele în loc de extensia șoldurilor. Bara departe de corp. Lipsa mobilității pentru prindere.',
  common_mistakes_en = 'Pulling with the arms instead of hip extension. Bar drifting from the body. Lack of mobility for the catch.'
WHERE name_en = 'Barbell Snatch';

-- ============================================================
-- VERIFICATION QUERY (optional - uncomment to check)
-- ============================================================
-- SELECT name_en,
--   CASE WHEN instructions IS NOT NULL THEN '✓' ELSE '✗' END as has_instructions,
--   CASE WHEN instructions_en IS NOT NULL THEN '✓' ELSE '✗' END as has_instructions_en,
--   CASE WHEN muscles_primary IS NOT NULL THEN '✓' ELSE '✗' END as has_muscles
-- FROM exercise_library
-- WHERE is_custom = false
-- ORDER BY muscle_group, name_en;
