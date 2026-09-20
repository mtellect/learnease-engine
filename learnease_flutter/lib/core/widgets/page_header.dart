import 'package:flutter/material.dart';

import '../resources/app_text_styles.dart';

/// Landing-style page header: eyebrow + title + subtitle + optional
/// control row (filter chips, tabs, search) via [bottom].
///
/// Matches the public landing page section rhythm — one call replaces the
/// title block plus control row previously duplicated on every screen.
class PageHeader extends StatelessWidget {
  final String title;
  final String? eyebrow;
  final String? subtitle;
  final Widget? bottom;

  /// Optional widget shown above the eyebrow — e.g. a back button on a
  /// detail view that renders inside a shell.
  final Widget? leading;

  const PageHeader({
    super.key,
    required this.title,
    this.eyebrow,
    this.subtitle,
    this.bottom,
    this.leading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (leading != null) ...[
          leading!,
          const SizedBox(height: 8),
        ],
        if (eyebrow != null) ...[
          Text(
            eyebrow!.toUpperCase(),
            style: AppTextStyles.eyebrow,
          ),
          const SizedBox(height: 6),
        ],
        Text(title, style: context.headingLarge),
        if (subtitle != null) ...[
          const SizedBox(height: 8),
          Text(subtitle!, style: AppTextStyles.body14),
        ],
        if (bottom != null) ...[
          const SizedBox(height: 20),
          bottom!,
        ],
      ],
    );
  }
}
