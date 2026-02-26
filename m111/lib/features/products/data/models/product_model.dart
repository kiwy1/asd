import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m111/features/products/domain/entities/product.dart';
import 'package:m111/features/products/domain/entities/product_rating.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const ProductModel._();

  const factory ProductModel({
    required int id,
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
    ProductRatingModel? rating,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Product toEntity() => Product(
        id: id,
        title: title,
        price: price,
        description: description,
        category: category,
        image: image,
        rating: rating?.toEntity(),
      );
}

@freezed
class ProductRatingModel with _$ProductRatingModel {
  const ProductRatingModel._();

  const factory ProductRatingModel({
    required double rate,
    required int count,
  }) = _ProductRatingModel;

  factory ProductRatingModel.fromJson(Map<String, dynamic> json) =>
      _$ProductRatingModelFromJson(json);

  ProductRating toEntity() => ProductRating(rate: rate, count: count);
}
