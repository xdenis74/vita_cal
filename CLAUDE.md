# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

Calora Ai is an AI-powered calorie tracker built with Flutter + Supabase + Claude API Vision. All UI text is in Romanian. The app targets iOS and Android.

## Common Commands

```bash
flutter run                          # Run the app
flutter test                         # Run all tests
flutter test test/widget_test.dart   # Run a single test
flutter analyze                      # Static analysis
dart format lib test                 # Format code
flutter pub get                      # Install dependencies
```

## Architecture

**Stack:** Flutter (Dart) + Supabase (auth, database, storage, edge functions) + GPT-4o Vision (food analysis via Supabase Edge Function, tiered: gpt-4o-mini → gpt-4o escalation)

**State Management:** Riverpod (`flutter_riverpod`). All providers in `lib/providers/providers.dart`.

**Routing:** GoRouter (`go_router`) configured in `lib/router/app_router.dart`. ShellRoute wraps the main tabs (Home/Recipes/Wellness/Profile) with a shared bottom nav + camera FAB.

**Structure:**
- `lib/core/theme/` — `app_theme.dart` (light/dark, auto-adaptive), `app_colors.dart` (accent: #2D6A4F forest green)
- `lib/core/utils/` — `calorie_calculator.dart` (Mifflin-St Jeor formula), `proverbs.dart` (Latin + Romanian motivational quotes)
- `lib/core/constants/` — `app_constants.dart` (Supabase config, meal type helpers, greeting logic)
- `lib/models/` — Data classes: `profile.dart`, `meal.dart`, `meal_item.dart`, `food_analysis.dart`, `recipe.dart`, `wellness_exercise.dart`, `weight_log.dart`
- `lib/repositories/` — Supabase data access: auth, profile, meal, recipe, wellness, weight
- `lib/providers/` — Riverpod providers for all state (auth, profile, meals, recipes, wellness, stats)
- `lib/screens/` — UI organized by feature: splash, auth, onboarding, home, camera, recipes, wellness, profile
- `lib/widgets/` — Shared widgets: `shell_screen.dart` (bottom nav), `health_score_badge.dart`

**Backend:**
- `supabase/schema.sql` — Full database schema with RLS policies
- `supabase/functions/analyze-food/index.ts` — Edge Function sending photos to Claude Haiku Vision, returns JSON with food analysis

**Key Flow:** User takes photo → Edge Function sends to GPT-4o-mini (escalates to GPT-4o if confidence < 0.6) → AI returns calories/macros/health score/tip/confidence → user confirms → saved to Supabase.

## Design System

- **Typography:** DM Serif Display (italic) for headings, DM Sans for body (via `google_fonts`)
- **Colors:** Pure white light / pure black dark backgrounds. Accent #64689B (Crown Blue) used sparingly. Health scores: green / yellow / orange (never red)
- **Tone:** Always positive and encouraging, never negative or guilt-inducing. Romanian language throughout.

## Configuration

- **Supabase credentials:** Set `supabaseUrl` and `supabaseAnonKey` in `lib/core/constants/app_constants.dart`
- **OpenAI API key:** Set as `OPENAI_API_KEY` environment variable in Supabase Edge Function (never in Flutter code)
- **Linting:** `analysis_options.yaml` extends `package:flutter_lints/flutter.yaml`
