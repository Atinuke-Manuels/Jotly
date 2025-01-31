import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:notepad_app/screens/edit_note_screen.dart';
import 'package:provider/provider.dart';
import './providers/note_provider.dart';
import './screens/splash_screen.dart';
import './screens/home_screen.dart';
import './screens/diary_screen.dart';
import './screens/general_notes_screen.dart';
import './screens/note_detail_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => NoteProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'My Notepad',
        theme: ThemeData(
          primarySwatch: Colors.blue,
        ),
        initialRoute: '/',
        routes: {
          '/': (ctx) => SplashScreen(),
          '/home': (ctx) => HomeScreen(),
          '/diary': (ctx) => DiaryScreen(),
          '/general-notes': (ctx) => GeneralNotesScreen(),
          '/note-detail': (ctx) => NoteDetailScreen(),
          '/edit-note': (ctx) => EditNoteScreen(),
        },
      ),
    );
  }
}
