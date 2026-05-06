import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';

class RevenueCatService {
  // ─── RevenueCat Public API Key ───────────────────────────────────────
  // One key handles both sandbox (TestFlight/Simulator) and production
  // (App Store). RevenueCat detects the environment automatically.
  //
  // ACTION NEEDED before App Store submission:
  //   1. Open RevenueCat Dashboard → Apps → Calora AI (iOS)
  //   2. Copy the Public app-specific API key (starts with "appl_")
  //   3. Paste it below, replacing the current test_ key
  static const _appleApiKey = 'appl_CHTpYJBILGNukZpCaAFTUonSnJn';
  // Android: configure separately when Google Play is ready
  static const _googleApiKey = 'test_ptkVAhCBUmPXnnzjiNkWEIBHdhE';

  static const entitlementId = 'Calora Ai Pro';

  static bool _initialized = false;
  static bool get isInitialized => _initialized;

  static Future<void> init() async {
    final key = Platform.isIOS ? _appleApiKey : _googleApiKey;
    await Purchases.setLogLevel(kDebugMode ? LogLevel.debug : LogLevel.error);
    await Purchases.configure(PurchasesConfiguration(key));
    _initialized = true;
  }

  static Future<void> login(String userId) async {
    if (!_initialized) return;
    try {
      await Purchases.logIn(userId);
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat login error: $e');
    }
  }

  static Future<void> logout() async {
    if (!_initialized) return;
    try {
      await Purchases.logOut();
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat logout error: $e');
    }
  }

  static Future<bool> isPremium() async {
    if (!_initialized) return false;
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.all[entitlementId]?.isActive ?? false;
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat isPremium error: $e');
      return false;
    }
  }

  static Future<List<Package>> getOfferings() async {
    if (!_initialized) return [];
    try {
      final offerings = await Purchases.getOfferings();
      return offerings.current?.availablePackages ?? [];
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat getOfferings error: $e');
      return [];
    }
  }

  static Future<bool> purchasePackage(Package package) async {
    if (!_initialized) return false;
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      return result.customerInfo.entitlements.all[entitlementId]?.isActive ??
          false;
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat purchasePackage error: $e');
      return false;
    }
  }

  static Future<bool> restore() async {
    if (!_initialized) return false;
    try {
      final customerInfo = await Purchases.restorePurchases();
      return customerInfo.entitlements.all[entitlementId]?.isActive ?? false;
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat restore error: $e');
      return false;
    }
  }

  /// Shows the RevenueCat remote paywall for the [entitlementId] entitlement.
  /// Returns true if the user purchased or restored, false if cancelled/error.
  /// Falls back gracefully if RC is not initialized.
  static Future<bool> presentPaywall() async {
    if (!_initialized) return false;
    try {
      final result = await RevenueCatUI.presentPaywallIfNeeded(
        entitlementId,
        displayCloseButton: true,
      );
      return result == PaywallResult.purchased ||
          result == PaywallResult.restored;
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat presentPaywall error: $e');
      return false;
    }
  }

  /// Like [presentPaywall] but shows a friendly Romanian dialog on error
  /// instead of the native RevenueCat error alert.
  static Future<bool> presentPaywallWithContext(BuildContext context) async {
    if (!_initialized) {
      await _showUnavailableDialog(context);
      return false;
    }
    // Check offerings first — avoids the native SDK error dialog on Error 23
    final packages = await getOfferings();
    if (packages.isEmpty) {
      if (context.mounted) await _showUnavailableDialog(context);
      return false;
    }
    try {
      final result = await RevenueCatUI.presentPaywallIfNeeded(
        entitlementId,
        displayCloseButton: true,
      );
      return result == PaywallResult.purchased ||
          result == PaywallResult.restored;
    } on PlatformException catch (e) {
      if (kDebugMode) debugPrint('RevenueCat presentPaywall error: $e');
      if (context.mounted) await _showUnavailableDialog(context);
      return false;
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat presentPaywall error: $e');
      return false;
    }
  }

  /// Shows the RevenueCat Customer Center (manage subscription, restore, etc.)
  static Future<void> presentCustomerCenter() async {
    if (!_initialized) return;
    try {
      await RevenueCatUI.presentCustomerCenter();
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat presentCustomerCenter error: $e');
    }
  }

  /// Like [presentCustomerCenter] but shows a friendly dialog on error.
  static Future<void> presentCustomerCenterWithContext(
      BuildContext context) async {
    if (!_initialized) {
      await _showUnavailableDialog(context);
      return;
    }
    try {
      await RevenueCatUI.presentCustomerCenter();
    } on PlatformException catch (e) {
      if (kDebugMode) debugPrint('RevenueCat presentCustomerCenter error: $e');
      if (context.mounted) await _showUnavailableDialog(context);
    } catch (e) {
      if (kDebugMode) debugPrint('RevenueCat presentCustomerCenter error: $e');
    }
  }

  static Future<void> _showUnavailableDialog(BuildContext context) {
    return showCupertinoDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('Premium momentan indisponibil'),
        content: const Text(
          'Abonamentele se pot activa doar pe iPhone fizic cu cont App Store activ. '
          'Pe simulator sau fără produse configurate în RevenueCat nu funcționează.',
        ),
        actions: [
          CupertinoDialogAction(
            isDefaultAction: true,
            child: const Text('OK'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
