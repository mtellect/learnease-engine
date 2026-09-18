import 'package:flutter/material.dart';

import '../../../core/resources/app_colors.dart';

/// Gradient avatar circle matching the landing page `.avatar` style.
class WizardAvatar extends StatelessWidget {
  final String letter;
  final double size;

  const WizardAvatar({super.key, required this.letter, this.size = 44});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.deepGreen, AppColors.infoBlue],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepGreen.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Text(
          letter.toUpperCase(),
          style: TextStyle(
            fontSize: size * 0.38,
            fontWeight: FontWeight.w800,
            color: AppColors.surface,
          ),
        ),
      ),
    );
  }
}
