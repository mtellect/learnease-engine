import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../providers/rating_provider.dart';

/// Lets a student rate a class (POC ch.7.2). Individual raters stay hidden;
/// only the aggregate is ever shown back.
Future<void> showRateClassDialog(
  BuildContext context, {
  required String sessionId,
  required String tutorId,
  RatingTarget targetType = RatingTarget.classSession,
}) async {
  var stars = 5;
  final commentController = TextEditingController();

  final submit = await showDialog<bool>(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setState) => AlertDialog(
        title: const Text('Rate this class'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: List.generate(5, (i) {
                final value = i + 1;
                return IconButton(
                  onPressed: () => setState(() => stars = value),
                  icon: Icon(
                    value <= stars
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: AppColors.gold,
                  ),
                );
              }),
            ),
            TextField(
              controller: commentController,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Comment (optional)',
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Your name stays private — only the average is shared.',
              style: AppTextStyles.tileMeta,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: const Text('Submit'),
          ),
        ],
      ),
    ),
  );

  if (submit != true || !context.mounted) return;
  await context.read<RatingProvider>().submit(
    targetType: targetType,
    targetId: sessionId,
    tutorId: tutorId,
    stars: stars,
    comment: commentController.text.trim().isEmpty
        ? null
        : commentController.text.trim(),
  );
  if (!context.mounted) return;
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(const SnackBar(content: Text('Thanks for your rating!')));
}
