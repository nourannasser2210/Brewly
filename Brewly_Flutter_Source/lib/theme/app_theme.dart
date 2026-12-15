import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFF7136A8);
  static const Color primaryDark = Color(0xFF4B1F70);
  static const Color lavender = Color(0xFFF1E6FA);
  static const Color background = Color(0xFFFCF9FF);
  static const Color text = Color(0xFF29143B);
  static const Color muted = Color(0xFF8A7A98);
  static const Color card = Colors.white;
  static const Color coffee = Color(0xFF9A6547);
}

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: Brightness.light,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primary,
      ),
    );
  }
}
