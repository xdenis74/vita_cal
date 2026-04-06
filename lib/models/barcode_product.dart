class BarcodeProduct {
  final String barcode;
  final String name;
  final String? brand;
  final String? imageUrl;
  final String? quantity;
  final int caloriesPer100g;
  final double proteinPer100g;
  final double carbsPer100g;
  final double fatPer100g;
  final String? servingSize;
  final int? caloriesPerServing;

  const BarcodeProduct({
    required this.barcode,
    required this.name,
    this.brand,
    this.imageUrl,
    this.quantity,
    required this.caloriesPer100g,
    required this.proteinPer100g,
    required this.carbsPer100g,
    required this.fatPer100g,
    this.servingSize,
    this.caloriesPerServing,
  });

  factory BarcodeProduct.fromOpenFoodFacts(Map<String, dynamic> json) {
    final product = json['product'] as Map<String, dynamic>? ?? {};
    final nutriments = product['nutriments'] as Map<String, dynamic>? ?? {};

    return BarcodeProduct(
      barcode: product['code'] as String? ?? json['code'] as String? ?? '',
      name: product['product_name'] as String? ?? 'Unknown product',
      brand: product['brands'] as String?,
      imageUrl: product['image_front_url'] as String?,
      quantity: product['quantity'] as String?,
      caloriesPer100g:
          (nutriments['energy-kcal_100g'] as num?)?.toInt() ?? 0,
      proteinPer100g:
          (nutriments['proteins_100g'] as num?)?.toDouble() ?? 0,
      carbsPer100g:
          (nutriments['carbohydrates_100g'] as num?)?.toDouble() ?? 0,
      fatPer100g: (nutriments['fat_100g'] as num?)?.toDouble() ?? 0,
      servingSize: product['serving_size'] as String?,
      caloriesPerServing:
          (nutriments['energy-kcal_serving'] as num?)?.toInt(),
    );
  }

  bool get hasNutritionData => caloriesPer100g > 0;
}
