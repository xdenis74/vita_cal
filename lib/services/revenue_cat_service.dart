import 'dart:io';
import 'package:purchases_flutter/purchases_flutter.dart';

class RevenueCatService {
  static const _appleApiKey = 'appl_YOUR_REVENUECAT_API_KEY'; // TODO: Replace with real key
  static const _googleApiKey = 'goog_YOUR_REVENUECAT_API_KEY'; // TODO: Replace with real key

  static const entitlementId = 'premium';

  static bool _initialized = false;

  static Future<void> init() async {
    final key = Platform.isIOS ? _appleApiKey : _googleApiKey;
    // Skip initialization if API keys are not configured yet
    if (key.contains('YOUR_REVENUECAT')) return;

    await Purchases.setLogLevel(LogLevel.debug);
    await Purchases.configure(PurchasesConfiguration(key));
    _initialized = true;
  }

  static Future<void> login(String userId) async {
    if (!_initialized) return;
    await Purchases.logIn(userId);
  }

  static Future<void> logout() async {
    if (!_initialized) return;
    await Purchases.logOut();
  }

  static Future<bool> isPremium() async {
    if (!_initialized) return false;
    try {
      final customerInfo = await Purchases.getCustomerInfo();
      return customerInfo.entitlements.all[entitlementId]?.isActive ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<List<Package>> getOfferings() async {
    if (!_initialized) return [];
    try {
      final offerings = await Purchases.getOfferings();
      return offerings.current?.availablePackages ?? [];
    } catch (_) {
      return [];
    }
  }

  static Future<bool> purchasePackage(Package package) async {
    if (!_initialized) return false;
    try {
      final result = await Purchases.purchase(PurchaseParams.package(package));
      final customerInfo = result.customerInfo;
      return customerInfo.entitlements.all[entitlementId]?.isActive ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> restore() async {
    if (!_initialized) return false;
    try {
      final customerInfo = await Purchases.restorePurchases();
      return customerInfo.entitlements.all[entitlementId]?.isActive ?? false;
    } catch (_) {
      return false;
    }
  }
}
