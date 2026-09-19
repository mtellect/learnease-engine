import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/app_session.dart';
import '../../../../core/models/take_home.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/home/session_card.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/live_session_hero.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/stat_card.dart';

@RoutePage()
class StudentTodayPage extends StatelessWidget {
  const StudentTodayPage({super.key});

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final todaySessions =
        MockData.studentSessions
            .where(
              (s) =>
                  s.scheduledAt.year == now.year &&
                  s.scheduledAt.month == now.month &&
                  s.scheduledAt.day == now.day,
            )
            .toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

    final liveSessions = todaySessions
        .where((s) => s.status == SessionStatus.live)
        .toList();
    final upcomingSessions = todaySessions
        .where((s) => s.status == SessionStatus.upcoming)
        .toList();

    final pendingHomework = MockData.studentTakeHomes
        .where((th) => th.status == TakeHomeStatus.pending)
        .length;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: DateFormat('EEEE, d MMMM').format(now),
              title: 'Today',
              subtitle:
                  '${_greeting()}, here is what is on your schedule today.',
            ),
            if (liveSessions.isNotEmpty) ...[
              const SizedBox(height: 20),
              LiveSessionHero(session: liveSessions.first),
            ] else if (upcomingSessions.isNotEmpty) ...[
              const SizedBox(height: 20),
              LiveSessionHero(session: upcomingSessions.first, isLive: false),
            ],
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                const spacing = 12.0;
                final cardWidth = (constraints.maxWidth - spacing * 2) / 3;
                return Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.video_camera_front_outlined,
                        iconBackground: AppColors.deepGreen.withValues(
                          alpha: 0.1,
                        ),
                        iconColor: AppColors.deepGreen,
                        value: '${todaySessions.length}',
                        label: "Today's Sessions",
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.pending_actions_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '$pendingHomework',
                        label: 'Pending Homework',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.circle,
                        iconBackground: AppColors.errorBg,
                        iconColor: AppColors.error,
                        value: '${liveSessions.length}',
                        label: 'Live Now',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 28),
            if (todaySessions.isEmpty)
              const EmptyState(
                icon: Icons.free_cancellation_outlined,
                title: 'No classes scheduled today',
                message: 'Enjoy your free day!',
              )
            else ...[
              if (liveSessions.isNotEmpty) ...[
                const SectionLabel('Live now'),
                const SizedBox(height: 12),
                ...liveSessions.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: HoverLift(
                      child: SessionCard(
                        session: s,
                        onTap: () => context.router.push(
                          WhiteboardShellRoute(sessionId: s.id),
                        ),
                        trailing: JoinSessionButton(sessionId: s.id),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
              if (upcomingSessions.isNotEmpty) ...[
                const SectionLabel('Upcoming'),
                const SizedBox(height: 12),
                ...upcomingSessions.map(
                  (s) => Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: HoverLift(child: SessionCard(session: s)),
                  ),
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
}
