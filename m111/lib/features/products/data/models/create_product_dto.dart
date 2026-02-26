import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_product_dto.freezed.dart';
part 'create_product_dto.g.dart';

@freezed
class CreateProductDto with _$CreateProductDto {
  const factory CreateProductDto({
    required String title,
    required double price,
    required String description,
    required String category,
    required String image,
  }) = _CreateProductDto;

  factory CreateProductDto.fromJson(Map<String, dynamic> json) =>
      _$CreateProductDtoFromJson(json);
}
