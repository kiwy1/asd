// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'file_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FileModel _$FileModelFromJson(Map<String, dynamic> json) => FileModel(
  id: json['id'] as String,
  name: json['name'] as String,
  url: json['url'] as String,
  size: (json['size'] as num).toInt(),
  uploadedAt: json['uploadedAt'] as String,
  mimeType: json['mimeType'] as String?,
  thumbnailUrl: json['thumbnailUrl'] as String?,
);

Map<String, dynamic> _$FileModelToJson(FileModel instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'url': instance.url,
  'size': instance.size,
  'uploadedAt': instance.uploadedAt,
  'mimeType': instance.mimeType,
  'thumbnailUrl': instance.thumbnailUrl,
};
