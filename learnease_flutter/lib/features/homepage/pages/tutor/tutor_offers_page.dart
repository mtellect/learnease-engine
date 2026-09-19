import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';

@RoutePage()
class TutorOffersPage extends StatelessWidget {
  const TutorOffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            const PageHeader(
              eyebrow: '1 pending',
              title: 'Offers',
              subtitle: 'Accept or decline new tutoring requests',
            ),
            const SizedBox(height: 20),
            HoverLift(
              child: _OfferCard(
                studentName: 'Emily Johnson',
                subject: 'Advanced Mathematics',
                proposedTime: 'Tuesday, Sep 23 · 3:00 PM – 4:30 PM',
                onAccept: () {},
                onDecline: () {},
              ),
            ),
            const SizedBox(height: 16),
            const EmptyState(
              icon: Icons.inbox_outlined,
              title: 'No more pending offers',
              message: 'New requests will appear here.',
            ),
          ],
        ),
      ),
    );
  }
}

class _OfferCard extends StatelessWidget {
  final String studentName;
  final String subject;
  final String proposedTime;
  final VoidCallback onAccept;
  final VoidCallback onDecline;

  const _OfferCard({
    required this.studentName,
    required this.subject,
    required this.proposedTime,
    required this.onAccept,
    required this.onDecline,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
          boxShadow: AppShadows.shadowSm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.deepGreen.withValues(alpha: 0.1),
                  child: Text(
                    studentName[0],
                    style: AppTextStyles.buttonText.copyWith(
                      fontSize: 16,
                      color: AppColors.deepGreen,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(studentName, style: AppTextStyles.tileTitle),
                      const SizedBox(height: 2),
                      Text(subject, style: AppTextStyles.tileMeta),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.goldSoft,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    'New',
                    style: AppTextStyles.label11Bold.copyWith(
                      color: AppColors.goldInk,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceTint,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.schedule,
                    size: 16,
                    color: AppColors.deepGreen,
                  ),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      proposedTime,
                      style: AppTextStyles.label13Bold,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: onDecline,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: const StadiumBorder(),
                    ),
                    child: const Text('Decline'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton(
                    onPressed: onAccept,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.deepGreen,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    child: const Text('Accept'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
