import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/note_provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;

class NoteDetailScreen extends StatefulWidget {
  const NoteDetailScreen({super.key});

  @override
  _NoteDetailScreenState createState() => _NoteDetailScreenState();
}

class _NoteDetailScreenState extends State<NoteDetailScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  DateTime? _reminderDate;

  String? getUserId() => FirebaseAuth.instance.currentUser?.uid;

  FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  @override
  void initState() {
    super.initState();
    const AndroidInitializationSettings initializationSettingsAndroid =
    AndroidInitializationSettings('@mipmap/ic_launcher');
    const InitializationSettings initializationSettings =
    InitializationSettings(android: initializationSettingsAndroid);
    flutterLocalNotificationsPlugin.initialize(initializationSettings);
  }

  Future<void> _scheduleNotification(Note note) async {
    tzData.initializeTimeZones();
    var scheduledNotificationDateTime = tz.TZDateTime.from(note.reminderDate!, tz.local);

    var androidPlatformChannelSpecifics = const AndroidNotificationDetails(
      'your_channel_id', // Required: Channel ID
      'your_channel_name', // Required: Channel Name
      'your_channel_description', // Required: Channel Description
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );

    var platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
    );

    await flutterLocalNotificationsPlugin.zonedSchedule(
      0,
      'Reminder: ${note.title}',
      note.content,
      scheduledNotificationDateTime,
      platformChannelSpecifics,
      androidAllowWhileIdle: true,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
    );
  }

  void _saveNote(BuildContext context, bool isDiary) {
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) return;

    final currentUser = FirebaseAuth.instance.currentUser;
    if (currentUser == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("User not logged in")),
      );
      return;
    }

    final newNote = Note(
      id: DateTime.now().toString(),
      title: _titleController.text,
      content: _contentController.text,
      date: DateTime.now(),
      reminderDate: _reminderDate,
      userId: currentUser.uid,
    );

    Provider.of<NoteProvider>(context, listen: false).addNote(newNote, isDiary);

    if (_reminderDate != null) {
      _scheduleNotification(newNote);
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final arguments = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final isDiary = arguments != null ? arguments['isDiary'] as bool : false;

    return Scaffold(
      appBar: AppBar(
        title: Text(isDiary ? 'New Journal Entry' : 'New Note', style: TextStyle(color: theme.colorScheme.tertiary),),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.tertiary),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.save, color: theme.colorScheme.tertiary),
            onPressed: () => _saveNote(context, isDiary),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Title',
                  labelStyle: TextStyle(color: theme.colorScheme.tertiary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: _contentController,
                maxLines: 8,
                decoration: InputDecoration(
                  labelText: 'Content',
                  labelStyle: TextStyle(color: theme.colorScheme.tertiary),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    _reminderDate == null
                        ? 'No Reminder Set'
                        : 'Reminder: ${DateFormat.yMMMd().format(_reminderDate!)}',
                        style: TextStyle(color: theme.colorScheme.tertiary)
                  ),
                  TextButton(
                    onPressed: () {
                      showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2100),
                      ).then((pickedDate) {
                        if (pickedDate == null) return;
                        setState(() {
                          _reminderDate = pickedDate;
                        });
                      });
                    },
                    child: Text('Set Reminder', style: TextStyle(color: theme.colorScheme.tertiary),),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
