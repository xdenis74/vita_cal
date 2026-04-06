import 'package:vita_cal/models/workout.dart';

class WorkoutData {
  WorkoutData._();

  /// Returns the appropriate workout plan based on the user's goal.
  static WorkoutPlan getPlanForGoal(String goalName) {
    switch (goalName) {
      case 'slabesc':
        return weightLossPlan;
      case 'masa':
      case 'performanta':
        return muscleBuildingPlan;
      case 'mentin':
      case 'remodelare':
      case 'longevitate':
      default:
        return maintenancePlan;
    }
  }

  // ── 1. Weight Loss Plan (Slabire) ──

  static const weightLossPlan = WorkoutPlan(
    id: 'weight_loss',
    name: 'Plan Slabire',
    description: 'Cardio + circuit pentru arderea grasimilor',
    goalType: 'slabesc',
    daysPerWeek: 4,
    days: [
      // Day 1: Full Body Circuit
      WorkoutDay(
        dayNumber: 1,
        name: 'Circuit Full Body',
        focus: 'Tot corpul',
        estimatedMinutes: 35,
        estimatedCalories: 350,
        exercises: [
          Exercise(
            name: 'Genuflexiuni',
            sets: 3,
            reps: '15',
            restSeconds: 30,
            notes: 'Coboara pana la 90 grade',
          ),
          Exercise(
            name: 'Flotari',
            sets: 3,
            reps: '12',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Fandari alternante',
            sets: 3,
            reps: '12 / picior',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Plansa (Plank)',
            sets: 3,
            reps: '40 sec',
            restSeconds: 20,
          ),
          Exercise(
            name: 'Jumping Jacks',
            sets: 3,
            reps: '30 sec',
            restSeconds: 20,
          ),
          Exercise(
            name: 'Mountain Climbers',
            sets: 3,
            reps: '30 sec',
            restSeconds: 20,
          ),
          Exercise(
            name: 'Burpees',
            sets: 3,
            reps: '10',
            restSeconds: 45,
            notes: 'Ritm constant, fara pauze lungi',
          ),
          Exercise(
            name: 'Abdomene Bicycle',
            sets: 3,
            reps: '20',
            restSeconds: 30,
          ),
        ],
      ),

      // Day 2: Cardio + Core
      WorkoutDay(
        dayNumber: 2,
        name: 'Cardio + Core',
        focus: 'Cardio, Abdomen',
        estimatedMinutes: 30,
        estimatedCalories: 300,
        exercises: [
          Exercise(
            name: 'Alergare pe loc (High Knees)',
            sets: 4,
            reps: '30 sec',
            restSeconds: 15,
          ),
          Exercise(
            name: 'Sarituri cu coarda (sau fara)',
            sets: 4,
            reps: '45 sec',
            restSeconds: 20,
          ),
          Exercise(
            name: 'Crunch-uri',
            sets: 3,
            reps: '20',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Plansa laterala',
            sets: 3,
            reps: '30 sec / parte',
            restSeconds: 20,
          ),
          Exercise(
            name: 'Ridicari de picioare',
            sets: 3,
            reps: '15',
            restSeconds: 30,
            notes: 'Controleaza miscarea, fara balans',
          ),
          Exercise(
            name: 'Russian Twists',
            sets: 3,
            reps: '20',
            restSeconds: 30,
          ),
        ],
      ),

      // Day 3: Upper Body Circuit
      WorkoutDay(
        dayNumber: 3,
        name: 'Circuit Upper Body',
        focus: 'Piept, Spate, Umeri, Brate',
        estimatedMinutes: 35,
        estimatedCalories: 320,
        exercises: [
          Exercise(
            name: 'Flotari diamant',
            sets: 3,
            reps: '10',
            restSeconds: 30,
            notes: 'Mainile apropiate sub piept',
          ),
          Exercise(
            name: 'Flotari late',
            sets: 3,
            reps: '12',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Dips pe scaun',
            sets: 3,
            reps: '12',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Superman',
            sets: 3,
            reps: '15',
            restSeconds: 20,
          ),
          Exercise(
            name: 'Ridicari laterale (cu sticle de apa)',
            sets: 3,
            reps: '15',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Curl biceps (cu sticle/gantere)',
            sets: 3,
            reps: '12',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Plansa cu atingere de umar',
            sets: 3,
            reps: '10 / parte',
            restSeconds: 30,
          ),
        ],
      ),

      // Day 4: HIIT + Lower Body
      WorkoutDay(
        dayNumber: 4,
        name: 'HIIT + Lower Body',
        focus: 'Picioare, Fesieri, Cardio',
        estimatedMinutes: 30,
        estimatedCalories: 380,
        exercises: [
          Exercise(
            name: 'Squat Jumps',
            sets: 4,
            reps: '12',
            restSeconds: 30,
            notes: 'Exploziv, aterizare moale',
          ),
          Exercise(
            name: 'Fandari cu salt',
            sets: 3,
            reps: '10 / picior',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Glute Bridge',
            sets: 3,
            reps: '15',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Wall Sit',
            sets: 3,
            reps: '40 sec',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Sumo Squats',
            sets: 3,
            reps: '15',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Calf Raises',
            sets: 3,
            reps: '20',
            restSeconds: 20,
          ),
          Exercise(
            name: 'Sprint pe loc',
            sets: 4,
            reps: '20 sec',
            restSeconds: 10,
            notes: 'All out! Intensitate maxima',
          ),
        ],
      ),
    ],
  );

