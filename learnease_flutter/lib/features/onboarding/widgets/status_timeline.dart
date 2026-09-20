import 'package:flutter/material.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

/// Static booked-demo timeline: booked → reminders → class → outcome.
class StatusTimeline extends StatelessWidget {
  const StatusTimeline({super.key});

  static const _steps = [
    ('Booked', 'Tutor notified, 4h accept window'),
    ('Reminders', 'Email + push before class'),
    ('Live class', 'Join from the browser link'),
    ('Outcome', 'Tutor files assessment, you see strengths'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < _steps.length; i++)
          ListTile(
            leading: CircleAvatar(
              radius: 14,
              backgroundColor: AppColors.deepGreen,
              child: Text(
                '${i + 1}',
                style: AppTextStyles.stepDotSmall.copyWith(
                  color: AppColors.surface,
                ),
              ),
            ),
            title: Text(_steps[i].$1, style: AppTextStyles.label14Bold),
            subtitle: Text(_steps[i].$2, style: AppTextStyles.tileMeta),
            dense: true,
          ),
      ],
    );
  }
}
