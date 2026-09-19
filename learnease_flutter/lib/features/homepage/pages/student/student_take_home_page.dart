import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/home/take_home_card.dart';

@RoutePage()
class StudentTakeHomePage extends StatelessWidget {
  const StudentTakeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Take-Home Work', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Assignments and quizzes from your tutors',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        ...MockData.studentTakeHomes.map((th) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TakeHomeCard(takeHome: th),
            )),
      ],
    );
  }
}
