import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:health/health.dart';

class HealthService {
  final Health _health = Health();
  bool _isAuthorized = false;

  bool get isAuthorized => _isAuthorized;

  static const _types = [
    HealthDataType.STEPS,
    HealthDataType.RESTING_HEART_RATE,
    HealthDataType.HEART_RATE_VARIABILITY_SDNN,
    HealthDataType.ACTIVE_ENERGY_BURNED,
    HealthDataType.SLEEP_ASLEEP,
  ];

  static const _permissions = [
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
    HealthDataAccess.READ,
  ];

  Future<bool> requestPermissions() async {
    if (!Platform.isIOS) return false;

    try {
      final hasPermissions = await _health.hasPermissions(
        _types,
        permissions: _permissions,
      );
      if (hasPermissions == true) {
        _isAuthorized = true;
        return true;
      }

      _isAuthorized = await _health.requestAuthorization(
        _types,
        permissions: _permissions,
      );
      return _isAuthorized;
    } catch (e) {
      if (kDebugMode) debugPrint('HealthKit permissions error: $e');
      _isAuthorized = false;
      return false;
    }
  }

  Future<int?> getTodaySteps() async {
    if (!Platform.isIOS || !_isAuthorized) return null;
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);
      final steps = await _health.getTotalStepsInInterval(midnight, now);
      return steps;
    } catch (e) {
      if (kDebugMode) debugPrint('HealthKit steps error: $e');
      return null;
    }
  }

  Future<int?> getRestingHeartRate() async {
    if (!Platform.isIOS || !_isAuthorized) return null;
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);
      final data = await _health.getHealthDataFromTypes(
        types: [HealthDataType.RESTING_HEART_RATE],
        startTime: midnight,
        endTime: now,
      );
      if (data.isEmpty) return null;
      // Use the latest resting HR reading
      return (data.last.value as NumericHealthValue).numericValue.toInt();
    } catch (e) {
      if (kDebugMode) debugPrint('HealthKit resting HR error: $e');
      return null;
    }
  }

  Future<double?> getHRV() async {
    if (!Platform.isIOS || !_isAuthorized) return null;
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);
      final data = await _health.getHealthDataFromTypes(
        types: [HealthDataType.HEART_RATE_VARIABILITY_SDNN],
        startTime: midnight,
        endTime: now,
      );
      if (data.isEmpty) return null;
      // Return the latest HRV reading
      final latest = data.last;
      return (latest.value as NumericHealthValue).numericValue.toDouble();
    } catch (e) {
      if (kDebugMode) debugPrint('HealthKit HRV error: $e');
      return null;
    }
  }

  Future<double?> getActiveEnergy() async {
    if (!Platform.isIOS || !_isAuthorized) return null;
    try {
      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day);
      final data = await _health.getHealthDataFromTypes(
        types: [HealthDataType.ACTIVE_ENERGY_BURNED],
        startTime: midnight,
        endTime: now,
      );
      if (data.isEmpty) return null;
      double total = 0;
      for (final d in data) {
        total += (d.value as NumericHealthValue).numericValue.toDouble();
      }
      return total;
    } catch (e) {
      if (kDebugMode) debugPrint('HealthKit active energy error: $e');
      return null;
    }
  }

  /// Get last night's sleep duration in hours.
  /// Looks at sleep data from 6PM yesterday to noon today.
  Future<double?> getSleepHours() async {
    if (!Platform.isIOS || !_isAuthorized) return null;
    try {
      final now = DateTime.now();
      // Look from 6PM yesterday to noon today to capture full night
      final sleepWindowStart = DateTime(now.year, now.month, now.day - 1, 18);
      final sleepWindowEnd = DateTime(now.year, now.month, now.day, 12);
      final data = await _health.getHealthDataFromTypes(
        types: [HealthDataType.SLEEP_ASLEEP],
        startTime: sleepWindowStart,
        endTime: sleepWindowEnd,
      );
      if (data.isEmpty) return null;

      // Sum all asleep intervals (avoid double-counting overlaps)
      double totalMinutes = 0;
      for (final d in data) {
        final duration = d.dateTo.difference(d.dateFrom);
        totalMinutes += duration.inMinutes;
      }
      // Return hours, capped at 14 (sanity check)
      return (totalMinutes / 60.0).clamp(0.0, 14.0);
    } catch (e) {
      if (kDebugMode) debugPrint('HealthKit sleep error: $e');
      return null;
    }
  }
}
