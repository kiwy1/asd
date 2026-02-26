// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storage_info.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$StorageInfo {
  int get usedBytes => throw _privateConstructorUsedError;
  int get availableBytes => throw _privateConstructorUsedError;
  int get totalBytes => throw _privateConstructorUsedError;

  /// Create a copy of StorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StorageInfoCopyWith<StorageInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StorageInfoCopyWith<$Res> {
  factory $StorageInfoCopyWith(
    StorageInfo value,
    $Res Function(StorageInfo) then,
  ) = _$StorageInfoCopyWithImpl<$Res, StorageInfo>;
  @useResult
  $Res call({int usedBytes, int availableBytes, int totalBytes});
}

/// @nodoc
class _$StorageInfoCopyWithImpl<$Res, $Val extends StorageInfo>
    implements $StorageInfoCopyWith<$Res> {
  _$StorageInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? usedBytes = null,
    Object? availableBytes = null,
    Object? totalBytes = null,
  }) {
    return _then(
      _value.copyWith(
            usedBytes: null == usedBytes
                ? _value.usedBytes
                : usedBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            availableBytes: null == availableBytes
                ? _value.availableBytes
                : availableBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            totalBytes: null == totalBytes
                ? _value.totalBytes
                : totalBytes // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StorageInfoImplCopyWith<$Res>
    implements $StorageInfoCopyWith<$Res> {
  factory _$$StorageInfoImplCopyWith(
    _$StorageInfoImpl value,
    $Res Function(_$StorageInfoImpl) then,
  ) = __$$StorageInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int usedBytes, int availableBytes, int totalBytes});
}

/// @nodoc
class __$$StorageInfoImplCopyWithImpl<$Res>
    extends _$StorageInfoCopyWithImpl<$Res, _$StorageInfoImpl>
    implements _$$StorageInfoImplCopyWith<$Res> {
  __$$StorageInfoImplCopyWithImpl(
    _$StorageInfoImpl _value,
    $Res Function(_$StorageInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? usedBytes = null,
    Object? availableBytes = null,
    Object? totalBytes = null,
  }) {
    return _then(
      _$StorageInfoImpl(
        usedBytes: null == usedBytes
            ? _value.usedBytes
            : usedBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        availableBytes: null == availableBytes
            ? _value.availableBytes
            : availableBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        totalBytes: null == totalBytes
            ? _value.totalBytes
            : totalBytes // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$StorageInfoImpl implements _StorageInfo {
  const _$StorageInfoImpl({
    required this.usedBytes,
    required this.availableBytes,
    required this.totalBytes,
  });

  @override
  final int usedBytes;
  @override
  final int availableBytes;
  @override
  final int totalBytes;

  @override
  String toString() {
    return 'StorageInfo(usedBytes: $usedBytes, availableBytes: $availableBytes, totalBytes: $totalBytes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StorageInfoImpl &&
            (identical(other.usedBytes, usedBytes) ||
                other.usedBytes == usedBytes) &&
            (identical(other.availableBytes, availableBytes) ||
                other.availableBytes == availableBytes) &&
            (identical(other.totalBytes, totalBytes) ||
                other.totalBytes == totalBytes));
  }

  @override
  int get hashCode =>
      Object.hash(runtimeType, usedBytes, availableBytes, totalBytes);

  /// Create a copy of StorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StorageInfoImplCopyWith<_$StorageInfoImpl> get copyWith =>
      __$$StorageInfoImplCopyWithImpl<_$StorageInfoImpl>(this, _$identity);
}

abstract class _StorageInfo implements StorageInfo {
  const factory _StorageInfo({
    required final int usedBytes,
    required final int availableBytes,
    required final int totalBytes,
  }) = _$StorageInfoImpl;

  @override
  int get usedBytes;
  @override
  int get availableBytes;
  @override
  int get totalBytes;

  /// Create a copy of StorageInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StorageInfoImplCopyWith<_$StorageInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
