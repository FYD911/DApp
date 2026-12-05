import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static final dark = _makeTheme();

  static ThemeData _makeTheme() {
    final base = ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.hot,
        secondary: AppColors.purple,
        surface: AppColors.surface,
        onSurface: AppColors.text,
        onPrimary: AppColors.text,
      ),
    );
    return base.copyWith(
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme),
      inputDecorationTheme: const InputDecorationTheme(
        filled: true,
        fillColor: AppColors.surface,
        labelStyle: TextStyle(color: AppColors.muted),
        hintStyle: TextStyle(color: AppColors.muted),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: AppColors.outline),
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
      ),
    );
  }
}
