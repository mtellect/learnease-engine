import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentPayoutsPage extends StatelessWidget {
  const AgentPayoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Payouts', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Your earnings and withdrawal history',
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Available Balance', style: AppTextStyles.tileTitle),
              const SizedBox(height: 8),
              Text(
                'ZMW 0.00',
                style: AppTextStyles.h1Desktop.copyWith(
                  color: AppColors.deepGreen,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Text('Payout History', style: AppTextStyles.tileTitle),
              const SizedBox(height: 12),
              Text(
                'No payouts yet.',
                style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
