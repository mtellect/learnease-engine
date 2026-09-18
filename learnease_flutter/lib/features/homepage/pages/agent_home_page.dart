import 'package:flutter/material.dart';

import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

class AgentHomePage extends StatelessWidget {
  const AgentHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Welcome, Agent', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'Manage your tutors, students, and academy from here.',
          style: context.textStyle14.copyWith(color: AppColors.inkSoft),
        ),
      ],
    );
  }
}
