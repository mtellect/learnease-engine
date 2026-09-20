import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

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
    return Card(
      color: selected ? AppColors.infoBlueSoft : null,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppColors.deepGreen,
                  child: Text(
                    tutor.name[0],
                    style: AppTextStyles.label14Bold.copyWith(
                      color: AppColors.surface,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '#$rank ${tutor.name}',
                        style: AppTextStyles.tileTitle,
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.star,
                            size: 14,
                            color: AppColors.gold,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            tutor.rating.toStringAsFixed(1),
                            style: AppTextStyles.label13Bold,
                          ),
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
                    const Icon(
                      Icons.check,
                      size: 14,
                      color: AppColors.deepGreen,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(reason.text, style: AppTextStyles.tileMeta),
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
