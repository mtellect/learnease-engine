import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

/// Ranked tutor card with transparent score reasons (spec 5.2: no black box).
class TutorCard extends StatelessWidget {
  final DemoTutor tutor;
  final int rank;
  final bool selected;
  final VoidCallback? onSelect;

  const TutorCard({
    super.key,
    required this.tutor,
    required this.rank,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Card(
      color: selected ? colors.primaryContainer : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(child: Text(tutor.name[0])),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '#$rank ${tutor.name}',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, size: 14),
                          const SizedBox(width: 4),
                          Text(tutor.rating.toStringAsFixed(1)),
                        ],
                      ),
                    ],
                  ),
                ),
                FilledButton.tonal(
                  onPressed: onSelect,
                  child: Text(selected ? 'Selected' : 'Choose'),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final reason in tutor.reasons)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  children: [
                    const Icon(Icons.check, size: 14),
                    const SizedBox(width: 6),
                    Expanded(child: Text(reason.text)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
