// lib/utils/app_theme.dart

import 'package:flutter/material.dart';

class AppTheme {
  // Colors - Productivo-inspired purple/blue gradient palette
  static const Color primaryPurple = Color(0xFF7C5CBF);
  static const Color lightPurple = Color(0xFF9B7DD4);
  static const Color accentBlue = Color(0xFF6EC6F5);
  static const Color backgroundPurple = Color(0xFF5B4B8A);
  static const Color darkPurple = Color(0xFF3D2C6E);
  static const Color cardWhite = Color(0xFFFFFFFF);
  static const Color surfaceLight = Color(0xFFF4F0FF);
  static const Color textDark = Color(0xFF2D1F4E);
  static const Color textGrey = Color(0xFF8B7AAA);
  static const Color successGreen = Color(0xFF4CAF82);
  static const Color warningAmber = Color(0xFFFFB74D);
  static const Color errorRed = Color(0xFFE57373);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF9B7DD4), Color(0xFF6B4FBB), Color(0xFF5B4B8A)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFB39DDB), Color(0xFF9575CD)],
  );

  static ThemeData get theme => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: primaryPurple,
      brightness: Brightness.light,
    ),
    scaffoldBackgroundColor: surfaceLight,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      backgroundColor: Colors.transparent,
      foregroundColor: cardWhite,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryPurple,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        elevation: 4,
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: primaryPurple,
      foregroundColor: Colors.white,
      elevation: 8,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE0D6FF)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: Color(0xFFE0D6FF)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(color: primaryPurple, width: 2),
      ),
      labelStyle: const TextStyle(color: textGrey),
      contentPadding:
      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      color: Colors.white,
    ),
  );
}

// Priority colors
extension TaskPriorityColor on dynamic {
  static Color priorityColor(int index) {
    switch (index) {
      case 0:
        return AppTheme.successGreen;
      case 1:
        return AppTheme.warningAmber;
      case 2:
        return AppTheme.errorRed;
      default:
        return AppTheme.warningAmber;
    }
  }

  static String priorityLabel(int index) {
    switch (index) {
      case 0:
        return 'Low';
      case 1:
        return 'Medium';
      case 2:
        return 'High';
      default:
        return 'Medium';
    }
  }

  static String categoryLabel(int index) {
    const labels = ['Personal', 'Work', 'Health', 'Shopping', 'Other'];
    return labels[index < labels.length ? index : 0];
  }

  static String categoryEmoji(int index) {
    const emojis = ['🏠', '💼', '💪', '🛒', '📌'];
    return emojis[index < emojis.length ? index : 0];
  }
}
