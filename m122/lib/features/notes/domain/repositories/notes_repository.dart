import '../entities/note_entity.dart';
import '../../../../core/errors/failures.dart';

abstract class NotesRepository {
  Future<List<NoteEntity>> getNotes();
  Future<NoteEntity?> getNoteById(String id);
  Future<void> saveNote(NoteEntity note);
  Future<void> deleteNote(String id);
}

typedef Result<T> = ({T? data, Failure? failure});
