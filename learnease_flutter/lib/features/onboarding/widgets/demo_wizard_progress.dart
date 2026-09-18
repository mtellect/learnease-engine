import 'package:flutter/material.dart';

/// Shared wizard chrome: "Step X of 4" label, step titles, progress dots.
class DemoWizardProgress extends StatelessWidget {
  static const steps = ['Child & subject', 'Tutor', 'Time', 'Confirm'];

  final int activeIndex;

  const DemoWizardProgress({super.key, required this.activeIndex});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Step ${activeIndex + 1} of ${steps.length} · ${steps[activeIndex]}',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              for (var i = 0; i < steps.length; i++)
                Expanded(
                  child: Container(
                    height: 4,
                    margin: EdgeInsets.only(
                      right: i == steps.length - 1 ? 0 : 6,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2),
                      color: i <= activeIndex
                          ? colors.primary
                          : colors.surfaceContainerHighest,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
