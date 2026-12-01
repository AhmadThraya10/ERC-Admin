import 'package:flutter/material.dart';

// All the colors used in the app, kept in one place
// so every screen looks the same.
class AppColors {
  static const Color red = Color(0xFFC8102E); // ERC red (accent)
  static const Color background = Color(0xFFF5F6F8); // light grey page
  static const Color border = Color(0xFFE3E5E8);
  static const Color textDark = Color(0xFF1F2328);
  static const Color textGrey = Color(0xFF6B7280);
  static const Color green = Color(0xFF1E8E3E);
  static const Color orange = Color(0xFFE37400);
  static const Color grey = Color(0xFF9AA0A6);
}

// Space around the content of every screen.
const double pagePadding = 16;

// Rounded corners used by cards, fields and buttons.
const double cornerRadius = 14;

// The theme of the whole app. main.dart passes it to MaterialApp.
ThemeData buildAppTheme() {
  return ThemeData(
    useMaterial3: true,
    fontFamily: 'Roboto', // Android's standard font
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.red,
      primary: AppColors.red,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.background,

    // White top bar with dark text.
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.textDark,
      elevation: 0,
      scrolledUnderElevation: 0,
      titleTextStyle: TextStyle(
        fontFamily: 'Roboto',
        color: AppColors.textDark,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),

    // White cards with a thin grey border instead of a shadow.
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(cornerRadius),
        side: const BorderSide(color: AppColors.border),
      ),
    ),

    // Text fields: white, rounded, red border when selected.
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColors.red, width: 1.5),
      ),
    ),

    // Main buttons: full width, red, rounded.
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.red,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(50),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: const TextStyle(
          fontFamily: 'Roboto',
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}