  // ── 2. Muscle Building Plan (Masa Musculara) ──

  static const muscleBuildingPlan = WorkoutPlan(
    id: 'muscle_building',
    name: 'Plan Masa Musculara',
    description: 'Push / Pull / Legs pentru crestere musculara',
    goalType: 'masa',
    daysPerWeek: 5,
    days: [
      // Day 1: Push (Chest, Shoulders, Triceps)
      WorkoutDay(
        dayNumber: 1,
        name: 'Push Day',
        focus: 'Piept, Umeri, Triceps',
        estimatedMinutes: 50,
        estimatedCalories: 400,
        exercises: [
          Exercise(
            name: 'Impins cu bara (Bench Press)',
            sets: 4,
            reps: '8-10',
            restSeconds: 90,
            notes: 'Controleaza coborarea, explozie la urcare',
          ),
          Exercise(
            name: 'Impins cu gantere inclinat',
            sets: 3,
            reps: '10-12',
            restSeconds: 75,
          ),
          Exercise(
            name: 'Fluturari cu gantere',
            sets: 3,
            reps: '12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Impins militar (Overhead Press)',
            sets: 4,
            reps: '8-10',
            restSeconds: 90,
          ),
          Exercise(
            name: 'Ridicari laterale cu gantere',
            sets: 3,
            reps: '15',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Extensii triceps la scripete',
            sets: 3,
            reps: '12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Dips (paralele)',
            sets: 3,
            reps: 'AMRAP',
            restSeconds: 60,
            notes: 'Cat mai multe repetari posibile',
          ),
        ],
      ),

      // Day 2: Pull (Back, Biceps)
      WorkoutDay(
        dayNumber: 2,
        name: 'Pull Day',
        focus: 'Spate, Biceps',
        estimatedMinutes: 50,
        estimatedCalories: 380,
        exercises: [
          Exercise(
            name: 'Tractiuni (Pull-ups)',
            sets: 4,
            reps: 'AMRAP',
            restSeconds: 90,
            notes: 'Priza lata, controleaza coborarea',
          ),
          Exercise(
            name: 'Ramat cu bara',
            sets: 4,
            reps: '8-10',
            restSeconds: 90,
          ),
          Exercise(
            name: 'Ramat cu gantera (un brat)',
            sets: 3,
            reps: '10-12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Pullover cu gantera',
            sets: 3,
            reps: '12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Face Pulls',
            sets: 3,
            reps: '15',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Curl biceps cu bara EZ',
            sets: 3,
            reps: '10-12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Curl ciocan cu gantere',
            sets: 3,
            reps: '12',
            restSeconds: 45,
          ),
        ],
      ),

      // Day 3: Legs
      WorkoutDay(
        dayNumber: 3,
        name: 'Leg Day',
        focus: 'Cvadriceps, Ischiogambieri, Fesieri',
        estimatedMinutes: 55,
        estimatedCalories: 450,
        exercises: [
          Exercise(
            name: 'Genuflexiuni cu bara (Squat)',
            sets: 4,
            reps: '8-10',
            restSeconds: 120,
            notes: 'Spate drept, coboari sub paralel',
          ),
          Exercise(
            name: 'Presa pentru picioare (Leg Press)',
            sets: 4,
            reps: '10-12',
            restSeconds: 90,
          ),
          Exercise(
            name: 'Fandari cu gantere',
            sets: 3,
            reps: '10 / picior',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Indreptari romanesti (RDL)',
            sets: 3,
            reps: '10-12',
            restSeconds: 90,
            notes: 'Simte intinderea in ischiogambieri',
          ),
          Exercise(
            name: 'Extensii picioare (Leg Extensions)',
            sets: 3,
            reps: '12-15',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Flexii picioare (Leg Curls)',
            sets: 3,
            reps: '12-15',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Ridicari pe varfuri (Calf Raises)',
            sets: 4,
            reps: '15-20',
            restSeconds: 30,
          ),
        ],
      ),

      // Day 4: Upper Body
      WorkoutDay(
        dayNumber: 4,
        name: 'Upper Body',
        focus: 'Piept, Spate, Umeri, Brate',
        estimatedMinutes: 50,
        estimatedCalories: 400,
        exercises: [
          Exercise(
            name: 'Impins cu gantere orizontal',
            sets: 4,
            reps: '10-12',
            restSeconds: 75,
          ),
          Exercise(
            name: 'Ramat la cablu (seated row)',
            sets: 4,
            reps: '10-12',
            restSeconds: 75,
          ),
          Exercise(
            name: 'Impins cu gantere pe plan inclinat',
            sets: 3,
            reps: '12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Tractiuni cu priza ingusta',
            sets: 3,
            reps: 'AMRAP',
            restSeconds: 75,
          ),
          Exercise(
            name: 'Ridicari laterale + frontale (superset)',
            sets: 3,
            reps: '12 + 12',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Curl biceps concentrat',
            sets: 3,
            reps: '12',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Extensii triceps overhead',
            sets: 3,
            reps: '12',
            restSeconds: 45,
          ),
        ],
      ),

      // Day 5: Lower Body + Core
      WorkoutDay(
        dayNumber: 5,
        name: 'Lower Body + Core',
        focus: 'Picioare, Fesieri, Abdomen',
        estimatedMinutes: 50,
        estimatedCalories: 430,
        exercises: [
          Exercise(
            name: 'Genuflexiuni frontale (Front Squat)',
            sets: 4,
            reps: '8-10',
            restSeconds: 90,
          ),
          Exercise(
            name: 'Hip Thrust cu bara',
            sets: 4,
            reps: '10-12',
            restSeconds: 75,
            notes: 'Contractie maxima in fesieri sus',
          ),
          Exercise(
            name: 'Bulgarian Split Squat',
            sets: 3,
            reps: '10 / picior',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Indreptari sumo (Sumo Deadlift)',
            sets: 3,
            reps: '10',
            restSeconds: 90,
          ),
          Exercise(
            name: 'Plansa cu greutate',
            sets: 3,
            reps: '45 sec',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Cable Crunch',
            sets: 3,
            reps: '15',
            restSeconds: 30,
          ),
        ],
      ),
    ],
  );

