// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_product_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CreateProductDto _$CreateProductDtoFromJson(Map<String, dynamic> json) {
  return _CreateProductDto.fromJson(json);
}

/// @nodoc
mixin _$CreateProductDto {
  String get title => throw _privateConstructorUsedError;
  double get price => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  String get category => throw _privateConstructorUsedError;
  String get image => throw _privateConstructorUsedError;

  /// Serializes this CreateProductDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CreateProductDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CreateProductDtoCopyWith<CreateProductDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreateProductDtoCopyWith<$Res> {
  factory $CreateProductDtoCopyWith(
    CreateProductDto value,
    $Res Function(CreateProductDto) then,
  ) = _$CreateProductDtoCopyWithImpl<$Res, CreateProductDto>;
  @useResult
  $Res call({
    String title,
    double price,
    String description,
    String category,
    String image,
  });
}

/// @nodoc
class _$CreateProductDtoCopyWithImpl<$Res, $Val extends CreateProductDto>
    implements $CreateProductDtoCopyWith<$Res> {
  _$CreateProductDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CreateProductDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? price = null,
    Object? description = null,
    Object? category = null,
    Object? image = null,
  }) {
    return _then(
      _value.copyWith(
            title: null == title
                ? _value.title
                : title // ignore: cast_nullable_to_non_nullable
                      as String,
            price: null == price
                ? _value.price
                : price // ignore: cast_nullable_to_non_nullable
                      as double,
            description: null == description
                ? _value.description
                : description // ignore: cast_nullable_to_non_nullable
                      as String,
            category: null == category
                ? _value.category
                : category // ignore: cast_nullable_to_non_nullable
                      as String,
            image: null == image
                ? _value.image
                : image // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CreateProductDtoImplCopyWith<$Res>
    implements $CreateProductDtoCopyWith<$Res> {
  factory _$$CreateProductDtoImplCopyWith(
    _$CreateProductDtoImpl value,
    $Res Function(_$CreateProductDtoImpl) then,
  ) = __$$CreateProductDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String title,
    double price,
    String description,
    String category,
    String image,
  });
}

/// @nodoc
class __$$CreateProductDtoImplCopyWithImpl<$Res>
    extends _$CreateProductDtoCopyWithImpl<$Res, _$CreateProductDtoImpl>
    implements _$$CreateProductDtoImplCopyWith<$Res> {
  __$$CreateProductDtoImplCopyWithImpl(
    _$CreateProductDtoImpl _value,
    $Res Function(_$CreateProductDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CreateProductDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? title = null,
    Object? price = null,
    Object? description = null,
    Object? category = null,
    Object? image = null,
  }) {
    return _then(
      _$CreateProductDtoImpl(
        title: null == title
            ? _value.title
            : title // ignore: cast_nullable_to_non_nullable
                  as String,
        price: null == price
            ? _value.price
            : price // ignore: cast_nullable_to_non_nullable
                  as double,
        description: null == description
            ? _value.description
            : description // ignore: cast_nullable_to_non_nullable
                  as String,
        category: null == category
            ? _value.category
            : category // ignore: cast_nullable_to_non_nullable
                  as String,
        image: null == image
            ? _value.image
            : image // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CreateProductDtoImpl implements _CreateProductDto {
  const _$CreateProductDtoImpl({
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
  });

  factory _$CreateProductDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreateProductDtoImplFromJson(json);

  @override
  final String title;
  @override
  final double price;
  @override
  final String description;
  @override
  final String category;
  @override
  final String image;

  @override
  String toString() {
    return 'CreateProductDto(title: $title, price: $price, description: $description, category: $category, image: $image)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreateProductDtoImpl &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.price, price) || other.price == price) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.category, category) ||
                other.category == category) &&
            (identical(other.image, image) || other.image == image));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, title, price, description, category, image);

  /// Create a copy of CreateProductDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CreateProductDtoImplCopyWith<_$CreateProductDtoImpl> get copyWith =>
      __$$CreateProductDtoImplCopyWithImpl<_$CreateProductDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CreateProductDtoImplToJson(this);
  }
}

abstract class _CreateProductDto implements CreateProductDto {
  const factory _CreateProductDto({
    required final String title,
    required final double price,
    required final String description,
    required final String category,
    required final String image,
  }) = _$CreateProductDtoImpl;

  factory _CreateProductDto.fromJson(Map<String, dynamic> json) =
      _$CreateProductDtoImpl.fromJson;

  @override
  String get title;
  @override
  double get price;
  @override
  String get description;
  @override
  String get category;
  @override
  String get image;

  /// Create a copy of CreateProductDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CreateProductDtoImplCopyWith<_$CreateProductDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
