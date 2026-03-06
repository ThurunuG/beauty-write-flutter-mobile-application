import 'package:flutter/material.dart';

class AppTheme {
  // Light Theme
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primarySwatch: Colors.blue,
    primaryColor: Colors.blue.shade600, 
    scaffoldBackgroundColor: Colors.white,
    cardColor: const Color.fromARGB(255, 231, 228, 228),
    dividerColor: Colors.blueGrey.shade200,

    // Text Theme
    textTheme: TextTheme(
      headlineLarge: const TextStyle(color: Colors.black, fontSize: 32.0, fontWeight: FontWeight.bold),
      headlineMedium: const TextStyle(color: Colors.black, fontSize: 28.0, fontWeight: FontWeight.bold),
      headlineSmall: const TextStyle(color: Colors.black, fontSize: 24.0, fontWeight: FontWeight.bold),
      bodyLarge: const TextStyle(color: Colors.black87, fontSize: 16.0),
      bodyMedium: const TextStyle(color: Colors.black54, fontSize: 14.0),
      bodySmall: const TextStyle(color: Colors.black54, fontSize: 12.0),
      displayLarge: TextStyle(color: Colors.blue.shade800, fontSize: 32.0),
      displayMedium: TextStyle(color: Colors.blue.shade800, fontSize: 28.0),
      displaySmall: TextStyle(color: Colors.blue.shade800, fontSize: 24.0),
      titleLarge: const TextStyle(color: Colors.black, fontSize: 16.0, fontWeight: FontWeight.bold),
      titleMedium: const TextStyle(color: Colors.black, fontSize: 14.0, fontWeight: FontWeight.bold),
      titleSmall: const TextStyle(color: Colors.black, fontSize: 12.0, fontWeight: FontWeight.bold),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue, 
        foregroundColor: Colors.white, 
      ),
    ),

    // AppBar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue.shade600, 
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.bold),
    ),

    // Icon Theme
    iconTheme: const IconThemeData(color: Colors.black),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: Colors.blue,
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: Colors.white, 
      selectedItemColor: Colors.blueAccent,
      unselectedItemColor: Colors.grey[600],
    ), 
  );
  

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primarySwatch: Colors.blue,
    primaryColor: Colors.blue.shade400, 
    scaffoldBackgroundColor: Colors.black,
    cardColor: const Color.fromARGB(255, 87, 86, 86),
    dividerColor: Colors.blueGrey.shade700,

    // Text Theme
    textTheme: const TextTheme(
      headlineLarge: TextStyle(color: Colors.white, fontSize: 32.0, fontWeight: FontWeight.bold),
      headlineMedium: TextStyle(color: Colors.white, fontSize: 28.0, fontWeight: FontWeight.bold),
      headlineSmall: TextStyle(color: Colors.white, fontSize: 24.0, fontWeight: FontWeight.bold),
      bodyLarge: TextStyle(color: Colors.white70, fontSize: 16.0),
      bodyMedium: TextStyle(color: Colors.white70, fontSize: 14.0),
      bodySmall: TextStyle(color: Colors.white70, fontSize: 12.0),
      displayLarge: TextStyle(color: Colors.blueAccent, fontSize: 32.0),
      displayMedium: TextStyle(color: Colors.blueAccent, fontSize: 28.0),
      displaySmall: TextStyle(color: Colors.blueAccent, fontSize: 24.0),
      titleLarge: TextStyle(color: Colors.white, fontSize: 16.0, fontWeight: FontWeight.bold),
      titleMedium: TextStyle(color: Colors.white, fontSize: 14.0, fontWeight: FontWeight.bold),
      titleSmall: TextStyle(color: Colors.white, fontSize: 12.0, fontWeight: FontWeight.bold),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue.shade600, 
        foregroundColor: Colors.white, 
      ),
    ),

    // AppBar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.blue.shade400, 
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: const TextStyle(color: Colors.white, fontSize: 20.0, fontWeight: FontWeight.bold),
    ),

    // Icon Theme
    iconTheme: const IconThemeData(color: Colors.black),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: Colors.blue.shade400,
    ),

    // Bottom Navigation Bar Theme
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Color.fromARGB(255, 116, 114, 114), 
      selectedItemColor: Colors.blue,
      unselectedItemColor: Colors.white,
    ),
  );
}
