import 'package:flutter/services.dart';

/// Apple-style haptic feedback utility.
class Haptics {
  Haptics._();

  /// Light tap — for selections, toggles.
  static void light() => HapticFeedback.lightImpact();

  /// Medium tap — for confirmations, completed actions.
  static void medium() => HapticFeedback.mediumImpact();

  /// Heavy tap — for important actions.
  static void heavy() => HapticFeedback.heavyImpact();

  /// Selection tick — for picker scrolling, stepping through items.
  static void selection() => HapticFeedback.selectionClick();

  /// Success vibration pattern.
  static void success() => HapticFeedback.mediumImpact();

  /// Error vibration.
  static void error() => HapticFeedback.heavyImpact();
}
