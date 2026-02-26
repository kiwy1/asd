// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreateProductDtoImpl _$$CreateProductDtoImplFromJson(
  Map<String, dynamic> json,
) => _$CreateProductDtoImpl(
  title: json['title'] as String,
  price: (json['price'] as num).toDouble(),
  description: json['description'] as String,
  category: json['category'] as String,
  image: json['image'] as String,
);

Map<String, dynamic> _$$CreateProductDtoImplToJson(
  _$CreateProductDtoImpl instance,
) => <String, dynamic>{
  'title': instance.title,
  'price': instance.price,
  'description': instance.description,
  'category': instance.category,
  'image': instance.image,
};
