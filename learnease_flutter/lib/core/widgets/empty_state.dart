import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_text_styles.dart';

/// Friendly placeholder shown when a list has no items yet.
///
/// The icon + title form matches the landing page empty-section language.
/// Existing `EmptyState(message: ...)` call sites keep working unchanged.
class EmptyState extends StatelessWidget {
  final String message;
  final IconData? icon;
  final String? title;

  const EmptyState({
    super.key,
    required this.message,
    this.icon,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: AppColors.surfaceTint,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.line),
                ),
                child: Icon(icon, size: 32, color: AppColors.deepGreen),
              ),
              const SizedBox(height: 16),
            ],
            if (title != null) ...[
              Text(
                title!,
                style: AppTextStyles.tileTitle,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
            ],
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.body14,
            ),
          ],
        ),
      ),
    );
  }
}
