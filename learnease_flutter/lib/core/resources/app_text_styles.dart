import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Centralised text styles for the Learnease app.
///
/// Access via the [TextStyleExt] context extension:
/// ```dart
/// Text('Hello', style: context.textStyle14)
/// ```
///
/// Every text style in the app must be defined here — never inline.
class AppTextStyles {
  AppTextStyles._();

  // ── eyebrow (uppercase, letter-spaced) ──

  static const eyebrow = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w800,
    letterSpacing: 0.1,
    color: AppColors.deepGreen,
  );

  // ── headings ──

  static const h1Desktop = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.02,
  );

  static const h1Tablet = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.02,
  );

  static const h1Mobile = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w800,
    color: AppColors.ink,
    letterSpacing: -0.02,
  );

  // ── body / subtitle ──

  static const body15 = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
    height: 1.5,
  );

  static const body14 = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
    height: 1.5,
  );

  // ── labels / chips ──

  static const label14Bold = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
  );

  static const label13 = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
  );

  static const label13Bold = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
  );

  static const label11Bold = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w800,
  );

  // ── step dots ──

  static const stepDot = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w800,
  );

  static const stepDotSmall = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w800,
  );

  static const stepLabel = TextStyle(
    fontSize: 10,
    fontWeight: FontWeight.w600,
  );

  // ── top bar ──

  static const topBarTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.01,
  );

  static const topBarTitleMobile = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
    letterSpacing: -0.01,
  );

  // ── card / tile meta ──

  static const tileTitle = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
  );

  static const tileMeta = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.muted,
  );

  static const tileMetaError = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.error,
  );

  // ── reason / check-list text ──

  static const reasonText = TextStyle(
    fontSize: 13,
    color: AppColors.brandDeep,
    height: 1.4,
  );

  // ── summary row ──

  static const summaryLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.muted,
  );

  static const summaryValue = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: AppColors.ink,
  );

  // ── error banner ──

  static const errorText = TextStyle(
    fontSize: 14,
    color: AppColors.error,
    fontWeight: FontWeight.w600,
  );

  // ── button text ──

  static const buttonText = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w700,
    color: Colors.white,
  );

  static const chipText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
  );

  static const chipBadge = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w800,
    color: AppColors.goldInk,
  );
}

/// Context extension for quick access to [AppTextStyles].
///
/// Usage:
/// ```dart
/// Text('Hello', style: context.textStyle14)
/// Text('Title', style: context.headingLarge)
/// ```
extension TextStyleExt on BuildContext {
  TextStyle get textStyle12 => AppTextStyles.eyebrow;
  TextStyle get textStyle14 => AppTextStyles.body14;
  TextStyle get textStyle15 => AppTextStyles.body15;

  TextStyle get headingLarge {
    final w = MediaQuery.sizeOf(this).width;
    if (w <= 640) return AppTextStyles.h1Mobile;
    if (w <= 960) return AppTextStyles.h1Tablet;
    return AppTextStyles.h1Desktop;
  }
}
