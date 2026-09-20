import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

/// Parent-visible post-demo outcome: sanitized strengths only (Q9).
/// Full tutor notes are agent-only and must never render here.
class StrengthsCard extends StatelessWidget {
  final DemoAssessmentView assessment;

  const StrengthsCard({super.key, required this.assessment});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              assessment.headline,
              style: AppTextStyles.h1Desktop.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 4),
            Text(
              '${assessment.booking.subject.name} demo with ${assessment.booking.tutor.name}',
              style: AppTextStyles.body15,
            ),
            const Divider(height: 24, color: AppColors.line),
            Text('Strengths spotted', style: AppTextStyles.tileTitle),
            const SizedBox(height: 8),
            for (final strength in assessment.strengths)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.star_outline,
                      size: 18,
                      color: AppColors.gold,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(strength, style: AppTextStyles.body15),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
