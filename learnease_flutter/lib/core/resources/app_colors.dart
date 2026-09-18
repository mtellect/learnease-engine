import 'package:flutter/material.dart';

/// Learnease brand palette — ported from the public landing page
/// (`learnease_server/web/static/css/landing.css`) so web and app
/// share one source of truth.
///
/// Every color used in the UI must come from here — never inline.
class AppColors {
  // ── brand greens ──
  static const deepGreen = Color(0xFF125139);
  static const brandDeep = Color(0xFF0E3F2C);
  static const brandDark = Color(0xFF0A2F21);

  // ── gold / accent ──
  static const gold = Color(0xFFE5C961);
  static const goldInk = Color(0xFF6F5A10);
  static const goldSoft = Color(0xFFFAF3DD);

  // ── blue / secondary ──
  static const infoBlue = Color(0xFF2596BE);
  static const infoBlueDeep = Color(0xFF1B7A9C);
  static const infoBlueSoft = Color(0xFFE6F5FA);

  // ── mint / surfaces ──
  static const mint = Color(0xFFF2FCF8);
  static const mintSoft = Color(0xFFFAFDFB);

  // ── semantic neutrals (landing.css variables) ──
  /// --ink: primary text
  static const ink = Color(0xFF0B1220);

  /// --ink-soft: secondary / body text
  static const inkSoft = Color(0xFF334155);

  /// --muted: captions, meta text
  static const muted = Color(0xFF64748B);

  /// --line: borders, dividers, inactive connectors
  static const line = Color(0xFFE2E8F0);

  /// --bg: page / card surface
  static const surface = Color(0xFFFFFFFF);

  /// --bg-soft: tinted surface (mint-50)
  static const surfaceSoft = Color(0xFFFAFDFB);

  /// --bg-tint: chip / highlight background
  static const surfaceTint = Color(0xFFF2FCF8);

  /// Muted text used for inactive step dots, placeholders.
  static const dotInactive = Color(0xFF94A3B8);

  /// Disabled button background.
  static const disabled = Color(0xFFCBD5E1);

  // ── feedback ──
  static const error = Color(0xFFDC2626);
  static const errorBg = Color(0xFFFEF2F2);
  static const errorBorder = Color(0xFFFECACA);
}
