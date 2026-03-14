import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/note_entity.dart';

part 'note_model.freezed.dart';
part 'note_model.g.dart';

@freezed
class NoteModel with _$NoteModel {
  const NoteModel._();
  const factory NoteModel({
    required String id,
    required String title,
    required String body,
    required DateTime updatedAt,
  }) = _NoteModel;

  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);

  NoteEntity toEntity() => NoteEntity(
        id: id,
        title: title,
        body: body,
        updatedAt: updatedAt,
      );

  static NoteModel fromEntity(NoteEntity entity) => NoteModel(
        id: entity.id,
        title: entity.title,
        body: entity.body,
        updatedAt: entity.updatedAt,
      );
}
