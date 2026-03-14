import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/note_entity.dart';
import '../../domain/repositories/notes_repository.dart';
import '../providers/notes_provider.dart';
import '../widgets/note_form_widget.dart';

class NoteEditScreen extends ConsumerStatefulWidget {
  const NoteEditScreen({super.key, this.initialNote});

  final NoteEntity? initialNote;

  @override
  ConsumerState<NoteEditScreen> createState() => _NoteEditScreenState();
}

class _NoteEditScreenState extends ConsumerState<NoteEditScreen> {
  bool _saving = false;

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.initialNote != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit note' : 'New note'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: NoteFormWidget(
          initialNote: widget.initialNote,
          onSave: _saveNote,
        ),
      ),
    );
  }

  Future<void> _saveNote(String title, String body) async {
    if (_saving) return;
    setState(() => _saving = true);

    final repo = getIt<NotesRepository>();
    final now = DateTime.now();
    final note = NoteEntity(
      id: widget.initialNote?.id ?? const Uuid().v4(),
      title: title,
      body: body,
      updatedAt: now,
    );
    await repo.saveNote(note);
    ref.invalidate(notesListProvider);
    if (mounted) {
      Navigator.of(context).pop();
    }
    setState(() => _saving = false);
  }
}
