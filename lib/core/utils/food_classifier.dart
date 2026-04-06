import 'dart:ui' show Color;

enum FoodCategory { antiAging, neutral, ultraProcessed }

class FoodClassification {
  final FoodCategory category;
  final String label;
  final String emoji;
  final Color color;
  final Color backgroundColor;
  final double longevityPoints;
  final String explanation;

  const FoodClassification({
    required this.category,
    required this.label,
    required this.emoji,
    required this.color,
    required this.backgroundColor,
    required this.longevityPoints,
    required this.explanation,
  });
}

class FoodClassifier {
  // ANTI-AGING foods (80+ items, multilingual keywords)
  static const Set<String> _antiAgingKeywords = {
    // Fish
    'somon', 'salmon', 'lachs', '연어', 'サーモン', 'sardine', 'sardines',
    'sardina',
    'macrou', 'mackerel', 'makrele', '고등어', 'hering', 'herring', 'ton',
    'tuna',
    'păstrăv', 'trout', 'forelle',
    // Berries
    'afine', 'blueberry', 'blueberries', 'heidelbeeren', '블루베리',
    'mure', 'blackberry', 'blackberries', 'brombeeren',
    'căpșuni', 'capsuni', 'strawberry', 'strawberries', 'erdbeeren', '딸기',
    'zmeură', 'raspberry', 'raspberries', 'himbeeren',
    'coacăze', 'currant', 'acai',
    // Greens
    'spanac', 'spinach', 'spinat', '시금치', 'ほうれん草',
    'kale', 'rucola', 'arugula', 'mangold', 'chard', 'pak choi', 'bok choy',
    // Cruciferous
    'broccoli', 'brokkoli', '브로콜리', 'conopidă', 'cauliflower',
    'blumenkohl',
    'varză', 'cabbage', 'kohl', 'brussels', 'bruxelles',
    // Nuts & Seeds
    'nuci', 'walnut', 'walnuts', 'walnüsse', '호두',
    'migdale', 'almond', 'almonds', 'mandeln', '아몬드',
    'caju', 'cashew', 'semințe chia', 'chia seeds', 'chiasamen',
    'semințe in', 'flax', 'leinsamen', 'cânepă', 'hemp',
    // Healthy oils
    'ulei de măsline', 'olive oil', 'olivenöl', '올리브 오일',
    'ulei de avocado', 'avocado oil',
    // Superfoods
    'avocado', 'アボカド', '아보카도',
    'roșii', 'rosii', 'tomato', 'tomatoes', 'tomate', 'トマト', '토마토',
    'morcovi', 'carrot', 'carrots', 'karotte', '당근',
    'ardei roșu', 'red pepper', 'paprika',
    'sfeclă', 'beetroot', 'rote bete',
    // Spices
    'turmeric', 'kurkuma', '강황', 'ghimbir', 'ginger', 'ingwer', '생강',
    'scorțișoară', 'cinnamon', 'zimt', '시나몬',
    'usturoi', 'garlic', 'knoblauch', '마늘', 'にんにく',
    // Drinks
    'ceai verde', 'green tea', 'grüner tee', '녹차', '緑茶',
    'ceai negru', 'black tea',
    // Fermented
    'iaurt natural', 'natural yogurt', 'naturjoghurt',
    'kefir', 'kombucha', 'kimchi', '김치', 'miso', '味噌',
    // Other
    'ciocolată neagră', 'dark chocolate', 'dunkle schokolade', '다크 초콜릿',
    'granate', 'rodii', 'pomegranate', 'granatapfel',
    'kiwi', 'citrice', 'citrus',
    'linte', 'lentil', 'lentils', 'linsen', '렌틸',
    'năut', 'chickpea', 'chickpeas', 'kichererbsen',
    'fasole neagră', 'black bean', 'schwarze bohnen',
    'edamame', '枝豆',
    'quinoa', 'キノア', '퀴노아',
    'ovăz', 'oats', 'oatmeal', 'haferflocken', '오트밀',
    'orez brun', 'brown rice', 'brauner reis', '현미',
    'hrișcă', 'buckwheat', 'buchweizen',
  };

