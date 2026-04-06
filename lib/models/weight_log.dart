class WeightLog {
  final String id;
  final String userId;
  final double weight;
  final DateTime loggedAt;

  const WeightLog({
    required this.id,
    required this.userId,
    required this.weight,
    required this.loggedAt,
  });

  factory WeightLog.fromJson(Map<String, dynamic> json) {
    return WeightLog(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      weight: (json['weight'] as num).toDouble(),
      loggedAt: DateTime.parse(json['logged_at'] as String),
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'weight': weight,
        'logged_at': loggedAt.toIso8601String(),
      };
}
