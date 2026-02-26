import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m111/features/products/domain/entities/product_rating.dart';

part 'product.freezed.dart';

@freezed
class Product with _$Product {
  const factory Product({
    required int id,
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
    ProductRating? rating,
  }) = _Product;
}
