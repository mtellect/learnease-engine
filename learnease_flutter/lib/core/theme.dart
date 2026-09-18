import 'package:flutter/material.dart';

/// Learnease brand palette (matches the public landing page).
class LearneaseColors {
  static const deepGreen = Color(0xFF125139);
  static const gold = Color(0xFFE5C961);
  static const infoBlue = Color(0xFF2596BE);
  static const mint = Color(0xFFF2FCF8);
}

/// App-wide [ThemeData] builder. Single place every feature reads the theme
/// from — no per-screen theme copies.
ThemeData buildTheme(Brightness brightness) {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: LearneaseColors.deepGreen,
      brightness: brightness,
    ),
    useMaterial3: true,
  );
}
