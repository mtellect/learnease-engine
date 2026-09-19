import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import 'package:learnease_flutter/core/extensions/date_ext.dart';
import 'package:learnease_flutter/core/extensions/responsive_ext.dart';
import 'package:learnease_flutter/core/navigation/app_router.gr.dart';
import 'package:learnease_flutter/core/resources/app_colors.dart';
import 'package:learnease_flutter/core/widgets/empty_state.dart';
import 'package:learnease_flutter/core/widgets/home/session_card.dart';
import 'package:learnease_flutter/core/widgets/hover_lift.dart';
import 'package:learnease_flutter/core/widgets/live_session_hero.dart';
import 'package:learnease_flutter/core/widgets/load_error_views.dart';
import 'package:learnease_flutter/core/widgets/page_header.dart';
import 'package:learnease_flutter/core/widgets/section_label.dart';
import 'package:learnease_flutter/core/widgets/stat_card.dart';
import '../../providers/tutor/tutor_home_provider.dart';

@RoutePage()
class TutorSchedulePage extends StatefulWidget {
  const TutorSchedulePage({super.key});

  @override
  State<TutorSchedulePage> createState() => _TutorSchedulePageState();
}

class _TutorSchedulePageState extends State<TutorSchedulePage> {
  @override
  void initState() {
    super.initState();
    context.read<TutorHomeProvider>().loadAll();
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TutorHomeProvider>();

    if (provider.loading && provider.sessions.isEmpty) {
      return const LoadingView();
    }
    if (provider.error != null && provider.sessions.isEmpty) {
      return ErrorView(
        message: provider.error!,
        onRetry: () => context.read<TutorHomeProvider>().refresh(),
      );
    }

    final now = DateTime.now();
    final todayStart = now.dateOnly;
    final todayEnd = todayStart.add(const Duration(days: 1));
    final weekEnd = todayStart.add(const Duration(days: 7));

    final sessions = provider.sessions;

    final liveSessions = sessions
        .where((s) => s.status == SessionStatus.live)
        .toList();

    final todaySessions =
        sessions
            .where(
              (s) =>
                  s.scheduledAt.isAfter(todayStart) &&
                  s.scheduledAt.isBefore(todayEnd) &&
                  s.status == SessionStatus.upcoming,
            )
            .toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

    final thisWeekCount = sessions
        .where(
          (s) =>
              s.scheduledAt.isAfter(todayStart) &&
              s.scheduledAt.isBefore(weekEnd) &&
              s.status != SessionStatus.cancelled,
        )
        .length;

    final remainingSessions =
        sessions
            .where(
              (s) =>
                  s.scheduledAt.isAfter(now) &&
                  s.status != SessionStatus.cancelled &&
                  s.status != SessionStatus.live,
            )
            .toList()
          ..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: DateFormat('EEEE, d MMMM').format(now),
              title: 'Schedule',
              subtitle: 'Your classes for today and the week ahead.',
            ),
            if (liveSessions.isNotEmpty) ...[
              const SizedBox(height: 20),
              LiveSessionHero(session: liveSessions.first),
            ] else if (todaySessions.isNotEmpty) ...[
              const SizedBox(height: 20),
              LiveSessionHero(session: todaySessions.first, isLive: false),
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
                        icon: Icons.today_rounded,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: '${todaySessions.length}',
                        label: 'Today',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.date_range_rounded,
                        iconBackground: AppColors.deepGreen.withValues(
                          alpha: 0.1,
                        ),
                        iconColor: AppColors.deepGreen,
                        value: '$thisWeekCount',
                        label: 'This Week',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.play_circle_fill_rounded,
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
            const SectionLabel('Upcoming'),
            const SizedBox(height: 12),
            if (remainingSessions.isEmpty)
              const EmptyState(
                icon: Icons.event_repeat_rounded,
                title: 'No upcoming sessions',
                message: 'New bookings will appear here.',
              )
            else
              ...remainingSessions.map(
                (s) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: HoverLift(child: SessionCard(session: s)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
