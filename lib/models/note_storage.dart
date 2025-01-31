import 'package:shared_preferences/shared_preferences.dart';
import '../models/note.dart';

class NoteStorage {
  static const _diaryNotesKey = 'diary_notes';
  static const _generalNotesKey = 'general_notes';

  // Save the list of notes to SharedPreferences
  Future<void> saveNotes(List<Note> notes, {required bool isDiary}) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String> noteStrings = notes.map((note) => note.toJson()).toList();
    final key = isDiary ? _diaryNotesKey : _generalNotesKey;
    await prefs.setStringList(key, noteStrings);
  }

  // Retrieve the list of notes from SharedPreferences
  Future<List<Note>> loadNotes({required bool isDiary}) async {
    final prefs = await SharedPreferences.getInstance();
    final key = isDiary ? _diaryNotesKey : _generalNotesKey;
    final List<String>? noteStrings = prefs.getStringList(key);
    if (noteStrings == null) {
      return [];
    }
    return noteStrings.map((note) => Note.fromJson(note)).toList();
  }
}
