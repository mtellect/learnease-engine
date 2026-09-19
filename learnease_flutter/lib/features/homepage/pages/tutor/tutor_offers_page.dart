import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class TutorOffersPage extends StatelessWidget {
  const TutorOffersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Offers', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Accept or decline new tutoring requests',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        _OfferCard(
          studentName: 'Emily Johnson',
          subject: 'Advanced Mathematics',
          proposedTime: 'Tuesday, Sep 23 · 3:00 PM – 4:30 PM',
          onAccept: () {},
          onDecline: () {},
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surfaceSoft,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            children: [
              Icon(Icons.inbox_outlined, size: 48, color: AppColors.dotInactive),
              const SizedBox(height: 12),
              Text('No more pending offers', style: AppTextStyles.tileTitle),
              const SizedBox(height: 4),
              Text(
                'New requests will appear here.',
                style: AppTextStyles.body14.copyWith(color: AppColors.muted),
              ),
            ],
          ),
        ),
      ],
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
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {},
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: AppColors.deepGreen,
                    child: Text(
                      studentName[0],
                      style: AppTextStyles.buttonText.copyWith(fontSize: 16),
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
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceTint,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.schedule, size: 16, color: AppColors.deepGreen),
                    const SizedBox(width: 8),
                    Text(proposedTime, style: AppTextStyles.label13Bold),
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
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Decline'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: onAccept,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.deepGreen,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Accept'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
