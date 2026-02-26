// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'download_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$DownloadTask {
  String get id => throw _privateConstructorUsedError;
  String get fileId => throw _privateConstructorUsedError;
  String get fileName => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;
  int get totalBytes => throw _privateConstructorUsedError;
  int get receivedBytes => throw _privateConstructorUsedError;
  DownloadStatus get status => throw _privateConstructorUsedError;
  String? get localPath => throw _privateConstructorUsedError;
  String? get errorMessage => throw _privateConstructorUsedError;

  /// Create a copy of DownloadTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DownloadTaskCopyWith<DownloadTask> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DownloadTaskCopyWith<$Res> {
  factory $DownloadTaskCopyWith(
    DownloadTask value,
    $Res Function(DownloadTask) then,
  ) = _$DownloadTaskCopyWithImpl<$Res, DownloadTask>;
  @useResult
  $Res call({
    String id,
    String fileId,
    String fileName,
    String url,
    int totalBytes,
    int receivedBytes,
    DownloadStatus status,
    String? localPath,
    String? errorMessage,
  });
}

/// @nodoc
class _$DownloadTaskCopyWithImpl<$Res, $Val extends DownloadTask>
    implements $DownloadTaskCopyWith<$Res> {
  _$DownloadTaskCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DownloadTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fileId = null,
    Object? fileName = null,
    Object? url = null,
    Object? totalBytes = null,
    Object? receivedBytes = null,
    Object? status = null,
    Object? localPath = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as String,
            fileId: null == fileId
                ? _value.fileId
                : fileId // ignore: cast_nullable_to_non_nullable
                      as String,
            fileName: null == fileName
                ? _value.fileName
                : fileName // ignore: cast_nullable_to_non_nullable
                      as String,
            url: null == url
                ? _value.url
                : url // ignore: cast_nullable_to_non_nullable
                      as String,
            totalBytes: null == totalBytes
                ? _value.totalBytes
                : totalBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            receivedBytes: null == receivedBytes
                ? _value.receivedBytes
                : receivedBytes // ignore: cast_nullable_to_non_nullable
                      as int,
            status: null == status
                ? _value.status
                : status // ignore: cast_nullable_to_non_nullable
                      as DownloadStatus,
            localPath: freezed == localPath
                ? _value.localPath
                : localPath // ignore: cast_nullable_to_non_nullable
                      as String?,
            errorMessage: freezed == errorMessage
                ? _value.errorMessage
                : errorMessage // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DownloadTaskImplCopyWith<$Res>
    implements $DownloadTaskCopyWith<$Res> {
  factory _$$DownloadTaskImplCopyWith(
    _$DownloadTaskImpl value,
    $Res Function(_$DownloadTaskImpl) then,
  ) = __$$DownloadTaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String fileId,
    String fileName,
    String url,
    int totalBytes,
    int receivedBytes,
    DownloadStatus status,
    String? localPath,
    String? errorMessage,
  });
}

/// @nodoc
class __$$DownloadTaskImplCopyWithImpl<$Res>
    extends _$DownloadTaskCopyWithImpl<$Res, _$DownloadTaskImpl>
    implements _$$DownloadTaskImplCopyWith<$Res> {
  __$$DownloadTaskImplCopyWithImpl(
    _$DownloadTaskImpl _value,
    $Res Function(_$DownloadTaskImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DownloadTask
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? fileId = null,
    Object? fileName = null,
    Object? url = null,
    Object? totalBytes = null,
    Object? receivedBytes = null,
    Object? status = null,
    Object? localPath = freezed,
    Object? errorMessage = freezed,
  }) {
    return _then(
      _$DownloadTaskImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String,
        fileId: null == fileId
            ? _value.fileId
            : fileId // ignore: cast_nullable_to_non_nullable
                  as String,
        fileName: null == fileName
            ? _value.fileName
            : fileName // ignore: cast_nullable_to_non_nullable
                  as String,
        url: null == url
            ? _value.url
            : url // ignore: cast_nullable_to_non_nullable
                  as String,
        totalBytes: null == totalBytes
            ? _value.totalBytes
            : totalBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        receivedBytes: null == receivedBytes
            ? _value.receivedBytes
            : receivedBytes // ignore: cast_nullable_to_non_nullable
                  as int,
        status: null == status
            ? _value.status
            : status // ignore: cast_nullable_to_non_nullable
                  as DownloadStatus,
        localPath: freezed == localPath
            ? _value.localPath
            : localPath // ignore: cast_nullable_to_non_nullable
                  as String?,
        errorMessage: freezed == errorMessage
            ? _value.errorMessage
            : errorMessage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc

class _$DownloadTaskImpl implements _DownloadTask {
  const _$DownloadTaskImpl({
    required this.id,
    required this.fileId,
    required this.fileName,
    required this.url,
    required this.totalBytes,
    this.receivedBytes = 0,
    this.status = DownloadStatus.queued,
    this.localPath,
    this.errorMessage,
  });

  @override
  final String id;
  @override
  final String fileId;
  @override
  final String fileName;
  @override
  final String url;
  @override
  final int totalBytes;
  @override
  @JsonKey()
  final int receivedBytes;
  @override
  @JsonKey()
  final DownloadStatus status;
  @override
  final String? localPath;
  @override
  final String? errorMessage;

  @override
  String toString() {
    return 'DownloadTask(id: $id, fileId: $fileId, fileName: $fileName, url: $url, totalBytes: $totalBytes, receivedBytes: $receivedBytes, status: $status, localPath: $localPath, errorMessage: $errorMessage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DownloadTaskImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.fileId, fileId) || other.fileId == fileId) &&
            (identical(other.fileName, fileName) ||
                other.fileName == fileName) &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.totalBytes, totalBytes) ||
                other.totalBytes == totalBytes) &&
            (identical(other.receivedBytes, receivedBytes) ||
                other.receivedBytes == receivedBytes) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.localPath, localPath) ||
                other.localPath == localPath) &&
            (identical(other.errorMessage, errorMessage) ||
                other.errorMessage == errorMessage));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    fileId,
    fileName,
    url,
    totalBytes,
    receivedBytes,
    status,
    localPath,
    errorMessage,
  );

  /// Create a copy of DownloadTask
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DownloadTaskImplCopyWith<_$DownloadTaskImpl> get copyWith =>
      __$$DownloadTaskImplCopyWithImpl<_$DownloadTaskImpl>(this, _$identity);
}

abstract class _DownloadTask implements DownloadTask {
  const factory _DownloadTask({
    required final String id,
    required final String fileId,
    required final String fileName,
    required final String url,
    required final int totalBytes,
    final int receivedBytes,
    final DownloadStatus status,
    final String? localPath,
    final String? errorMessage,
  }) = _$DownloadTaskImpl;

  @override
  String get id;
  @override
  String get fileId;
  @override
  String get fileName;
  @override
  String get url;
  @override
  int get totalBytes;
  @override
  int get receivedBytes;
  @override
  DownloadStatus get status;
  @override
  String? get localPath;
  @override
  String? get errorMessage;

  /// Create a copy of DownloadTask
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DownloadTaskImplCopyWith<_$DownloadTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
