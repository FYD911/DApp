import 'package:flutter/material.dart';

import 'app_colors.dart';

abstract final class AppTheme {
  static const cardTitle = TextStyle(
    fontSize: 15,
    letterSpacing: 0,
    fontWeight: FontWeight.w600,
    fontVariations: [FontVariation('wght', 600)],
  );
  static final dark = _makeTheme();

  static ThemeData _makeTheme() {
    final base = ThemeData(
      brightness: Brightness.dark,
      fontFamily: 'Plus Jakarta Sans',
      scaffoldBackgroundColor: AppColors.dark,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.hot,
        secondary: AppColors.purple,
        surface: AppColors.surface,
        onSurface: AppColors.text,
        onPrimary: AppColors.text,
      ),
    );
    final type = base.textTheme;
    TextStyle? heading(TextStyle? style, double size, {bool page = true}) =>
        style?.copyWith(
          fontSize: size,
          height: 1.15,
          letterSpacing: page ? -.9 : 0,
          fontWeight: FontWeight.w700,
          fontVariations: const [FontVariation('wght', 730)],
        );
    return base.copyWith(
      textTheme: type.copyWith(
        headlineLarge: heading(type.headlineLarge, 30),
        headlineMedium: heading(type.headlineMedium, 28),
        headlineSmall: heading(type.headlineSmall, 24, page: false),
        bodyLarge: type.bodyLarge?.copyWith(
          fontSize: 16,
          height: 1.55,
          letterSpacing: 0,
        ),
        bodyMedium: type.bodyMedium?.copyWith(
          fontSize: 15,
          height: 1.55,
          letterSpacing: 0,
        ),
        bodySmall: type.bodySmall?.copyWith(
          fontSize: 13,
          height: 1.55,
          letterSpacing: 0,
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        labelStyle: cardTitle.copyWith(fontSize: 13),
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
