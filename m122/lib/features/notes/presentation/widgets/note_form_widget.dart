import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/note_entity.dart';

typedef OnSaveNote = void Function(String title, String body);

class NoteFormWidget extends StatefulWidget {
  const NoteFormWidget({
    super.key,
    this.initialNote,
    required this.onSave,
  });

  final NoteEntity? initialNote;
  final OnSaveNote onSave;

  @override
  State<NoteFormWidget> createState() => _NoteFormWidgetState();
}

class _NoteFormWidgetState extends State<NoteFormWidget> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _bodyController;

  NoteEntity? get initialNote => widget.initialNote;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: initialNote?.title ?? '');
    _bodyController = TextEditingController(text: initialNote?.body ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _titleController.text.trim().isNotEmpty &&
      _bodyController.text.trim().length >= AppConstants.noteBodyMinLength;

  void _onSave() {
    if (!_isValid) return;
    final title = _titleController.text.trim();
    final body = _bodyController.text.trim();
    widget.onSave(title, body);
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextFormField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: 'Title',
              hintText: 'Enter note title',
            ),
            textCapitalization: TextCapitalization.sentences,
            onChanged: (_) => setState(() {}),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Title is required';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          TextFormField(
            controller: _bodyController,
            decoration: const InputDecoration(
              labelText: 'Body',
              hintText: 'Enter note content',
              alignLabelWithHint: true,
            ),
            maxLines: 6,
            minLines: 4,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (_) => setState(() {}),
            validator: (value) {
              if (value == null || value.trim().length < AppConstants.noteBodyMinLength) {
                return 'Body must be at least ${AppConstants.noteBodyMinLength} characters';
              }
              return null;
            },
          ),
          const SizedBox(height: 8),
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              '${_bodyController.text.length} characters',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: _isValid ? _onSave : null,
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
