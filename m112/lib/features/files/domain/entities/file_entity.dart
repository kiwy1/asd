import 'package:freezed_annotation/freezed_annotation.dart';

part 'file_entity.freezed.dart';

@freezed
class FileEntity with _$FileEntity {
  const factory FileEntity({
    required String id,
    required String name,
    required String url,
    required int size,
    required DateTime uploadedAt,
    String? mimeType,
    String? thumbnailUrl,
  }) = _FileEntity;
}
