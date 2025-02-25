import 'dart:convert';

class Note {
  final String id;
  String title;
  String content;
  DateTime date;
  DateTime? reminderDate;
  final String userId; // Ensure userId is included

  Note({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    this.reminderDate,
    required this.userId,
  });

  /// Convert Note object to JSON string (for SharedPreferences)
  String toJson() {
    return jsonEncode({
      'id': id,
      'title': title,
      'content': content,
      'date': date.toIso8601String(),
      'reminderDate': reminderDate?.toIso8601String(),
      'userId': userId, // Ensure userId is stored
    });
  }

  /// Create a Note object from JSON string
  factory Note.fromJson(String jsonStr) {
    final Map<String, dynamic> jsonData = jsonDecode(jsonStr);
    return Note(
      id: jsonData['id'] ?? '',
      title: jsonData['title'] ?? 'Untitled',
      content: jsonData['content'] ?? '',
      date: DateTime.tryParse(jsonData['date'] ?? '') ?? DateTime.now(),
      reminderDate: jsonData['reminderDate'] != null
          ? DateTime.tryParse(jsonData['reminderDate'])
          : null,
      userId: jsonData['userId'] ?? '', // Ensure userId is retrieved
    );
  }

  /// Convert Note to Firestore format
  Map<String, dynamic> toFirestore() {
    return {
      'title': title,
      'content': content,
      'date': date.toIso8601String(),
      'reminderDate': reminderDate?.toIso8601String(),
      'userId': userId, // Ensure userId is saved
    };
  }

  /// Create a Note from Firestore document snapshot
  factory Note.fromFirestore(Map<String, dynamic> data, String documentId) {
    return Note(
      id: documentId,
      title: data['title'] ?? 'Untitled',
      content: data['content'] ?? '',
      date: DateTime.tryParse(data['date'] ?? '') ?? DateTime.now(),
      reminderDate: data['reminderDate'] != null
          ? DateTime.tryParse(data['reminderDate'])
          : null,
      userId: data['userId'] ?? '', // Ensure userId is retrieved
    );
  }

  /// CopyWith method for creating modified instances
  Note copyWith({
    String? id,
    String? title,
    String? content,
    DateTime? date,
    DateTime? reminderDate,
    String? userId,
  }) {
    return Note(
      id: id ?? this.id,
      title: title ?? this.title,
      content: content ?? this.content,
      date: date ?? this.date,
      reminderDate: reminderDate ?? this.reminderDate,
      userId: userId ?? this.userId,
    );
  }
}
