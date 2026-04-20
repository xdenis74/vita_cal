import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _key = 'app_locale';

// Supported locales in the app
const _supportedCodes = {'ro', 'en'};

final localeProvider = AsyncNotifierProvider<LocaleNotifier, Locale>(
  LocaleNotifier.new,
);

class LocaleNotifier extends AsyncNotifier<Locale> {
  @override
  Future<Locale> build() async {
    final prefs = await SharedPreferences.getInstance();
    final code = prefs.getString(_key);
    if (code != null) return Locale(code);
    // Use device locale if supported, otherwise default to Romanian
    final deviceCode = ui.PlatformDispatcher.instance.locale.languageCode;
    return Locale(_supportedCodes.contains(deviceCode) ? deviceCode : 'ro');
  }

  Future<void> setLocale(Locale locale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, locale.languageCode);
    state = AsyncValue.data(locale);
  }
}

final hasSelectedLocaleProvider = FutureProvider<bool>((ref) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.containsKey(_key);
});
