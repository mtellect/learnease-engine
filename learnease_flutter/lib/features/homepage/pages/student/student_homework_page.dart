import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/home/take_home_card.dart';

@RoutePage()
class StudentHomeworkPage extends StatelessWidget {
  const StudentHomeworkPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Homework', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Assignments and quizzes from your tutors',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        if (MockData.studentTakeHomes.isEmpty)
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Icon(Icons.assignment_outlined, size: 48, color: AppColors.inkSoft),
                const SizedBox(height: 12),
                Text('No homework yet', style: AppTextStyles.tileTitle),
                const SizedBox(height: 4),
                Text(
                  'Your tutor will assign work soon.',
                  style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
                ),
              ],
            ),
          )
        else
          ...MockData.studentTakeHomes.map((th) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: TakeHomeCard(takeHome: th),
              )),
      ],
    );
  }
}
