import 'package:flutter/material.dart';

import '../resources/app_colors.dart';
import '../resources/app_text_styles.dart';

/// Primary call-to-action button — matches the landing page `.btn-primary`
/// style: gradient green, pill shape, drop shadow.
class LearneaseButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool expanded;
  final bool isLoading;
  final bool isEnabled;

  const LearneaseButton({
    super.key,
    required this.label,
    this.onPressed,
    this.expanded = true,
    this.isLoading = false,
    this.isEnabled = true,
  });

  bool get _enabled => isEnabled && !isLoading && onPressed != null;

  @override
  Widget build(BuildContext context) {
    final btn = DecoratedBox(
      decoration: BoxDecoration(
        gradient: _enabled
            ? const LinearGradient(
                colors: [AppColors.brandDeep, AppColors.brandDark],
              )
            : null,
        color: _enabled ? null : AppColors.disabled,
        borderRadius: BorderRadius.circular(999),
        boxShadow: _enabled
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
          onTap: _enabled ? onPressed : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 28),
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.surface,
                      ),
                    )
                  : Text(label, style: AppTextStyles.buttonText),
            ),
          ),
        ),
      ),
    );
    if (!expanded) return btn;
    return SizedBox(width: double.infinity, child: btn);
  }
}
