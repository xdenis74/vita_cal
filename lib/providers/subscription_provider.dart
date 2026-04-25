import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:vita_cal/providers/providers.dart';
import 'package:vita_cal/services/revenue_cat_service.dart';

class SubscriptionState {
  final bool isPremium;
  final int scansToday;
  final DateTime? scanResetDate;
  final DateTime? accountCreatedAt;
  final List<Package> packages;

  const SubscriptionState({
    this.isPremium = false,
    this.scansToday = 0,
    this.scanResetDate,
    this.accountCreatedAt,
    this.packages = const [],
  });

  /// First 7 days: 3 scans/day. After that: 1 scan/day. Premium: unlimited.
  int get maxFreeScans {
    if (isPremium) return -1;
    if (accountCreatedAt == null) return 3;
    final daysSinceCreation = DateTime.now()
        .toUtc()
        .difference(accountCreatedAt!)
        .inDays;
    return daysSinceCreation <= 7 ? 3 : 1;
  }

  bool get canScan => isPremium || scansToday < maxFreeScans;
  int get scansRemaining => isPremium ? -1 : maxFreeScans - scansToday;

  Package? get monthlyPackage =>
      packages.where((p) => p.packageType == PackageType.monthly).firstOrNull;

  SubscriptionState copyWith({
    bool? isPremium,
    int? scansToday,
    DateTime? scanResetDate,
    DateTime? accountCreatedAt,
    List<Package>? packages,
  }) {
    return SubscriptionState(
      isPremium: isPremium ?? this.isPremium,
      scansToday: scansToday ?? this.scansToday,
      scanResetDate: scanResetDate ?? this.scanResetDate,
      accountCreatedAt: accountCreatedAt ?? this.accountCreatedAt,
      packages: packages ?? this.packages,
    );
  }
}

class SubscriptionNotifier extends AsyncNotifier<SubscriptionState> {
  @override
  Future<SubscriptionState> build() async {
    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return const SubscriptionState();

    // Login to RevenueCat with the user's ID
    try {
      await RevenueCatService.login(userId);
    } catch (e) {
      if (kDebugMode) debugPrint('[SubscriptionProvider] RevenueCat login error: $e');
    }

    // Check premium status from RevenueCat
    final isPremium = await RevenueCatService.isPremium();

    // Fetch available packages
    final packages = await RevenueCatService.getOfferings();

    // Load scan count from Supabase
    int scansToday = 0;
    try {
      final response = await supabase
          .from('user_subscriptions')
          .select()
          .eq('user_id', userId)
          .maybeSingle();

      if (response == null) {
        final now = DateTime.now().toUtc();
        final today = DateTime.utc(now.year, now.month, now.day);
        await supabase.from('user_subscriptions').insert({
          'user_id': userId,
          'is_premium': isPremium,
          'scan_count': 0,
          'scan_date': today.toIso8601String(),
        });
      } else {
        final scanDate = DateTime.parse(response['scan_date'] as String);
        final now = DateTime.now().toUtc();
        final today = DateTime.utc(now.year, now.month, now.day);

        scansToday = (response['scan_count'] as num?)?.toInt() ?? 0;

        // Reset scan count if it's a new day
        if (scanDate.isBefore(today)) {
          scansToday = 0;
          await supabase
              .from('user_subscriptions')
              .update({
                'scan_count': 0,
                'scan_date': today.toIso8601String(),
                'is_premium': isPremium,
              })
              .eq('user_id', userId);
        } else {
          // Sync premium status to Supabase
          if ((response['is_premium'] as bool? ?? false) != isPremium) {
            await supabase
                .from('user_subscriptions')
                .update({'is_premium': isPremium})
                .eq('user_id', userId);
          }
        }
      }
    } catch (e) {
      if (kDebugMode) debugPrint('[SubscriptionProvider] Supabase sync error: $e');
    }

    // Get account creation date for free tier logic
    DateTime? accountCreatedAt;
    try {
      final createdAt = supabase.auth.currentUser?.createdAt;
      if (createdAt != null) {
        accountCreatedAt = DateTime.parse(createdAt);
      }
    } catch (_) {}

    return SubscriptionState(
      isPremium: isPremium,
      scansToday: scansToday,
      packages: packages,
      scanResetDate: DateTime.now().toUtc(),
      accountCreatedAt: accountCreatedAt,
    );
  }

  Future<void> incrementScanCount() async {
    final currentState = state.valueOrNull ?? const SubscriptionState();
    final supabase = ref.read(supabaseProvider);
    final userId = supabase.auth.currentUser?.id;
    if (userId == null) return;

    final newCount = currentState.scansToday + 1;
    final now = DateTime.now().toUtc();
    final today = DateTime.utc(now.year, now.month, now.day);

    try {
      await supabase
          .from('user_subscriptions')
          .update({
            'scan_count': newCount,
            'scan_date': today.toIso8601String(),
          })
          .eq('user_id', userId);
    } catch (e) {
      if (kDebugMode) debugPrint('[SubscriptionProvider] incrementScanCount error: $e');
    }

    state = AsyncData(currentState.copyWith(scansToday: newCount));
  }

  Future<bool> purchasePackage(Package package) async {
    final success = await RevenueCatService.purchasePackage(package);
    if (success) {
      final currentState = state.valueOrNull ?? const SubscriptionState();
      state = AsyncData(currentState.copyWith(isPremium: true));

      // Sync to Supabase
      final supabase = ref.read(supabaseProvider);
      final userId = supabase.auth.currentUser?.id;
      if (userId != null) {
        try {
          await supabase
              .from('user_subscriptions')
              .update({'is_premium': true})
              .eq('user_id', userId);
        } catch (e) {
          if (kDebugMode) debugPrint('[SubscriptionProvider] purchase Supabase sync error: $e');
        }
      }
    }
    return success;
  }

  Future<bool> restorePurchases() async {
    final success = await RevenueCatService.restore();
    if (success) {
      final currentState = state.valueOrNull ?? const SubscriptionState();
      state = AsyncData(currentState.copyWith(isPremium: true));

      // Sync to Supabase
      final supabase = ref.read(supabaseProvider);
      final userId = supabase.auth.currentUser?.id;
      if (userId != null) {
        try {
          await supabase
              .from('user_subscriptions')
              .update({'is_premium': true})
              .eq('user_id', userId);
        } catch (e) {
          if (kDebugMode) debugPrint('[SubscriptionProvider] restore Supabase sync error: $e');
        }
      }
    }
    return success;
  }
}

final subscriptionProvider =
    AsyncNotifierProvider<SubscriptionNotifier, SubscriptionState>(
      SubscriptionNotifier.new,
    );