  // ULTRA-PROCESSED foods (70+ items)
  static const Set<String> _ultraProcessedKeywords = {
    // Fast food
    'burger', 'hamburger', 'cheeseburger', '버거', 'ハンバーガー',
    'pizza congelată', 'frozen pizza', 'tiefkühlpizza',
    'hot dog', 'hotdog', '핫도그',
    'nuggets', 'chicken nuggets', 'ナゲット',
    'french fries', 'cartofi prăjiți', 'pommes', 'フライドポテト', '감자튀김',
    // Processed meats
    'salam', 'salami', 'サラミ', '살라미',
    'cârnați', 'sausage', 'wurst', 'ソーセージ', '소시지',
    'șuncă procesată', 'processed ham', 'parizer', 'bologna',
    'bacon', 'ベーコン', '베이컨',
    // Snacks
    'chips', 'crisps', 'チップス', '칩스', 'kartoffelchips',
    'biscuiți', 'biscuits', 'cookies', 'kekse', 'クッキー', '쿠키',
    'crackers', 'クラッカー',
    // Sweets
    'bomboane', 'candy', 'bonbons', 'キャンディー', '사탕',
    'gummy', 'gumă', 'gummy bears',
    // Drinks
    'cola', 'コーラ', '콜라', 'pepsi', 'fanta', 'sprite',
    'suc artificial', 'artificial juice', 'energy drink', 'monster',
    'red bull',
    // Instant
    'ramen instant', 'instant noodles', 'instant ramen', 'インスタントラーメン',
    '라면',
    'supă praf', 'instant soup', 'tütensuppe',
    // Cereals
    'cereale zaharate', 'sugary cereal', 'frosted flakes', 'froot loops',
    // Other
    'margarină', 'margarine', 'マーガリン',
    'ciocolată cu lapte', 'milk chocolate', 'vollmilchschokolade',
    'înghetată', 'ice cream', 'eis', 'アイスクリーム', '아이스크림',
    'croissant', 'クロワッサン', '크루아상',
    'donut', 'doughnut', 'ドーナツ', '도넛',
    'waffle', 'ワッフル', '와플',
  };

  /// Classify a food item by name
  static FoodClassification classify(String foodName) {
    final lower = foodName.toLowerCase().trim();

    // Check anti-aging first (priority)
    for (final keyword in _antiAgingKeywords) {
      if (lower.contains(keyword.toLowerCase())) {
        return FoodClassification(
          category: FoodCategory.antiAging,
          label: 'Anti-aging',
          emoji: '',
          color: const Color(0xFF34C759),
          backgroundColor: const Color(0xFF34C759).withValues(alpha: 0.15),
          longevityPoints: 2.0,
          explanation: _getAntiAgingExplanation(lower),
        );
      }
    }

    // Check ultra-processed
    for (final keyword in _ultraProcessedKeywords) {
      if (lower.contains(keyword.toLowerCase())) {
        return FoodClassification(
          category: FoodCategory.ultraProcessed,
          label: 'Procesată',
          emoji: '',
          color: const Color(0xFFFF3B30),
          backgroundColor: const Color(0xFFFF3B30).withValues(alpha: 0.15),
          longevityPoints: -1.5,
          explanation: _getUltraProcessedExplanation(lower),
        );
      }
    }

    // Default: neutral
    return FoodClassification(
      category: FoodCategory.neutral,
      label: 'Neutru',
      emoji: '',
      color: const Color(0xFFFF9500),
      backgroundColor: const Color(0xFFFF9500).withValues(alpha: 0.15),
      longevityPoints: 0.0,
      explanation: 'Această masă e ok nutritiv dar neutră pentru longevitate.',
    );
  }

