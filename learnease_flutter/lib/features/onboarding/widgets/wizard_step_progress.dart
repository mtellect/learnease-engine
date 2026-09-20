import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

/// Branded step progress indicator — numbered dots with labels,
/// matching the landing page design language (deep green active,
/// gradient bar, pill shape). On mobile the text labels are hidden
/// to save space (just dots + connectors).
class WizardStepProgress extends StatelessWidget {
  final List<String> labels;
  final int activeIndex;

  const WizardStepProgress({
    super.key,
    required this.labels,
    required this.activeIndex,
  });

  @override
  Widget build(BuildContext context) {
    final showLabels = !context.isMobile;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: context.pagePadding),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            _StepDot(
              number: i + 1,
              label: labels[i],
              active: i == activeIndex,
              done: i < activeIndex,
              showLabel: showLabels,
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
                    color: i < activeIndex ? null : AppColors.line,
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
  final bool showLabel;

  const _StepDot({
    required this.number,
    required this.label,
    required this.active,
    required this.done,
    required this.showLabel,
  });

  @override
  Widget build(BuildContext context) {
    final bgColor = active || done ? AppColors.deepGreen : AppColors.line;
    final textColor = active || done ? Colors.white : AppColors.dotInactive;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: showLabel ? 28 : 24,
          height: showLabel ? 28 : 24,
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
                ? Icon(
                    Icons.check_rounded,
                    size: showLabel ? 14 : 12,
                    color: Colors.white,
                  )
                : Text(
                    '$number',
                    style:
                        (showLabel
                                ? AppTextStyles.stepDot
                                : AppTextStyles.stepDotSmall)
                            .copyWith(color: textColor),
                  ),
          ),
        ),
        if (showLabel) ...[
          const SizedBox(height: 4),
          Text(
            label,
            style: AppTextStyles.stepLabel.copyWith(
              fontWeight: active ? FontWeight.w700 : FontWeight.w600,
              color: active ? AppColors.deepGreen : AppColors.dotInactive,
            ),
          ),
        ],
      ],
    );
  }
}