  // ── 3. Maintenance Plan (Mentinere) ──

  static const maintenancePlan = WorkoutPlan(
    id: 'maintenance',
    name: 'Plan Mentinere',
    description: 'Full body, 3 zile pe saptamana',
    goalType: 'mentin',
    daysPerWeek: 3,
    days: [
      // Day 1: Full Body Strength
      WorkoutDay(
        dayNumber: 1,
        name: 'Full Body Strength',
        focus: 'Tot corpul - Forta',
        estimatedMinutes: 45,
        estimatedCalories: 350,
        exercises: [
          Exercise(
            name: 'Genuflexiuni cu gantere',
            sets: 3,
            reps: '12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Impins cu gantere orizontal',
            sets: 3,
            reps: '10-12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Ramat cu gantera (un brat)',
            sets: 3,
            reps: '10 / parte',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Impins militar cu gantere',
            sets: 3,
            reps: '10',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Indreptari romanesti (RDL)',
            sets: 3,
            reps: '12',
            restSeconds: 60,
          ),
          Exercise(
            name: 'Plansa (Plank)',
            sets: 3,
            reps: '45 sec',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Curl biceps cu gantere',
            sets: 3,
            reps: '12',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Extensii triceps cu gantera',
            sets: 3,
            reps: '12',
            restSeconds: 45,
          ),
        ],
      ),

      // Day 2: Cardio + Flexibility
      WorkoutDay(
        dayNumber: 2,
        name: 'Cardio + Mobilitate',
        focus: 'Cardio, Flexibilitate',
        estimatedMinutes: 40,
        estimatedCalories: 280,
        exercises: [
          Exercise(
            name: 'Incalzire dinamica',
            sets: 1,
            reps: '5 min',
            restSeconds: 0,
            notes: 'Rotatii brate, fandari de mobilitate',
          ),
          Exercise(
            name: 'Mers rapid sau alergare usoara',
            sets: 1,
            reps: '15 min',
            restSeconds: 0,
          ),
          Exercise(
            name: 'Yoga Flow (Salutul Soarelui)',
            sets: 3,
            reps: '5 cicluri',
            restSeconds: 30,
            notes: 'Respira profund, miscare fluida',
          ),
          Exercise(
            name: 'Stretching ischiogambieri',
            sets: 2,
            reps: '45 sec / parte',
            restSeconds: 15,
          ),
          Exercise(
            name: 'Deschidere sold (pigeon pose)',
            sets: 2,
            reps: '45 sec / parte',
            restSeconds: 15,
          ),
          Exercise(
            name: 'Relaxare si respiratie (cool down)',
            sets: 1,
            reps: '3 min',
            restSeconds: 0,
          ),
        ],
      ),

      // Day 3: Full Body Functional
      WorkoutDay(
        dayNumber: 3,
        name: 'Full Body Functional',
        focus: 'Tot corpul - Functional',
        estimatedMinutes: 40,
        estimatedCalories: 320,
        exercises: [
          Exercise(
            name: 'Kettlebell Swing (sau gantera)',
            sets: 3,
            reps: '15',
            restSeconds: 45,
            notes: 'Forta din solduri, nu din brate',
          ),
          Exercise(
            name: 'Flotari',
            sets: 3,
            reps: '12-15',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Goblet Squat',
            sets: 3,
            reps: '12',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Ramat invers (TRX sau bara)',
            sets: 3,
            reps: '10-12',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Step-ups pe banca',
            sets: 3,
            reps: '10 / picior',
            restSeconds: 45,
          ),
          Exercise(
            name: 'Bear Crawl',
            sets: 3,
            reps: '30 sec',
            restSeconds: 30,
          ),
          Exercise(
            name: 'Dead Bug',
            sets: 3,
            reps: '10 / parte',
            restSeconds: 30,
            notes: 'Spate lipit de podea, miscare controlata',
          ),
        ],
      ),
    ],
  );
}
