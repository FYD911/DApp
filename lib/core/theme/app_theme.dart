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
    final type = GoogleFonts.poppinsTextTheme(base.textTheme);
    TextStyle? heading(TextStyle? style, double size) => style?.copyWith(
      fontSize: size,
      height: 1.15,
      letterSpacing: -.9,
      fontWeight: FontWeight.w700,
    );
    return base.copyWith(
      textTheme: type.copyWith(
        headlineLarge: heading(type.headlineLarge, 30),
        headlineMedium: heading(type.headlineMedium, 28),
        headlineSmall: heading(type.headlineSmall, 24),
        bodyLarge: type.bodyLarge?.copyWith(
          fontSize: 16,
          height: 1.5,
          letterSpacing: 0,
        ),
        bodyMedium: type.bodyMedium?.copyWith(
          fontSize: 15,
          height: 1.5,
          letterSpacing: 0,
        ),
        bodySmall: type.bodySmall?.copyWith(
          fontSize: 13,
          height: 1.5,
          letterSpacing: 0,
        ),
      ),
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
