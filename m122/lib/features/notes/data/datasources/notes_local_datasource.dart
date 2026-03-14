import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/note_model.dart';
import '../../../../core/constants/app_constants.dart';

abstract class NotesLocalDatasource {
  Future<List<NoteModel>> getNotes();
  Future<void> saveNotes(List<NoteModel> notes);
}

class NotesLocalDatasourceImpl implements NotesLocalDatasource {
  NotesLocalDatasourceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<List<NoteModel>> getNotes() async {
    final raw = _prefs.getString(AppConstants.notesStorageKey);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => NoteModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<void> saveNotes(List<NoteModel> notes) async {
    final encoded = jsonEncode(notes.map((e) => e.toJson()).toList());
    await _prefs.setString(AppConstants.notesStorageKey, encoded);
  }
}
