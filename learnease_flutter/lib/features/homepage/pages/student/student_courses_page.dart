import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/home/session_card.dart';

@RoutePage()
class StudentCoursesPage extends StatelessWidget {
  const StudentCoursesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final courses = MockData.studentSessions
        .map((s) => s.subject)
        .toSet()
        .toList();

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('My Courses', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'All enrolled subjects and upcoming sessions',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        if (courses.isEmpty)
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
                Text('No courses yet', style: AppTextStyles.tileTitle),
                const SizedBox(height: 4),
                Text(
                  'Book a free demo to get started!',
                  style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
        ...MockData.studentSessions.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SessionCard(session: s),
            )),
      ],
    );
  }
}
