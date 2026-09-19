import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/app_session.dart';
import '../../../../core/models/take_home.dart';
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
    final todaySessions = MockData.studentSessions
        .where((s) =>
            s.scheduledAt.year == now.year &&
            s.scheduledAt.month == now.month &&
            s.scheduledAt.day == now.day)
        .toList();

    final pendingHomework =
        MockData.studentTakeHomes.where((th) => th.status == TakeHomeStatus.pending).length;

    final liveNow =
        MockData.studentSessions.where((s) => s.status == SessionStatus.live).length;

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Today', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          '${_greeting()}, here is what is on your schedule today.',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.video_camera_front_outlined,
                iconBg: AppColors.deepGreen.withValues(alpha: 0.1),
                iconColor: AppColors.deepGreen,
                value: '${todaySessions.length}',
                label: "Today's Sessions",
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.pending_actions_outlined,
                iconBg: AppColors.goldSoft,
                iconColor: AppColors.goldInk,
                value: '$pendingHomework',
                label: 'Pending Homework',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.circle,
                iconBg: AppColors.errorBg,
                iconColor: AppColors.error,
                value: '$liveNow',
                label: 'Live Now',
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Text('Schedule', style: AppTextStyles.tileTitle),
        const SizedBox(height: 16),
        if (todaySessions.isEmpty)
          _EmptyState()
        else
          ...todaySessions.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SessionCard(
                session: s,
                onTap: s.status == SessionStatus.live
                    ? () => context.router.push(WhiteboardShellRoute(sessionId: s.id))
                    : null,
                trailing: s.status == SessionStatus.live
                    ? FilledButton(
                        onPressed: () =>
                            context.router.push(WhiteboardShellRoute(sessionId: s.id)),
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.deepGreen,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        child: const Text('Join'),
                      )
                    : null,
              ),
            ),
          ),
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

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconBg;
  final Color iconColor;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconBg,
    required this.iconColor,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: iconColor, size: 18),
          ),
          const SizedBox(height: 12),
          Text(
            value,
            style: AppTextStyles.h1Desktop.copyWith(fontSize: 18),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.tileMeta),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 48),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.free_cancellation_outlined,
              size: 56,
              color: AppColors.muted,
            ),
            const SizedBox(height: 16),
            Text(
              'No classes scheduled today',
              style: AppTextStyles.tileTitle,
            ),
            const SizedBox(height: 8),
            Text(
              'Enjoy your free day!',
              style: AppTextStyles.body14.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}
