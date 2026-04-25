import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/barcode_product.dart';
import 'local_database_service.dart';

class OpenFoodFactsService {
  static const _roUrl = 'https://ro.openfoodfacts.org/api/v2';
  static const _worldUrl = 'https://world.openfoodfacts.org/api/v2';
  static const _userAgent = 'CaloraAI/1.0 (Flutter; contact@caloraai.app)';

  /// Cascade lookup: Local cache → RO → World → null
  /// Returns the first result that has nutrition data.
  Future<BarcodeProduct?> getProduct(String barcode) async {
    // Step 0: Check local cache first (instant, works offline)
    final cached = await LocalDatabaseService.getCachedBarcodeProduct(barcode);
    if (cached != null) {
      try {
        final json = jsonDecode(cached) as Map<String, dynamic>;
        final product = BarcodeProduct.fromOpenFoodFacts(json);
        if (product.hasNutritionData) return product;
      } catch (_) {}
    }

    // Step 1: Try Romanian database first (better coverage for RO products)
    final roProduct = await _fetchProduct(_roUrl, barcode);
    if (roProduct != null && roProduct.hasNutritionData) {
      return roProduct;
    }

    // Step 2: Fallback to world database
    final worldProduct = await _fetchProduct(_worldUrl, barcode);
    if (worldProduct != null && worldProduct.hasNutritionData) {
      return worldProduct;
    }

    // Step 3: If RO found the product but without nutrition, return it anyway
    if (roProduct != null) return roProduct;
    if (worldProduct != null) return worldProduct;

    return null;
  }

  Future<BarcodeProduct?> _fetchProduct(String baseUrl, String barcode) async {
    try {
      final url = Uri.parse('$baseUrl/product/$barcode.json');

      final response = await http
          .get(url, headers: {'User-Agent': _userAgent})
          .timeout(const Duration(seconds: 8));

      if (response.statusCode != 200) return null;

      final json = jsonDecode(response.body) as Map<String, dynamic>;

      if (json['status'] != 1) return null;

      // Cache for offline use
      LocalDatabaseService.cacheBarcodeProduct(barcode, response.body);

      return BarcodeProduct.fromOpenFoodFacts(json);
    } catch (e) {
      if (kDebugMode) debugPrint('[OpenFoodFactsService] fetch error: $e');
      return null;
    }
  }
}
