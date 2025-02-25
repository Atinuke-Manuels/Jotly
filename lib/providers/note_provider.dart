import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import '../models/note.dart';
import '../models/note_storage.dart';
import '../services/firebase_note_service.dart';

class NoteProvider with ChangeNotifier {
  List<Note> _diaryNotes = [];
  List<Note> _generalNotes = [];
  final NoteStorage _localStorage = NoteStorage();
  final FirebaseNoteService _firebaseService = FirebaseNoteService();

  NoteProvider() {
    _loadNotes();
    _startNetworkListener();
  }

  List<Note> get diaryNotes => _diaryNotes;
  List<Note> get generalNotes => _generalNotes;

  void addNote(Note note, bool isDiary) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return; // Ensure user is logged in

    // Associate the note with the user ID
    note = note.copyWith(userId: user.uid);

    if (isDiary) {
      _diaryNotes.add(note);
    } else {
      _generalNotes.add(note);
    }
    _saveNotes();
    notifyListeners();

    if (await _isConnected()) {
      _firebaseService.saveNoteToFirebase(note, isDiary);
    }
  }

  void updateNote(String id, Note newNote, bool isDiary) async {
    final noteList = isDiary ? _diaryNotes : _generalNotes;
    final noteIndex = noteList.indexWhere((note) => note.id == id);
    if (noteIndex >= 0) {
      noteList[noteIndex] = newNote;
      _saveNotes();
      notifyListeners();

      if (await _isConnected()) {
        _firebaseService.updateNoteInFirebase(newNote, isDiary);
      }
    }
  }

  void deleteNote(String id, bool isDiary) async {
    final noteList = isDiary ? _diaryNotes : _generalNotes;
    noteList.removeWhere((note) => note.id == id);
    _saveNotes();
    notifyListeners();

    if (await _isConnected()) {
      _firebaseService.deleteNoteFromFirebase(id, isDiary);
    }
  }

  Future<bool> _isConnected() async {
    var connectivityResult = await Connectivity().checkConnectivity();
    return connectivityResult != ConnectivityResult.none;
  }

  Future<void> _loadNotes() async {
    String userId = FirebaseAuth.instance.currentUser?.uid ?? '';

    if (await _isConnected()) {
      _diaryNotes = await _firebaseService.fetchNotesFromFirebase(userId, true);
      _generalNotes = await _firebaseService.fetchNotesFromFirebase(userId, false);
    } else {
      _diaryNotes = await _localStorage.loadNotes(isDiary: true);
      _generalNotes = await _localStorage.loadNotes(isDiary: false);
    }
    notifyListeners();
  }


  Future<void> _saveNotes() async {
    await _localStorage.saveNotes(_diaryNotes, isDiary: true);
    await _localStorage.saveNotes(_generalNotes, isDiary: false);
    _syncNotesToFirebase(); // Sync when saving locally
  }

  // **Network Listener to Check Internet Connection**
  void _startNetworkListener() {
    Connectivity().onConnectivityChanged.listen((connectivityResult) async {
      if (connectivityResult != ConnectivityResult.none) {
        await _syncNotesToFirebase();
      }
    });
  }

  // **Sync Notes to Firebase when online**
  Future<void> _syncNotesToFirebase() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return; // Ensure user is logged in

    // Sync only the logged-in user's notes
    await _firebaseService.syncNotesToFirebase(_diaryNotes, true);
    await _firebaseService.syncNotesToFirebase(_generalNotes, false);
  }
}
