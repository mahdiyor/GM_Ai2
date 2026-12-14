import 'package:flutter/material.dart';

/// Lapis and turquoise, after Persian tilework.
class AppTheme {
  static const lapis = Color(0xFF2A3F9D);
  static const turquoise = Color(0xFF12A5A0);

  static final light = _build(Brightness.light, const Color(0xFFF6F8FC));
  static final dark = _build(Brightness.dark, const Color(0xFF0D1230));

  static ThemeData _build(Brightness brightness, Color surface) {
    final scheme = ColorScheme.fromSeed(
      seedColor: lapis,
      brightness: brightness,
    ).copyWith(tertiary: turquoise, surface: surface);
    final base = ThemeData(colorScheme: scheme);
    return base.copyWith(
      scaffoldBackgroundColor: surface,
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
      ),
      textTheme: base.textTheme.copyWith(
        headlineSmall: base.textTheme.headlineSmall
            ?.copyWith(fontWeight: FontWeight.w700),
        bodyLarge: base.textTheme.bodyLarge?.copyWith(height: 1.55),
      ),
    );
  }
}
