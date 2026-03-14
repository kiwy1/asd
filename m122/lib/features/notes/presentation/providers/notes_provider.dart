import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/notes_repository.dart';

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return getIt<NotesRepository>();
});

final notesListProvider =
    FutureProvider.autoDispose<List<NoteEntity>>((ref) async {
  final repo = ref.watch(notesRepositoryProvider);
  return repo.getNotes();
});

final noteByIdProvider =
    FutureProvider.autoDispose.family<NoteEntity?, String>((ref, id) async {
  final repo = ref.watch(notesRepositoryProvider);
  return repo.getNoteById(id);
});
