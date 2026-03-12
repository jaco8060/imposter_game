import 'package:flutter/material.dart';

/// Defines colors, text styles, and overall theme data for the app.
///
/// THEME GUIDELINES:
/// - Warm, vibrant colours (oranges, purples, corals)
/// - Rounded cards and buttons
/// - Fun playful typography

class AppTheme {
  // core palette
  static const Color primaryColor = Color(0xFFFF7043); // coral-orange
  static const Color secondaryColor = Color(0xFF7E57C2); // vibrant purple
  static const Color accentColor = Color(0xFFFFCA28); // soft yellow

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryColor,
      secondary: secondaryColor,
    ),
    primaryColor: primaryColor,
    toggleableActiveColor: secondaryColor,
    scaffoldBackgroundColor: Colors.white,
    textTheme: _textTheme,
    cardTheme: const CardTheme(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
      ),
      elevation: 4,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: MaterialStateProperty.all(accentColor),
      trackColor: MaterialStateProperty.all(primaryColor.withOpacity(0.5)),
    ),
  );

  static const TextTheme _textTheme = TextTheme(
    headlineLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      fontFamily: 'Fredoka',
      color: Colors.black87,
    ),
    bodyLarge: TextStyle(fontSize: 18, fontFamily: 'Fredoka'),
    bodyMedium: TextStyle(fontSize: 16, fontFamily: 'Fredoka'),
    titleLarge: TextStyle(fontSize: 24, fontFamily: 'Fredoka'),
  );
}
