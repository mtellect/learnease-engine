import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentReportsPage extends StatelessWidget {
  const AgentReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Reports', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Agency performance and analytics',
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
              Icon(Icons.analytics_outlined, size: 48, color: AppColors.inkSoft),
              const SizedBox(height: 12),
              Text('Reports coming soon', style: AppTextStyles.tileTitle),
              const SizedBox(height: 4),
              Text(
                'Analytics will be available once you have data.',
                style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
