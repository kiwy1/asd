class Favorite {
  final int productId;
  final DateTime addedAt;

  Favorite({
    required this.productId,
    DateTime? addedAt,
  }) : addedAt = addedAt ?? DateTime.now();

  Map<String, dynamic> toMap() {
    return {
      'product_id': productId,
      'added_at': addedAt.toIso8601String(),
    };
  }

  factory Favorite.fromMap(Map<String, dynamic> map) {
    return Favorite(
      productId: map['product_id'] as int,
      addedAt: DateTime.parse(map['added_at'] as String),
    );
  }
}
