import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/app_session.dart';
import '../../../../core/models/take_home.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/home/session_card.dart';
import '../../../../core/widgets/hover_lift.dart';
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
              _HeroBanner(session: liveSessions.first),
            ] else if (upcomingSessions.isNotEmpty) ...[
              const SizedBox(height: 20),
              _HeroBanner(session: upcomingSessions.first, isLive: false),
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
                        trailing: _JoinButton(sessionId: s.id),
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

/// Landing-style gradient hero for the live / next class.
class _HeroBanner extends StatelessWidget {
  final AppSession session;
  final bool isLive;

  const _HeroBanner({required this.session, this.isLive = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF18603F), AppColors.brandDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: AppShadows.shadowLg,
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isLive
                              ? AppColors.gold
                              : AppColors.infoBlueSoft,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        isLive ? 'LIVE NOW' : 'UP NEXT',
                        style: AppTextStyles.label11Bold.copyWith(
                          color: Colors.white,
                          letterSpacing: 0.08,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  session.subject,
                  style: AppTextStyles.h1Desktop.copyWith(
                    color: Colors.white,
                    fontSize: 22,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${session.tutorName} · ${session.durationMinutes} min · ${DateFormat('h:mm a').format(session.scheduledAt)}',
                  style: AppTextStyles.body14.copyWith(
                    color: Colors.white.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          FilledButton(
            onPressed: () => context.router.push(
              WhiteboardShellRoute(sessionId: session.id),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: AppColors.deepGreen,
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
                vertical: 12,
              ),
            ),
            child: Text(isLive ? 'Join' : 'Details'),
          ),
        ],
      ),
    );
  }
}

class _JoinButton extends StatelessWidget {
  final String sessionId;

  const _JoinButton({required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: () =>
          context.router.push(WhiteboardShellRoute(sessionId: sessionId)),
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.deepGreen,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: const Text('Join'),
    );
  }
}
