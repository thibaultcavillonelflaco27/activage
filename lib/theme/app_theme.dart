import 'package:flutter/material.dart';

class AppColors {
  static const bleu = Color(0xFF4A90A4); // confiance, sérénité
  static const vert = Color(0xFF8FB9A8); // calme, naturel
  static const creme = Color(0xFFF5F1EB); // confort visuel
  static const anthracite = Color(0xFF2F2F2F); // lisibilité
}

class AppTheme {
  static ThemeData light() {
    final scheme = ColorScheme.fromSeed(
      seedColor: AppColors.bleu,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme.copyWith(
        primary: AppColors.bleu,
        secondary: AppColors.vert,
        surface: AppColors.creme,
        onSurface: AppColors.anthracite,
        onPrimary: Colors.white,
      ),
      scaffoldBackgroundColor: AppColors.creme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.creme,
        foregroundColor: AppColors.anthracite,
        elevation: 0,
      ),
      textTheme: const TextTheme(
        bodyMedium: TextStyle(color: AppColors.anthracite),
        bodyLarge: TextStyle(color: AppColors.anthracite),
        titleLarge: TextStyle(
          color: AppColors.anthracite,
          fontWeight: FontWeight.w700,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.bleu,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(vertical: 14),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white.withOpacity(0.75),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
      ),
      chipTheme: ChipThemeData(
        backgroundColor: AppColors.vert.withOpacity(0.25),
        selectedColor: AppColors.vert.withOpacity(0.45),
        labelStyle: const TextStyle(color: AppColors.anthracite),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      ),
      dividerTheme: DividerThemeData(
        color: AppColors.anthracite.withOpacity(0.15),
        thickness: 1,
        space: 1,
      ),
    );
  }
}
