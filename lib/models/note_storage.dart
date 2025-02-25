import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../models/note.dart';

class NoteStorage {
  static const _diaryNotesKey = 'diary_notes';
  static const _generalNotesKey = 'general_notes';
  final FlutterSecureStorage _secureStorage = const FlutterSecureStorage();

  // Save the list of notes securely
  Future<void> saveNotes(List<Note> notes, {required bool isDiary}) async {
    final List<String> noteStrings = notes.map((note) => note.toJson()).toList();
    final String jsonString = jsonEncode(noteStrings); // Convert list to JSON string
    final key = isDiary ? _diaryNotesKey : _generalNotesKey;
    await _secureStorage.write(key: key, value: jsonString);
  }

  // Retrieve the list of notes securely
  Future<List<Note>> loadNotes({required bool isDiary}) async {
    final key = isDiary ? _diaryNotesKey : _generalNotesKey;
    final String? jsonString = await _secureStorage.read(key: key);

    if (jsonString == null) {
      return [];
    }

    final List<dynamic> decodedList = jsonDecode(jsonString); // Decode JSON
    return decodedList.map((note) => Note.fromJson(note)).toList();
  }
}
