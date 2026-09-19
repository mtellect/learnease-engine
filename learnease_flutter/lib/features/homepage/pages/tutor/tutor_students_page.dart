import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/extensions/responsive_ext.dart';
import 'package:learnease_flutter/core/resources/app_colors.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';
 
@RoutePage()
class TutorStudentsPage extends StatelessWidget {
  const TutorStudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Students', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Your enrolled students',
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
              Icon(Icons.people_outline, size: 48, color: AppColors.inkSoft),
              const SizedBox(height: 12),
              Text('No students yet', style: AppTextStyles.tileTitle),
              const SizedBox(height: 4),
              Text(
                'Students will appear here once enrolled.',
                style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
