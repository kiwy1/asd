import 'package:flutter/foundation.dart';

@immutable
class NoteEntity {
  const NoteEntity({
    required this.id,
    required this.title,
    required this.body,
    required this.updatedAt,
  });

  final String id;
  final String title;
  final String body;
  final DateTime updatedAt;

  static const int previewLength = 50;

  String get bodyPreview {
    if (body.length <= previewLength) return body;
    return '${body.substring(0, previewLength)}...';
  }
}
