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
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(Icons.inbox_outlined, size: 48, color: AppColors.inkSoft),
              const SizedBox(height: 12),
              Text('No pending offers', style: AppTextStyles.tileTitle),
              const SizedBox(height: 4),
              Text(
                'New requests will appear here.',
                style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
