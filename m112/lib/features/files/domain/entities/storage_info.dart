import 'package:freezed_annotation/freezed_annotation.dart';

part 'storage_info.freezed.dart';

@freezed
class StorageInfo with _$StorageInfo {
  const factory StorageInfo({
    required int usedBytes,
    required int availableBytes,
    required int totalBytes,
  }) = _StorageInfo;
}
