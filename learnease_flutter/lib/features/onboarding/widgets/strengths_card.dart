import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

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
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 4),
            Text(
              '${assessment.booking.subject.name} demo with ${assessment.booking.tutor.name}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const Divider(height: 24),
            Text(
              'Strengths spotted',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            for (final strength in assessment.strengths)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.star_outline, size: 18),
                    const SizedBox(width: 8),
                    Expanded(child: Text(strength)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
