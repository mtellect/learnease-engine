import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentTutorsPage extends StatelessWidget {
  const AgentTutorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Tutors', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Manage your assigned tutors',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(Icons.school_outlined, size: 48, color: AppColors.inkSoft),
              const SizedBox(height: 12),
              Text('No tutors assigned', style: AppTextStyles.tileTitle),
              const SizedBox(height: 4),
              Text(
                'Invite tutors to join your agency.',
                style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
