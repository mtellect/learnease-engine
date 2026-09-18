import 'package:flutter/material.dart';

import '../../../core/resources/app_colors.dart';

/// Branded step progress indicator — numbered dots with labels,
/// matching the landing page design language (deep green active,
/// gradient bar, pill shape).
class WizardStepProgress extends StatelessWidget {
  static const labels = ['Child & subject', 'Tutor', 'Time', 'Confirm'];

  final int activeIndex;

  const WizardStepProgress({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 0),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            _StepDot(
              number: i + 1,
              label: labels[i],
              active: i == activeIndex,
              done: i < activeIndex,
            ),
            if (i < labels.length - 1)
              Expanded(
                child: Container(
                  height: 2,
                  margin: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(1),
                    gradient: i < activeIndex
                        ? const LinearGradient(
                            colors: [AppColors.deepGreen, AppColors.infoBlue],
                          )
                        : null,
                    color: i < activeIndex ? null : const Color(0xFFE2E8F0),
                  ),
                ),
              ),
          ],
        ],
      ),
    );
  }
}

class _StepDot extends StatelessWidget {
  final int number;
  final String label;
  final bool active;
  final bool done;

  const _StepDot({
    required this.number,
    required this.label,
    required this.active,
    required this.done,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = active || done ? AppColors.deepGreen : const Color(0xFFE2E8F0);
    final textColor = active || done ? Colors.white : const Color(0xFF94A3B8);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: bgColor,
            boxShadow: active
                ? [
                    BoxShadow(
                      color: AppColors.deepGreen.withValues(alpha: 0.35),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: done
                ? const Icon(Icons.check_rounded, size: 14, color: Colors.white)
                : Text(
                    '$number',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: textColor,
                    ),
                  ),
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: active ? FontWeight.w700 : FontWeight.w600,
            color: active ? AppColors.deepGreen : const Color(0xFF94A3B8),
          ),
        ),
      ],
    );
  }
}
