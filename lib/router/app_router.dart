import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/language/language_selection_screen.dart';
import '../screens/auth/auth_screen.dart';
import '../screens/onboarding/onboarding_screen.dart';
import '../screens/home/home_screen.dart';
import '../screens/camera/camera_screen.dart';
import '../screens/camera/voice_logging_screen.dart';
import '../screens/camera/analysis_result_screen.dart';
import '../screens/recipes/recipes_screen.dart';
import '../screens/recipes/recipe_detail_screen.dart';
import '../screens/recipes/add_recipe_screen.dart';
import '../screens/wellness/wellness_screen.dart';
import '../screens/wellness/workout_screen.dart';
import '../screens/wellness/ai_coach_screen.dart';
import '../features/workout/screens/workout_picker_screen.dart';
import '../screens/profile/profile_screen.dart';
import '../screens/manual_entry/manual_entry_screen.dart';
import '../screens/barcode/barcode_scanner_screen.dart';
import '../screens/barcode/barcode_result_screen.dart';
import '../screens/fridge/fridge_results_screen.dart';
import '../screens/social/user_profile_screen.dart';
import '../screens/social/followers_screen.dart';
import '../screens/social/user_search_screen.dart';
import '../screens/social/activity_feed_screen.dart';
import '../screens/settings/notification_settings_screen.dart';
import '../screens/settings/smart_notification_settings_screen.dart';
import '../screens/settings/privacy_policy_screen.dart';
import '../screens/settings/sources_screen.dart';
import '../screens/legal/terms_of_service_screen.dart';
import '../screens/reports/reports_screen.dart';
import '../screens/reports/monthly_snapshot_screen.dart';
import '../screens/paywall/paywall_screen.dart';
import '../screens/notifications/notification_permission_screen.dart';
import '../screens/leaderboard/leaderboard_screen.dart';
import '../screens/leaderboard/groups_screen.dart';
import '../screens/leaderboard/group_detail_screen.dart';
import '../screens/leaderboard/challenge_detail_screen.dart';
import '../screens/messages/conversations_screen.dart';
import '../screens/messages/chat_screen.dart';
import '../demo/demo_data.dart' show kDemoMode;
import '../widgets/shell_screen.dart';
import '../models/barcode_product.dart';
import '../models/fridge_analysis.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    // In demo mode skip splash/auth and land straight on home
    initialLocation: kDemoMode ? '/home' : '/splash',
    redirect: (context, state) {
      // Demo mode: no auth check, show all screens freely
      if (kDemoMode) return null;

      final path = state.uri.path;
      // Public routes — never redirect
      if (path == '/splash' ||
          path == '/language' ||
          path == '/language-settings' ||
          path == '/onboarding' ||
          path == '/auth' ||
          path == '/notification-ask' ||
          path == '/terms') {
        return null;
      }
      final isLoggedIn = Supabase.instance.client.auth.currentUser != null;
      if (!isLoggedIn) return '/onboarding';
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/language',
        builder: (context, state) => const LanguageSelectionScreen(),
      ),
      GoRoute(
        path: '/language-settings',
        builder: (context, state) =>
            const LanguageSelectionScreen(isFromSettings: true),
      ),
      GoRoute(
        path: '/auth',
        builder: (context, state) => const AuthScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/notification-ask',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: NotificationPermissionScreen(
            onDone: () => GoRouter.of(context).go('/paywall'),
          ),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      GoRoute(
        path: '/paywall',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const PaywallScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
        ),
      ),
      ShellRoute(
        builder: (context, state, child) => ShellScreen(child: child),
        routes: [
          GoRoute(
            path: '/home',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: HomeScreen(),
            ),
          ),
          GoRoute(
            path: '/recipes',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: RecipesScreen(),
            ),
            routes: [
              GoRoute(
                path: 'add',
                pageBuilder: (context, state) => const CupertinoPage(
                  child: AddRecipeScreen(),
                ),
              ),
              GoRoute(
                path: ':id',
                pageBuilder: (context, state) => CupertinoPage(
                  child: RecipeDetailScreen(
                    recipeId: state.pathParameters['id'] ?? '',
                  ),
                ),
              ),
            ],
          ),
          GoRoute(
            path: '/wellness',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: WellnessScreen(),
            ),
          ),
          GoRoute(
            path: '/workout',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const WorkoutScreen(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                      .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
                  child: child,
                );
              },
            ),
          ),
          GoRoute(
            path: '/ai-coach',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const AiCoachScreen(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                      .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
                  child: child,
                );
              },
            ),
          ),
          GoRoute(
            path: '/gym',
            pageBuilder: (context, state) => CustomTransitionPage(
              key: state.pageKey,
              child: const WorkoutPickerScreen(),
              transitionsBuilder: (context, animation, secondaryAnimation, child) {
                return SlideTransition(
                  position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
                      .animate(CurvedAnimation(parent: animation, curve: Curves.easeOutCubic)),
                  child: child,
                );
              },
            ),
          ),
          GoRoute(
            path: '/profile',
            pageBuilder: (context, state) => const NoTransitionPage(
              child: ProfileScreen(),
            ),
          ),
        ],
      ),
      GoRoute(
        path: '/camera',
        pageBuilder: (context, state) {
          final extra = state.extra;
          String? initialMode;
          if (extra is Map<String, dynamic>) {
            initialMode = extra['mode'] as String?;
          }
          return CupertinoPage(
            child: CameraScreen(initialMode: initialMode),
          );
        },
      ),
      GoRoute(
        path: '/voice-log',
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: Scaffold(
            backgroundColor: Colors.transparent,
            body: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => context.pop(),
              child: Container(
                color: Colors.black54,
                alignment: Alignment.bottomCenter,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {},
                  child: const VoiceLoggingScreen(),
                ),
              ),
            ),
          ),
          opaque: false,
          barrierDismissible: true,
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              )),
              child: child,
            );
          },
        ),
      ),
      GoRoute(
        path: '/analysis-result',
        pageBuilder: (context, state) {
          final extra = state.extra;
          if (extra is! Map<String, dynamic>) {
            return const CupertinoPage(child: HomeScreen());
          }
          return CupertinoPage(
            child: AnalysisResultScreen(
              analysis: extra['analysis'],
              imageBytes: extra['imageBytes'],
              mimeType: extra['mimeType'],
            ),
          );
        },
      ),
      GoRoute(
        path: '/manual-entry',
        pageBuilder: (context, state) => const CupertinoPage(
          child: ManualEntryScreen(),
        ),
      ),
      GoRoute(
        path: '/barcode-scanner',
        pageBuilder: (context, state) => const CupertinoPage(
          child: BarcodeScannerScreen(),
        ),
      ),
      GoRoute(
        path: '/barcode-result',
        pageBuilder: (context, state) {
          final extra = state.extra;
          if (extra is! BarcodeProduct) {
            return const CupertinoPage(child: HomeScreen());
          }
          return CupertinoPage(
            child: BarcodeResultScreen(product: extra),
          );
        },
      ),
      GoRoute(
        path: '/fridge-results',
        pageBuilder: (context, state) {
          final extra = state.extra;
          if (extra is! FridgeAnalysis) {
            return const CupertinoPage(child: HomeScreen());
          }
          return CupertinoPage(
            child: FridgeResultsScreen(analysis: extra),
          );
        },
      ),
      GoRoute(
        path: '/user/:id',
        pageBuilder: (context, state) => CupertinoPage(
          child: UserProfileScreen(
            userId: state.pathParameters['id'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/followers/:id',
        pageBuilder: (context, state) => CupertinoPage(
          child: FollowersScreen(
            userId: state.pathParameters['id'] ?? '',
            showFollowers: true,
          ),
        ),
      ),
      GoRoute(
        path: '/following/:id',
        pageBuilder: (context, state) => CupertinoPage(
          child: FollowersScreen(
            userId: state.pathParameters['id'] ?? '',
            showFollowers: false,
          ),
        ),
      ),
      GoRoute(
        path: '/search-users',
        pageBuilder: (context, state) => const CupertinoPage(
          child: UserSearchScreen(),
        ),
      ),
      GoRoute(
        path: '/activity',
        pageBuilder: (context, state) => const CupertinoPage(
          child: ActivityFeedScreen(),
        ),
      ),
      GoRoute(
        path: '/notification-settings',
        pageBuilder: (context, state) => const CupertinoPage(
          child: NotificationSettingsScreen(),
        ),
      ),
      GoRoute(
        path: '/notification-settings-smart',
        pageBuilder: (context, state) => const CupertinoPage(
          child: SmartNotificationSettingsScreen(),
        ),
      ),
      GoRoute(
        path: '/reports',
        pageBuilder: (context, state) => const CupertinoPage(
          child: ReportsScreen(),
        ),
      ),
      GoRoute(
        path: '/monthly-snapshot',
        pageBuilder: (context, state) => const CupertinoPage(
          child: MonthlySnapshotScreen(),
        ),
      ),
      GoRoute(
        path: '/privacy-policy',
        pageBuilder: (context, state) => const CupertinoPage(
          child: PrivacyPolicyScreen(),
        ),
      ),
      GoRoute(
        path: '/terms',
        pageBuilder: (context, state) => const CupertinoPage(
          child: TermsOfServiceScreen(),
        ),
      ),

      // ── Leaderboard & Community ──
      GoRoute(
        path: '/leaderboard',
        pageBuilder: (context, state) => const CupertinoPage(
          child: LeaderboardScreen(),
        ),
      ),
      GoRoute(
        path: '/groups',
        pageBuilder: (context, state) => const CupertinoPage(
          child: GroupsScreen(),
        ),
      ),
      GoRoute(
        path: '/groups/:id',
        pageBuilder: (context, state) => CupertinoPage(
          child: GroupDetailScreen(
            groupId: state.pathParameters['id'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/challenges/:id',
        pageBuilder: (context, state) => CupertinoPage(
          child: ChallengeDetailScreen(
            challengeId: state.pathParameters['id'] ?? '',
          ),
        ),
      ),

      // ── Messages & Chat ──
      GoRoute(
        path: '/messages',
        pageBuilder: (context, state) => const CupertinoPage(
          child: ConversationsScreen(),
        ),
      ),
      GoRoute(
        path: '/chat/:id',
        pageBuilder: (context, state) => CupertinoPage(
          child: ChatScreen(
            conversationId: state.pathParameters['id'] ?? '',
          ),
        ),
      ),
      GoRoute(
        path: '/sources',
        pageBuilder: (context, state) => const CupertinoPage(
          child: SourcesScreen(),
        ),
      ),
    ],
  );
});
