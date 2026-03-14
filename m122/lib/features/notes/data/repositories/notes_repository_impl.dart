import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/notes_repository.dart';
import '../datasources/notes_local_datasource.dart';
import '../models/note_model.dart';

class NotesRepositoryImpl implements NotesRepository {
  NotesRepositoryImpl(this._datasource);

  final NotesLocalDatasource _datasource;

  @override
  Future<List<NoteEntity>> getNotes() async {
    final models = await _datasource.getNotes();
    models.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<NoteEntity?> getNoteById(String id) async {
    final list = await _datasource.getNotes();
    try {
      final model = list.firstWhere((m) => m.id == id);
      return model.toEntity();
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveNote(NoteEntity note) async {
    final list = await _datasource.getNotes();
    final index = list.indexWhere((m) => m.id == note.id);
    final model = NoteModel.fromEntity(note);
    final newList = List<NoteModel>.from(list);
    if (index >= 0) {
      newList[index] = model;
    } else {
      newList.add(model);
    }
    await _datasource.saveNotes(newList);
  }

  @override
  Future<void> deleteNote(String id) async {
    final list = await _datasource.getNotes();
    final newList = list.where((m) => m.id != id).toList();
    await _datasource.saveNotes(newList);
  }
}
