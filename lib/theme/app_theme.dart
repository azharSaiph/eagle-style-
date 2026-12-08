import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const cream = Color(0xFFFBF5F0);
  static const blush = Color(0xFFF4E4DA);
  static const sand = Color(0xFFE9CFBF);
  static const badge = Color(0xFFF6D6C6);
  static const brown = Color(0xFF4A2A1E);
  static const maroon = Color(0xFF7D2B3B);
  static const ink = Color(0xFF2A1B15);
  static const muted = Color(0xFF8C7B73);
  static const star = Color(0xFFF2A93B);
}

class AppTheme {
  AppTheme._();

  /// Serif font for headings. Add a Google font (e.g. Playfair Display) to
  /// pubspec.yaml and put its family name here for the closest match.
  static const headingFont = 'serif';

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.brown,
        surface: AppColors.cream,
      ),
      scaffoldBackgroundColor: AppColors.cream,
    );

    return base.copyWith(
      textTheme: base.textTheme.copyWith(
        displayLarge: const TextStyle(
          fontFamily: headingFont,
          fontSize: 56,
          height: 1.05,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        headlineMedium: const TextStyle(
          fontFamily: headingFont,
          fontSize: 28,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleLarge: const TextStyle(
          fontFamily: headingFont,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        titleMedium: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
        bodyMedium: const TextStyle(
          fontSize: 13,
          height: 1.5,
          color: AppColors.muted,
        ),
        labelLarge: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.3,
          color: AppColors.ink,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brown,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.ink,
          side: const BorderSide(color: AppColors.ink),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          textStyle: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
