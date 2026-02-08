import 'package:flutter/material.dart';

class AppThemes {
  static final light = ThemeData(
    primaryColor: Color(0xFFff5722),
    scaffoldBackgroundColor: Colors.red.withValues(alpha: 0.7),
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFff5722),
      primary: Color(0xFFff5722),
      brightness: Brightness.light,
      surface: Colors.white,
    ),
    cardColor: Colors.white,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFFff5722),
      unselectedItemColor: Colors.grey,
    ),
  );
  static final dark = ThemeData(
    primaryColor: Color(0xFFff5952),
    // scaffoldBackgroundColor: Color(0xFF121212),
    scaffoldBackgroundColor: Colors.white,
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(
      backgroundColor: Color(0xFF121212),
      elevation: 0,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    colorScheme: ColorScheme.fromSeed(
      seedColor: Color(0xFFff5722),
      primary: Color(0xFFff5722),
      brightness: Brightness.dark,
      surface: Color(0xFF1E1E1E),
    ),
    cardColor: Color(0xFF121212),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Color(0xFF1E1E1E),
      selectedItemColor: Color(0xFFff5722),
      unselectedItemColor: Colors.grey,
    ),
  );
}
