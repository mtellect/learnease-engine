import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/app_session.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/home/session_card.dart';

@RoutePage()
class StudentTodayPage extends StatelessWidget {
  const StudentTodayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final todaySessions = MockData.studentSessions.where((s) =>
        s.scheduledAt.year == now.year &&
        s.scheduledAt.month == now.month &&
        s.scheduledAt.day == now.day);

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text(
          'Today',
          style: context.headingLarge,
        ),
        const SizedBox(height: 8),
        Text(
          '${_greeting()}, here\'s what\'s on your schedule today.',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        if (todaySessions.isEmpty) ...[
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Icon(Icons.free_cancellation, size: 48, color: AppColors.inkSoft),
                const SizedBox(height: 12),
                Text('No classes scheduled today', style: AppTextStyles.tileTitle),
                const SizedBox(height: 4),
                Text(
                  'Enjoy your free day!',
                  style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
                ),
              ],
            ),
          ),
        ] else
          ...todaySessions.map((s) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SessionCard(
                  session: s,
                  onTap: s.status == SessionStatus.live
                      ? () => context.router.push(WhiteboardShellRoute(sessionId: s.id))
                      : null,
                ),
              )),
      ],
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}
