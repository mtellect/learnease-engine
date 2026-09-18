import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';

/// Branded top bar for the demo wizard — mirrors the landing page header
/// style: frosted glass, logo, back button, title. Responsive padding
/// scales with breakpoint.
class WizardTopBar extends StatelessWidget {
  final VoidCallback? onBack;
  final String title;

  const WizardTopBar({super.key, required this.onBack, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.88),
        border: const Border(
          bottom: BorderSide(color: Color(0xFFE2E8F0)),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.pagePadding,
            vertical: context.isMobile ? 10 : 12,
          ),
          child: Row(
            children: [
              if (onBack != null)
                GestureDetector(
                  onTap: onBack,
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: AppColors.mint,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.deepGreen.withValues(alpha: 0.15),
                      ),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 16,
                      color: AppColors.deepGreen,
                    ),
                  ),
                )
              else
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    'assets/images/learnease-logo.jpg',
                    width: 32,
                    height: 32,
                  ),
                ),
              const SizedBox(width: 12),
              Text(
                title,
                style: TextStyle(
                  fontSize: context.isMobile ? 15 : 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                  letterSpacing: -0.01,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
