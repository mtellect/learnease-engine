import 'package:flutter/material.dart';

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
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0A2F21).withValues(alpha: 0.08),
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
