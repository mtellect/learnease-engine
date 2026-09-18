import 'package:flutter/material.dart';

/// Learnease brand palette — ported from the public landing page
/// (`learnease_server/web/static/css/landing.css`) so web and app
/// share one source of truth.
class AppColors {
  /// Deep green — primary brand.
  static const deepGreen = Color(0xFF125139);

  /// Darker greens — gradients, hover states, dark surfaces.
  static const brandDeep = Color(0xFF0E3F2C);
  static const brandDark = Color(0xFF0A2F21);

  /// Gold — accent (badges, highlights, invite markers).
  static const gold = Color(0xFFE5C961);
  static const goldInk = Color(0xFF6F5A10);
  static const goldSoft = Color(0xFFFAF3DD);

  /// Blue — secondary (live pills, info highlights, gradients).
  static const infoBlue = Color(0xFF2596BE);
  static const infoBlueDeep = Color(0xFF1B7A9C);
  static const infoBlueSoft = Color(0xFFE6F5FA);

  /// Mint — page tint backgrounds.
  static const mint = Color(0xFFF2FCF8);
  static const mintSoft = Color(0xFFFAFDFB);

  static const error = Color(0xFFDC2626);
  static const ink = Color(0xFF0B1220);
}
