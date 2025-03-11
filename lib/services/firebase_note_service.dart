import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/note.dart';

class FirebaseNoteService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

Future<void> syncNotesToFirebase(List<Note> notes, bool isDiary) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final collectionPath =
        "${isDiary ? 'diary_notes' : 'general_notes'}/${user.uid}/notes";
    final batch = _firestore.batch();

    for (var note in notes) {
      final docRef = _firestore.collection(collectionPath).doc(note.id);
      batch.set(docRef, {
        'title': note.title,
        'content': note.content,
        'date': note.date.toIso8601String(),
        'reminderDate': note.reminderDate?.toIso8601String(),
      });
    }

    await batch.commit();
  }


Future<List<Note>> fetchNotesFromFirebase(bool isDiary) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return [];

    // Define the path to the sub collection
    final collectionPath =
        "${isDiary ? 'diary_notes' : 'general_notes'}/${user.uid}/notes";

    // Query the sub collection
    final querySnapshot = await _firestore.collection(collectionPath).get();

    // Debug: Print the collection path and number of documents fetched
    // print("Fetching notes from: $collectionPath");
    // print("Query result: ${querySnapshot.docs.length} documents found");

    // Map the documents to Note objects
    return querySnapshot.docs
        .map((doc) => Note.fromFirestore(doc.data(), doc.id))
        .toList();
  }


Future<void> saveNoteToFirebase(Note note, bool isDiary) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    note = note.copyWith(userId: user.uid); // Ensure user ID is set

    final collectionPath =
        "${isDiary ? 'diary_notes' : 'general_notes'}/${user.uid}/notes";

    await _firestore.collection(collectionPath).doc(note.id).set({
      'title': note.title,
      'content': note.content,
      'date': note.date.toIso8601String(),
      'reminderDate': note.reminderDate?.toIso8601String(),
    });
  }


Future<void> updateNoteInFirebase(Note note, bool isDiary) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final collectionPath =
        "${isDiary ? 'diary_notes' : 'general_notes'}/${user.uid}/notes";

    await _firestore.collection(collectionPath).doc(note.id).update({
      'title': note.title,
      'content': note.content,
      'date': note.date.toIso8601String(),
      'reminderDate': note.reminderDate?.toIso8601String(),
    });
  }


Future<void> deleteNoteFromFirebase(String noteId, bool isDiary) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;

    final collectionPath =
        "${isDiary ? 'diary_notes' : 'general_notes'}/${user.uid}/notes";

    await _firestore.collection(collectionPath).doc(noteId).delete();
  }

}
