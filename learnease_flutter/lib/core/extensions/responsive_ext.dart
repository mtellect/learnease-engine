import 'package:flutter/material.dart';

/// Responsive breakpoints matching the landing page CSS media queries.
///
/// - desktop: > 960px  (multi-column layouts, full spacing)
/// - tablet:  641–960px (single-column, reduced spacing)
/// - mobile:  ≤ 640px  (compact, no labels, minimal padding)
extension ResponsiveExt on BuildContext {
  double get _width => MediaQuery.sizeOf(this).width;

  /// True when width ≤ 640px (mobile breakpoint from landing.css).
  bool get isMobile => _width <= 640;

  /// True when width ≤ 960px (tablet breakpoint from landing.css).
  bool get isTablet => _width <= 960;

  /// True when width > 960px (desktop).
  bool get isDesktop => _width > 960;

  /// Horizontal page padding that scales with breakpoint.
  double get pagePadding => isMobile ? 16 : isTablet ? 24 : 28;

  /// Max content width (matches landing `--max: 1120px`).
  double get maxContentWidth => 1120;

  /// Heading font size scaled by breakpoint.
  double get headingLarge => isMobile ? 20 : isTablet ? 22 : 24;

  /// Body / subtitle font size scaled by breakpoint.
  double get bodySize => isMobile ? 14 : 15;
}

/// Convenience widget that rebuilds when the responsive breakpoint changes.
/// Use this to wrap any subtree that needs to respond to width changes.
class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, bool isMobile, bool isTablet) builder;

  const ResponsiveBuilder({super.key, required this.builder});

  @override
  Widget build(BuildContext context) {
    return builder(context, context.isMobile, context.isTablet);
  }
}
