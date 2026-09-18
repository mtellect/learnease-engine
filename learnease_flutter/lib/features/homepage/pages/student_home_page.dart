import 'package:flutter/material.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

class StudentHomePage extends StatelessWidget {
  const StudentHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome to Learnease', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Book a free demo, browse subjects, or view your upcoming classes.',
          style: context.textStyle14.copyWith(color: AppColors.inkSoft),
        ),
      ],
    );
  }
}
