import 'package:flutter/material.dart';

/// Elevation tokens ported from the landing page (`landing.css`):
/// `--shadow-sm` and `--shadow-lg` (brand-tinted, not neutral grey).
///
/// Every shadow in the UI must come from here — never inline.
class AppShadows {
  AppShadows._();

  static const shadowSm = [
    BoxShadow(
      color: Color(0x47102F21),
      blurRadius: 24,
      spreadRadius: -12,
      offset: Offset(0, 8),
    ),
  ];

  static const shadowLg = [
    BoxShadow(
      color: Color(0x660A2F21),
      blurRadius: 60,
      spreadRadius: -24,
      offset: Offset(0, 24),
    ),
  ];
}
