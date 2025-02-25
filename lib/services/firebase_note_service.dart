import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/note.dart';

class FirebaseNoteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> syncNotesToFirebase(List<Note> notes, bool isDiary) async {
    final collection = isDiary ? 'diary_notes' : 'general_notes';
    final batch = _firestore.batch();

    for (var note in notes) {
      final docRef = _firestore.collection(collection).doc(note.id);
      batch.set(docRef, note.toFirestore());
    }

    await batch.commit();
  }

  Future<List<Note>> fetchNotesFromFirebase(String userId, bool isDiary) async {
    final collection = isDiary ? 'diary_notes' : 'general_notes';

    final querySnapshot = await _firestore
        .collection(collection)
        .where('userId', isEqualTo: userId) // Only fetch the logged-in user's notes
        .get();

    return querySnapshot.docs
        .map((doc) => Note.fromFirestore(doc.data(), doc.id))
        .toList();
  }



  Future<void> saveNoteToFirebase(Note note, bool isDiary) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return; // Ensure user is logged in

    note = note.copyWith(userId: user.uid); // Assign user ID

    await _firestore.collection(isDiary ? 'diary_notes' : 'general_notes').doc(note.id).set({
      'userId': user.uid,
      'title': note.title,
      'content': note.content,
      'date': note.date.toIso8601String(),
      'reminderDate': note.reminderDate?.toIso8601String(),
    });
  }

  Future<void> updateNoteInFirebase(Note note, bool isDiary) async {
    await _firestore.collection(isDiary ? 'diary_notes' : 'general_notes').doc(note.id).update({
      'title': note.title,
      'content': note.content,
      'date': note.date.toIso8601String(),
      'reminderDate': note.reminderDate?.toIso8601String(),
    });
  }

  Future<void> deleteNoteFromFirebase(String id, bool isDiary) async {
    await _firestore.collection(isDiary ? 'diary_notes' : 'general_notes').doc(id).delete();
  }
}
