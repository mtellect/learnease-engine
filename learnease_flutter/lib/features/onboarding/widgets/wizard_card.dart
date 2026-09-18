import 'package:flutter/material.dart';

import '../../../core/resources/app_colors.dart';

/// Branded card container matching the landing page `.booking-card` /
/// `.split-card` style: white surface, subtle border, large radius, shadow.
class WizardCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const WizardCard({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.line),
        boxShadow: [
          BoxShadow(
            color: AppColors.brandDark.withValues(alpha: 0.08),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: padding ?? const EdgeInsets.all(22),
      child: child,
    );
  }
}
