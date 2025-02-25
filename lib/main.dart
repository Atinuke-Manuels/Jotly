import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:notepad_app/screens/edit_note_screen.dart';
import 'package:notepad_app/services/auth/forgot_password.dart';
import 'package:notepad_app/services/auth/login.dart';
import 'package:notepad_app/services/auth/sign_up.dart';
import 'package:notepad_app/services/auth/verify_email.dart';
import 'package:notepad_app/themes/app_themes.dart';
import 'package:provider/provider.dart';
import './providers/note_provider.dart';
import './screens/splash_screen.dart';
import './screens/home_screen.dart';
import './screens/my_journal.dart';
import './screens/quick_notes.dart';
import './screens/note_detail_screen.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform
  );
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FlutterSecureStorage _storage = const FlutterSecureStorage();
  Widget _initialScreen = SplashScreen();

  @override
  void initState() {
    super.initState();
    _checkAuthentication();
  }

  Future<void> _checkAuthentication() async {
    User? user = _auth.currentUser;
    String? username = await _storage.read(key: "username");

    if (user == null) {
      setState(() {
        _initialScreen = SplashScreen();
      });
    } else if (!user.emailVerified) {
      setState(() {
        _initialScreen = VerifyEmailScreen();
      });
    } else {
      setState(() {
        _initialScreen = HomeScreen();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (ctx) => NoteProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Jotly',
        theme: AppThemes.lightTheme,
        darkTheme: AppThemes.darkTheme,
        themeMode: ThemeMode.system,
        home: _initialScreen,
        routes: {
          '/home': (ctx) => HomeScreen(),
          '/diary': (ctx) => const DiaryScreen(),
          '/general-notes': (ctx) => GeneralNotesScreen(),
          '/note-detail': (ctx) => const NoteDetailScreen(),
          '/edit-note': (ctx) => EditNoteScreen(),
          '/signup': (ctx) => SignupScreen(),
          '/login': (ctx) => LoginScreen(),
          '/forgot-password': (ctx) => ForgotPasswordScreen(),
          '/verify-email': (ctx) => VerifyEmailScreen(),
        },
      ),
    );
  }
}
