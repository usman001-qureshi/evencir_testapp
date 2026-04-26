import 'package:flutter/material.dart';

import '../app_colors.dart';

class AppTheme {
  static ThemeData appTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    colorScheme: ColorScheme.dark(
      primary: AppColors.brandPrimary,
      onPrimary: AppColors.textInverse,

      secondary: AppColors.accentBlue,
      onSecondary: AppColors.textInverse,

      surface: AppColors.backgroundSurface,
      onSurface: AppColors.textPrimary,

      background: AppColors.backgroundPrimary,
      onBackground: AppColors.textPrimary,

      error: AppColors.accentOrange,
      onError: AppColors.textInverse,
    ),
    scaffoldBackgroundColor: AppColors.backgroundPrimary,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.backgroundSecondary,
      elevation: 0,
    ),
    dividerColor: AppColors.border,
    textTheme: const TextTheme(
      bodyLarge: TextStyle(color: AppColors.textPrimary),
      bodyMedium: TextStyle(color: AppColors.textPrimary),
      bodySmall: TextStyle(color: AppColors.textSecondary),

      titleLarge: TextStyle(color: AppColors.textPrimary),
      titleMedium: TextStyle(color: AppColors.textPrimary),

      labelLarge: TextStyle(color: AppColors.textInverse),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.brandPrimary,
        foregroundColor: AppColors.textInverse,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.backgroundSurface,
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
        borderSide: const BorderSide(color: AppColors.brandPrimary),
      ),
      hintStyle: const TextStyle(color: AppColors.textSecondary),
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: AppColors.brandPrimary,
      selectionColor: AppColors.brandPrimary.withOpacity(0.3),
      selectionHandleColor: AppColors.brandPrimary,
    ),
    timePickerTheme: TimePickerThemeData(
      backgroundColor: AppColors.backgroundSurface,
      dialBackgroundColor: AppColors.brandPrimary.withOpacity(0.2),
      dialHandColor: AppColors.brandPrimary,
    ),

    fontFamily: "Mulish",
  );
}
