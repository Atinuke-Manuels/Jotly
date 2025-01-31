import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../models/note.dart';
import '../providers/note_provider.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest.dart' as tzData;

class EditNoteScreen extends StatefulWidget {
  static const String routeName = '/edit-note';

  @override
  _EditNoteScreenState createState() => _EditNoteScreenState();
}

class _EditNoteScreenState extends State<EditNoteScreen> {
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  DateTime? _reminderDate;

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
    // Initialize timezone data if not already done
    tzData.initializeTimeZones();

    // Convert the DateTime to TZDateTime
    var scheduledNotificationDateTime = tz.TZDateTime.from(note.reminderDate!, tz.local);

    var androidPlatformChannelSpecifics = AndroidNotificationDetails(
      'your_channel_id',
      'your_channel_name',
      channelDescription: 'your_channel_description',
      importance: Importance.max,
      priority: Priority.high,
      ticker: 'ticker',
    );
    var platformChannelSpecifics = NotificationDetails(android: androidPlatformChannelSpecifics);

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

  void _saveNote(BuildContext context, bool isDiary, String id) {
    if (_titleController.text.isEmpty || _contentController.text.isEmpty) return;

    final updatedNote = Note(
      id: id,
      title: _titleController.text,
      content: _contentController.text,
      date: DateTime.now(),
      reminderDate: _reminderDate,
    );

    Provider.of<NoteProvider>(context, listen: false).updateNote(id, updatedNote, isDiary);

    if (_reminderDate != null) {
      _scheduleNotification(updatedNote);
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final arguments = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>?;
    final id = arguments!['id'];
    final title = arguments['title'];
    final content = arguments['content'];
    final isDiary = arguments['isDiary'];
    final reminderDate = arguments['reminderDate'];

    _titleController.text = title;
    _contentController.text = content;
    _reminderDate = reminderDate;

    return Scaffold(
      appBar: AppBar(
        title: Text(isDiary ? 'Edit Diary Entry' : 'Edit Note', style: TextStyle(color: Colors.white),),
        backgroundColor: Color(0xFF7A288A),
        leading: GestureDetector(
            onTap: (){Navigator.pop(context);},
            child: const Icon(Icons.arrow_back, color: Colors.white,)),// Matching the purple theme
        actions: [
          IconButton(
            icon: Icon(Icons.save),
            onPressed: () => _saveNote(context, isDiary, id),
            color: Colors.white,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: _titleController,
              decoration: InputDecoration(
                labelText: 'Title',
                labelStyle: TextStyle(color: Color(0xFF7A288A)), // Matching the purple theme
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF9C27B0)), // A lighter purple
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _contentController,
              maxLines: 8,
              decoration: InputDecoration(
                labelText: 'Content',
                labelStyle: TextStyle(color: Color(0xFF7A288A)), // Matching the purple theme
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide(color: Color(0xFF9C27B0)), // A lighter purple
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _reminderDate == null
                      ? 'No Reminder Set'
                      : 'Reminder: ${DateFormat.yMMMd().format(_reminderDate!).toString()}',
                  style: TextStyle(color: Color(0xFF7A288A)), // Matching the purple theme
                ),
                TextButton(
                  onPressed: () {
                    showDatePicker(
                      context: context,
                      initialDate: _reminderDate ?? DateTime.now(),
                      firstDate: DateTime.now(),
                      lastDate: DateTime(2100),
                    ).then((pickedDate) {
                      if (pickedDate == null) return;
                      setState(() {
                        _reminderDate = pickedDate;
                      });
                    });
                  },
                  child: Text('Set Reminder'),
                  style: TextButton.styleFrom(
                    foregroundColor: Color(0xFF9C27B0), textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
