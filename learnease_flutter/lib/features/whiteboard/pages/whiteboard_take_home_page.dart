import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

/// Take-home handoff during live session.
@RoutePage()
class WhiteboardTakeHomePage extends StatelessWidget {
  const WhiteboardTakeHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.assignment_outlined, size: 48, color: AppColors.muted),
            const SizedBox(height: 12),
            Text('Take-Home Handoff', style: AppTextStyles.topBarTitle),
            const SizedBox(height: 8),
            Text(
              'Assign or review take-home work during the session.',
              style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
            ),
          ],
        ),
      ),
    );
  }
}
