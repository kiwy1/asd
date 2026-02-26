class Product {
  final int? id;
  final String name;
  final String description;
  final double price;
  final double? discountPrice;
  final int categoryId;
  final String imageUrl;
  final int stockQuantity;
  final double rating;
  final int reviewCount;
  final bool isFeatured;

  Product({
    this.id,
    required this.name,
    required this.description,
    required this.price,
    this.discountPrice,
    required this.categoryId,
    required this.imageUrl,
    required this.stockQuantity,
    this.rating = 0.0,
    this.reviewCount = 0,
    this.isFeatured = false,
  });

  double get effectivePrice => discountPrice ?? price;
  
  bool get hasDiscount => discountPrice != null && discountPrice! < price;
  
  int get discountPercentage {
    if (!hasDiscount) return 0;
    return (((price - discountPrice!) / price) * 100).round();
  }

  bool get inStock => stockQuantity > 0;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'discount_price': discountPrice,
      'category_id': categoryId,
      'image_url': imageUrl,
      'stock_quantity': stockQuantity,
      'rating': rating,
      'review_count': reviewCount,
      'is_featured': isFeatured ? 1 : 0,
    };
  }

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'] as int?,
      name: map['name'] as String,
      description: map['description'] as String,
      price: (map['price'] as num).toDouble(),
      discountPrice: map['discount_price'] != null 
          ? (map['discount_price'] as num).toDouble() 
          : null,
      categoryId: map['category_id'] as int,
      imageUrl: map['image_url'] as String,
      stockQuantity: map['stock_quantity'] as int,
      rating: (map['rating'] as num).toDouble(),
      reviewCount: map['review_count'] as int,
      isFeatured: (map['is_featured'] as int) == 1,
    );
  }

  Product copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    double? discountPrice,
    int? categoryId,
    String? imageUrl,
    int? stockQuantity,
    double? rating,
    int? reviewCount,
    bool? isFeatured,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      discountPrice: discountPrice ?? this.discountPrice,
      categoryId: categoryId ?? this.categoryId,
      imageUrl: imageUrl ?? this.imageUrl,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isFeatured: isFeatured ?? this.isFeatured,
    );
  }
}
