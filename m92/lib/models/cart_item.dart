import 'product.dart';

class CartItem {
  final int? id;
  final int productId;
  final int quantity;
  final DateTime addedAt;
  Product? product; // Will be populated via JOIN

  CartItem({
    this.id,
    required this.productId,
    required this.quantity,
    DateTime? addedAt,
    this.product,
  }) : addedAt = addedAt ?? DateTime.now();

  double get totalPrice {
    if (product == null) return 0.0;
    return product!.effectivePrice * quantity;
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'product_id': productId,
      'quantity': quantity,
      'added_at': addedAt.toIso8601String(),
    };
  }

  factory CartItem.fromMap(Map<String, dynamic> map) {
    return CartItem(
      id: map['id'] as int?,
      productId: map['product_id'] as int,
      quantity: map['quantity'] as int,
      addedAt: DateTime.parse(map['added_at'] as String),
    );
  }

  CartItem copyWith({
    int? id,
    int? productId,
    int? quantity,
    DateTime? addedAt,
    Product? product,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
      product: product ?? this.product,
    );
  }
}
