import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'core/constants/app_constants.dart';
import 'core/theme/app_theme.dart';
import 'demo/demo_data.dart' show kDemoMode;
import 'demo/demo_overrides.dart';
import 'providers/locale_provider.dart';
import 'providers/theme_provider.dart';
import 'router/app_router.dart';
import 'services/notification_service.dart';
import 'services/revenue_cat_service.dart';
import 'services/sync_service.dart';

void main() {
  // Catch Flutter framework errors
  FlutterError.onError = (details) {
    if (kDebugMode) debugPrint('Flutter error: ${details.exceptionAsString()}');
    FlutterError.presentError(details);
  };

  // Ensure binding + runApp are in the SAME zone to prevent Zone mismatch
  runZonedGuarded(
    () async {
      WidgetsFlutterBinding.ensureInitialized();

      try {
        await initializeDateFormatting();
      } catch (e) {
        if (kDebugMode) debugPrint('Date formatting init error: $e');
      }

      await Supabase.initialize(
        url: AppConstants.supabaseUrl,
        anonKey: AppConstants.supabaseAnonKey,
      );

      // Skip heavy services in demo mode (screenshots only)
      if (!kDemoMode) {
        // Initialize RevenueCat
        try {
          await RevenueCatService.init();
        } catch (e) {
          if (kDebugMode) debugPrint('RevenueCat init error: $e');
        }
      }

      // Transparent status bar — theme-aware brightness set in VitaCalApp
      SystemChrome.setSystemUIOverlayStyle(
        const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
      );

      if (!kDemoMode) {
        await NotificationService.initialize();

        // Initialize offline sync
        try {
          SyncService.init();
        } catch (e) {
          if (kDebugMode) debugPrint('SyncService init error: $e');
        }
      }

      await SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
      ]);

      runApp(
        ProviderScope(
          overrides: kDemoMode ? demoOverrides : const [],
          child: const VitaCalApp(),
        ),
      );
    },
    (error, stack) {
      if (kDebugMode) debugPrint('Uncaught error: $error');
    },
  );
}

class VitaCalApp extends ConsumerWidget {
  const VitaCalApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    final localeAsync = ref.watch(localeProvider);
    final locale = localeAsync.valueOrNull ?? const Locale('ro');
    final themeMode =
        ref.watch(themeModeProvider).valueOrNull ?? ThemeMode.system;

    // Ensure status bar adapts to current theme
    final isDark =
        themeMode == ThemeMode.dark ||
        (themeMode == ThemeMode.system &&
            MediaQuery.platformBrightnessOf(context) == Brightness.dark);
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      ),
    );

    return MaterialApp.router(
      title: 'Calora Ai',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: themeMode,
      routerConfig: router,
      locale: locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
    );
  }
}
