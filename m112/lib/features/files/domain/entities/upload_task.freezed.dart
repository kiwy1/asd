// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$UploadTask {
  String get id => throw _privateConstructorUsedError;
  String get filePath => throw _privateConstructorUsedError;
  String get fileName => throw _privateConstructorUsedError;
  int get totalBytes => throw _privateConstructorUsedError;
  int get sentBytes => throw _privateConstructorUsedError;
  UploadStatus get status => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;
  String? get uploadedFileId => throw _privateConstructorUsedError;

  /// Create a copy of UploadTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UploadTaskCopyWith<UploadTask> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UploadTaskCopyWith<$Res> {
  factory $UploadTaskCopyWith(
    UploadTask value,
    $Res Function(UploadTask) then,
  ) = _$UploadTaskCopyWithImpl<$Res, UploadTask>;
  @useResult
  $Res call({
    String id,
    String filePath,
    String fileName,
    int totalBytes,
    int sentBytes,
    UploadStatus status,
    String? errorMessage,
    String? uploadedFileId,
  });
}

/// @nodoc
class _$UploadTaskCopyWithImpl<$Res, $Val extends UploadTask>
    implements $UploadTaskCopyWith<$Res> {
  _$UploadTaskCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UploadTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filePath = null,
    Object? fileName = null,
    Object? totalBytes = null,
    Object? sentBytes = null,
    Object? status = null,
    Object? errorMessage = freezed,
    Object? uploadedFileId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            filePath: null == filePath
                ? _value.filePath
                : filePath // ignore: cast_nullable_to_non_nullable
                      as String,
            fileName: null == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String,
            totalBytes: null == totalBytes
                ? _value.totalBytes
                : totalBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            sentBytes: null == sentBytes
                ? _value.sentBytes
                : sentBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as UploadStatus,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
            uploadedFileId: freezed == uploadedFileId
                ? _value.uploadedFileId
                : uploadedFileId // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UploadTaskImplCopyWith<$Res>
    implements $UploadTaskCopyWith<$Res> {
  factory _$$UploadTaskImplCopyWith(
    _$UploadTaskImpl value,
    $Res Function(_$UploadTaskImpl) then,
  ) = __$$UploadTaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String filePath,
    String fileName,
    int totalBytes,
    int sentBytes,
    UploadStatus status,
    String? errorMessage,
    String? uploadedFileId,
  });
}

/// @nodoc
class __$$UploadTaskImplCopyWithImpl<$Res>
    extends _$UploadTaskCopyWithImpl<$Res, _$UploadTaskImpl>
    implements _$$UploadTaskImplCopyWith<$Res> {
  __$$UploadTaskImplCopyWithImpl(
    _$UploadTaskImpl _value,
    $Res Function(_$UploadTaskImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UploadTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? filePath = null,
    Object? fileName = null,
    Object? totalBytes = null,
    Object? sentBytes = null,
    Object? status = null,
    Object? errorMessage = freezed,
    Object? uploadedFileId = freezed,
  }) {
    return _then(
      _$UploadTaskImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        filePath: null == filePath
            ? _value.filePath
            : filePath // ignore: cast_nullable_to_non_nullable
                  as String,
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        totalBytes: null == totalBytes
            ? _value.totalBytes
            : totalBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        sentBytes: null == sentBytes
            ? _value.sentBytes
            : sentBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as UploadStatus,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
        uploadedFileId: freezed == uploadedFileId
            ? _value.uploadedFileId
            : uploadedFileId // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$UploadTaskImpl implements _UploadTask {
  const _$UploadTaskImpl({
    required this.id,
    required this.filePath,
    required this.fileName,
    required this.totalBytes,
    this.sentBytes = 0,
    this.status = UploadStatus.pending,
    this.errorMessage,
    this.uploadedFileId,
  });

  @override
  final String id;
  @override
  final String filePath;
  @override
  final String fileName;
  @override
  final int totalBytes;
  @override
  @JsonKey()
  final int sentBytes;
  @override
  @JsonKey()
  final UploadStatus status;
  @override
  final String? errorMessage;
  @override
  final String? uploadedFileId;

  @override
  String toString() {
    return 'UploadTask(id: $id, filePath: $filePath, fileName: $fileName, totalBytes: $totalBytes, sentBytes: $sentBytes, status: $status, errorMessage: $errorMessage, uploadedFileId: $uploadedFileId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UploadTaskImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.filePath, filePath) ||
                other.filePath == filePath) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.totalBytes, totalBytes) ||
                other.totalBytes == totalBytes) &&
            (identical(other.sentBytes, sentBytes) ||
                other.sentBytes == sentBytes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage) &&
            (identical(other.uploadedFileId, uploadedFileId) ||
                other.uploadedFileId == uploadedFileId));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    filePath,
    fileName,
    totalBytes,
    sentBytes,
    status,
    errorMessage,
    uploadedFileId,
  );

  /// Create a copy of UploadTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UploadTaskImplCopyWith<_$UploadTaskImpl> get copyWith =>
      __$$UploadTaskImplCopyWithImpl<_$UploadTaskImpl>(this, _$identity);
}

abstract class _UploadTask implements UploadTask {
  const factory _UploadTask({
    required final String id,
    required final String filePath,
    required final String fileName,
    required final int totalBytes,
    final int sentBytes,
    final UploadStatus status,
    final String? errorMessage,
    final String? uploadedFileId,
  }) = _$UploadTaskImpl;

  @override
  String get id;
  @override
  String get filePath;
  @override
  String get fileName;
  @override
  int get totalBytes;
  @override
  int get sentBytes;
  @override
  UploadStatus get status;
  @override
  String? get errorMessage;
  @override
  String? get uploadedFileId;

  /// Create a copy of UploadTask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UploadTaskImplCopyWith<_$UploadTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
