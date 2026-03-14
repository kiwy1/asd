import 'package:m122/features/notes/domain/entities/note_entity.dart';
import 'package:m122/features/notes/domain/repositories/notes_repository.dart';

class FakeNotesRepository implements NotesRepository {
  FakeNotesRepository([List<NoteEntity>? initial])
      : _notes = List<NoteEntity>.from(initial ?? []);

  final List<NoteEntity> _notes;

  List<NoteEntity> get notes => List.unmodifiable(_notes);

  @override
  Future<List<NoteEntity>> getNotes() async {
    final list = List<NoteEntity>.from(_notes);
    list.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return list;
  }

  @override
  Future<NoteEntity?> getNoteById(String id) async {
    try {
      return _notes.firstWhere((n) => n.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> saveNote(NoteEntity note) async {
    final i = _notes.indexWhere((n) => n.id == note.id);
    if (i >= 0) {
      _notes[i] = note;
    } else {
      _notes.add(note);
    }
  }

  @override
  Future<void> deleteNote(String id) async {
    _notes.removeWhere((n) => n.id == id);
  }
}
