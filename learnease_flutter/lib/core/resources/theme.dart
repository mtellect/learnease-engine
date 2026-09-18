import 'package:flutter/material.dart';

import 'app_colors.dart';

/// App-wide [ThemeData] builder. Single place every feature reads the theme
/// from — no per-screen theme copies. Seeded from the brand deep green.
ThemeData buildTheme(Brightness brightness) {
  final scheme = ColorScheme.fromSeed(
    seedColor: AppColors.deepGreen,
    brightness: brightness,
  );
  return ThemeData(
    colorScheme: scheme,
    useMaterial3: true,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        shape: const StadiumBorder(),
      ),
    ),
    chipTheme: ChipThemeData(
      selectedColor: AppColors.deepGreen,
      checkmarkColor: Colors.white,
      labelStyle: TextStyle(color: scheme.onSurface),
    ),
  );
}