  /// Classify an entire meal (list of food items)
  static FoodClassification classifyMeal(List<String> foodNames) {
    if (foodNames.isEmpty) return classify('');

    int antiAgingCount = 0;
    int processedCount = 0;
    double totalPoints = 0;

    for (final name in foodNames) {
      final classification = classify(name);
      totalPoints += classification.longevityPoints;
      if (classification.category == FoodCategory.antiAging) antiAgingCount++;
      if (classification.category == FoodCategory.ultraProcessed) {
        processedCount++;
      }
    }

    if (antiAgingCount > processedCount) {
      return FoodClassification(
        category: FoodCategory.antiAging,
        label: 'Anti-aging',
        emoji: '',
        color: const Color(0xFF34C759),
        backgroundColor: const Color(0xFF34C759).withValues(alpha: 0.15),
        longevityPoints: totalPoints / foodNames.length,
        explanation:
            'Anti-aging \u00b7 $antiAgingCount ingrediente benefice detectate',
      );
    } else if (processedCount > 0 && processedCount >= antiAgingCount) {
      return FoodClassification(
        category: FoodCategory.ultraProcessed,
        label: 'Procesat\u0103',
        emoji: '',
        color: const Color(0xFFFF3B30),
        backgroundColor: const Color(0xFFFF3B30).withValues(alpha: 0.15),
        longevityPoints: totalPoints / foodNames.length,
        explanation: 'Ultra-procesat\u0103 \u00b7 Cu modera\u021bie',
      );
    }

    return FoodClassification(
      category: FoodCategory.neutral,
      label: 'Neutru',
      emoji: '',
      color: const Color(0xFFFF9500),
      backgroundColor: const Color(0xFFFF9500).withValues(alpha: 0.15),
      longevityPoints: totalPoints / foodNames.length,
      explanation: 'Masă neutră · Impact moderat longevitate',
    );
  }

  static String _getAntiAgingExplanation(String foodName) {
    if (foodName.contains('somon') || foodName.contains('salmon')) {
      return 'Somonul conține EPA și DHA (omega-3) care reduc inflamația cronică și susțin sănătatea cardiovasculară și cognitivă.';
    }
    if (foodName.contains('afine') || foodName.contains('blueberr')) {
      return 'Afinele sunt bogate în antocianine care protejează celulele de stresul oxidativ și susțin sănătatea creierului.';
    }
    if (foodName.contains('spanac') || foodName.contains('spinach')) {
      return 'Spanacul conține luteină, vitamina K și folat care susțin sănătatea oaselor și funcția cognitivă.';
    }
    if (foodName.contains('broccoli')) {
      return 'Broccoli conține sulforafan care activează mecanismele naturale de detoxifiere celulară.';
    }
    if (foodName.contains('nuci') || foodName.contains('walnut')) {
      return 'Nucile conțin omega-3, antioxidanți și polifenoli care susțin sănătatea cardiovasculară.';
    }
    if (foodName.contains('avocado')) {
      return 'Avocado conține grăsimi monoinsaturate și potasiu care susțin sănătatea inimii.';
    }
    if (foodName.contains('ceai verde') || foodName.contains('green tea')) {
      return 'Ceaiul verde conține EGCG și catechine cu proprietăți anti-inflamatoare puternice.';
    }
    return 'Acest aliment conține nutrienți benefici pentru longevitate și sănătate pe termen lung.';
  }

  static String _getUltraProcessedExplanation(String foodName) {
    if (foodName.contains('chips')) {
      return 'Chips-urile conțin acrilamidă formată la temperaturi înalte și grăsimi trans care accelerează aging-ul celular.';
    }
    if (foodName.contains('salam') ||
        foodName.contains('cârnați') ||
        foodName.contains('sausage')) {
      return 'Mezelurile conțin nitrați și conservanți asociați cu inflamație cronică. Moderația e cheia.';
    }
    if (foodName.contains('cola') ||
        foodName.contains('suc artificial') ||
        foodName.contains('energy')) {
      return 'Băuturile zaharate contribuie la rezistența la insulină și inflamație sistemică.';
    }
    return 'Alimentele ultra-procesate cresc markerii inflamatori. Nu sunt interzise, dar moderația e cheia longevității.';
  }
}
