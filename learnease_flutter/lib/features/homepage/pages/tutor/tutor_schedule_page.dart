import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'package:learnease_flutter/core/extensions/responsive_ext.dart';
import 'package:learnease_flutter/core/mocks/mock_data.dart';
import 'package:learnease_flutter/core/models/app_session.dart';
import 'package:learnease_flutter/core/navigation/app_router.gr.dart';
import 'package:learnease_flutter/core/resources/app_colors.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';
import 'package:learnease_flutter/core/widgets/home/session_card.dart';

@RoutePage()
class TutorSchedulePage extends StatelessWidget {
  const TutorSchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final todayStart = DateTime(now.year, now.month, now.day);
    final todayEnd = todayStart.add(const Duration(days: 1));
    final weekEnd = todayStart.add(const Duration(days: 7));

    final sessions = MockData.tutorSessions;

    final todaySessions = sessions.where((s) =>
        s.scheduledAt.isAfter(todayStart) && s.scheduledAt.isBefore(todayEnd) && s.status == SessionStatus.live).toList();

    final thisWeekCount = sessions.where((s) =>
        s.scheduledAt.isAfter(todayStart) && s.scheduledAt.isBefore(weekEnd) && s.status != SessionStatus.cancelled).length;

    final liveNowCount = sessions.where((s) => s.status == SessionStatus.live).length;

    final remainingSessions = sessions.where((s) =>
        s.scheduledAt.isAfter(now) && s.status != SessionStatus.cancelled).toList();

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Schedule', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          DateFormat('EEEE, d MMMM yyyy').format(now),
          style: AppTextStyles.body14.copyWith(color: AppColors.muted),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: _StatCard(
                icon: Icons.today_rounded,
                iconColor: AppColors.infoBlue,
                iconBg: AppColors.infoBlueSoft,
                value: '${todaySessions.length}',
                label: 'Today',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.date_range_rounded,
                iconColor: AppColors.deepGreen,
                iconBg: AppColors.mint,
                value: '$thisWeekCount',
                label: 'This Week',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _StatCard(
                icon: Icons.play_circle_fill_rounded,
                iconColor: AppColors.error,
                iconBg: AppColors.errorBg,
                value: '$liveNowCount',
                label: 'Live Now',
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        if (todaySessions.isNotEmpty) ...[
          Text('Today', style: AppTextStyles.label14Bold),
          const SizedBox(height: 12),
          ...todaySessions.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SessionCard(
                session: s,
                onTap: () => context.router.push(WhiteboardShellRoute(sessionId: s.id)),
                trailing: FilledButton(
                  onPressed: () => context.router.push(WhiteboardShellRoute(sessionId: s.id)),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.deepGreen,
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    textStyle: AppTextStyles.buttonText.copyWith(fontSize: 13),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  child: const Text('Join'),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
        ] else ...[
          _EmptyState(
            icon: Icons.event_available_rounded,
            title: 'No live sessions today',
            subtitle: 'You have no sessions scheduled for today',
          ),
          const SizedBox(height: 20),
        ],
        Text('Upcoming', style: AppTextStyles.label14Bold),
        const SizedBox(height: 12),
        if (remainingSessions.isNotEmpty)
          ...remainingSessions.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SessionCard(session: s),
            ),
          )
        else
          _EmptyState(
            icon: Icons.event_repeat_rounded,
            title: 'No upcoming sessions',
            subtitle: 'You have no upcoming sessions scheduled',
          ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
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
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: iconColor, size: 20),
          ),
          const SizedBox(height: 10),
          Text(value, style: AppTextStyles.h1Desktop.copyWith(fontSize: 22)),
          const SizedBox(height: 2),
          Text(label, style: AppTextStyles.body14.copyWith(color: AppColors.muted)),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _EmptyState({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 40, color: AppColors.dotInactive),
          const SizedBox(height: 12),
          Text(title, style: AppTextStyles.label14Bold.copyWith(color: AppColors.inkSoft)),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: AppTextStyles.body14.copyWith(color: AppColors.muted),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
