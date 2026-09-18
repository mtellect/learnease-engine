import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_text_styles.dart';

/// Primary call-to-action button — matches the landing page `.btn-primary`
/// style: gradient green, pill shape, drop shadow.
class LearneaseButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool expanded;

  const LearneaseButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.expanded = true,
  });

  @override
  Widget build(BuildContext context) {
    final btn = DecoratedBox(
      decoration: BoxDecoration(
        gradient: onPressed != null
            ? const LinearGradient(
                colors: [AppColors.brandDeep, AppColors.brandDark],
              )
            : null,
        color: onPressed == null ? AppColors.disabled : null,
        borderRadius: BorderRadius.circular(999),
        boxShadow: onPressed != null
            ? [
                BoxShadow(
                  color: AppColors.deepGreen.withValues(alpha: 0.55),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(999),
          onTap: onPressed,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 28),
            child: Center(
              child: Text(label, style: AppTextStyles.buttonText),
            ),
          ),
        ),
      ),
    );
    if (!expanded) return btn;
    return SizedBox(width: double.infinity, child: btn);
  }
}
