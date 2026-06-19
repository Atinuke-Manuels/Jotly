import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppThemes {
  // Light Theme (Soft Teal & Peach)
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: const Color(0xFF4A9D9C), // Teal
    colorScheme: ColorScheme.light(
        primary: Color(0xFF4A9D9C), // Teal
        secondary: Color(0xFFF7C59F), // Soft Peach
        tertiary: Color(0xFF92B4F4), // Soft Blue
        surface: Colors.white,
        background: Color.fromARGB(255, 213, 245, 244),
        error: Color(0xFFE76F51),
        onSecondaryFixed: Colors.grey[200],
        onPrimaryFixed: Colors.grey[300]),
    appBarTheme: const AppBarTheme(
      color: Color(0xFF4A9D9C), // Teal
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Color(0xFF4A9D9C),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
    fontFamily: 'Nunito',
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Color(0xFF2D3142),
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Color(0xFF4F4F4F),
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Color(0xFF4F4F4F),
      ),
    ),
  );




  // Dark Theme (Deep Blue-Purple & Lavender)
  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: const Color(0xFF6247AA), // Deep Purple
    colorScheme: ColorScheme.dark(
        primary: Color(0xFF6247AA), // Deep Purple
        secondary: Color(0xFFBDB2FF), // Lavender
        tertiary: Color(0xFF62BFED), // Light Blue
        surface: Color(0xFF2D2A40),
        background: Colors.grey[600],
        error: Color(0xFFF28B82),
        onSecondaryFixed: Colors.blueGrey[200],
        onPrimaryFixed: Colors.blueGrey[300]),
    appBarTheme: const AppBarTheme(
      color: Color(0xFF2D2A40),
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: Color(0xFF6247AA),
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
    fontFamily: 'Nunito',
    textTheme: const TextTheme(
      titleLarge: TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: Colors.white,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: Color(0xFFEAEAEA),
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: Color(0xFFEAEAEA),
      ),
    ),
  );
}
