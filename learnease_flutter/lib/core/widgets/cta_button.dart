import 'package:flutter/material.dart';

import '../resources/app_colors.dart';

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
                colors: [Color(0xFF18603F), AppColors.brandDark],
              )
            : null,
        color: onPressed == null ? const Color(0xFFCBD5E1) : null,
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
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
    if (!expanded) return btn;
    return SizedBox(width: double.infinity, child: btn);
  }
}
