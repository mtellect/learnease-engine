import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/date_ext.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/home/session_card.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/live_session_hero.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/section_label.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../../rating/widgets/rate_class_dialog.dart';
import '../../providers/student/student_home_provider.dart';

@RoutePage()
class StudentTodayPage extends StatefulWidget {
  const StudentTodayPage({super.key});

  @override
  State<StudentTodayPage> createState() => _StudentTodayPageState();
}

class _StudentTodayPageState extends State<StudentTodayPage> {
  @override
  void initState() {
    super.initState();
    final provider = context.read<StudentHomeProvider>();
    // Server filters by day + sorts; take-homes load for the pending count.
    provider.loadSessions(day: todayApiDayKey);
    provider.loadTakeHomes();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<StudentHomeProvider>();

    if (provider.loading && provider.sessions.isEmpty) {
      return const LoadingView();
    }
    if (provider.error != null && provider.sessions.isEmpty) {
      return ErrorView(
        message: provider.error!,
        onRetry: () => context.read<StudentHomeProvider>().loadSessions(
          day: todayApiDayKey,
        ),
      );
    }

    final now = DateTime.now();
    // Server already filtered to today and sorted by scheduledAt.
    final todaySessions = provider.sessions;
    final liveSessions = todaySessions
        .where((s) => s.status == SessionStatus.live)
        .toList();
    final upcomingSessions = todaySessions
        .where((s) => s.status == SessionStatus.upcoming)
        .toList();
    // Server-computed count (no client-side status filtering).
    final pendingHomework = provider.takeHomeCounts?.pending ?? 0;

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
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () => showRateClassDialog(
                  context,
                  sessionId: todaySessions.isNotEmpty
                      ? todaySessions.first.id
                      : 'sess-001',
                  tutorId: 'tutor-jane',
                ),
                icon: const Icon(Icons.star_border_rounded, size: 18),
                label: const Text('Rate last class'),
              ),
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
