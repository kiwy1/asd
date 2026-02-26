import 'package:json_annotation/json_annotation.dart';
import '../../domain/entities/file_entity.dart';

part 'file_model.g.dart';

@JsonSerializable()
class FileModel {
  FileModel({
    required this.id,
    required this.name,
    required this.url,
    required this.size,
    required this.uploadedAt,
    this.mimeType,
    this.thumbnailUrl,
  });

  factory FileModel.fromJson(Map<String, dynamic> json) =>
      _$FileModelFromJson(json);

  final String id;
  final String name;
  final String url;
  final int size;
  final String uploadedAt;
  final String? mimeType;
  final String? thumbnailUrl;

  Map<String, dynamic> toJson() => _$FileModelToJson(this);

  FileEntity toEntity() => FileEntity(
        id: id,
        name: name,
        url: url,
        size: size,
        uploadedAt: DateTime.parse(uploadedAt),
        mimeType: mimeType,
        thumbnailUrl: thumbnailUrl,
      );

  static FileModel fromEntity(FileEntity entity) => FileModel(
        id: entity.id,
        name: entity.name,
        url: entity.url,
        size: entity.size,
        uploadedAt: entity.uploadedAt.toIso8601String(),
        mimeType: entity.mimeType,
        thumbnailUrl: entity.thumbnailUrl,
      );
}
