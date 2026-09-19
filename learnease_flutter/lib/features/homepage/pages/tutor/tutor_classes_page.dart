import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/filter_chips.dart';
import '../../../../core/widgets/home/session_card.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/live_session_hero.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../providers/tutor/tutor_home_provider.dart';

@RoutePage()
class TutorClassesPage extends StatefulWidget {
  const TutorClassesPage({super.key});

  @override
  State<TutorClassesPage> createState() => _TutorClassesPageState();
}

class _TutorClassesPageState extends State<TutorClassesPage> {
  SessionStatus? _selectedFilter;

  @override
  void initState() {
    super.initState();
    context.read<TutorHomeProvider>().loadAll();
  }

  List<ClassSession> _filteredSessions(List<ClassSession> all) {
    if (_selectedFilter == null) return all;
    return all.where((s) => s.status == _selectedFilter).toList();
  }

  int _countFor(List<ClassSession> all, SessionStatus? status) {
    if (status == null) return all.length;
    return all.where((s) => s.status == status).length;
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

    final sessions = _filteredSessions(provider.sessions);

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${sessions.length} sessions',
              title: 'Classes',
              subtitle: 'Every session you have taught or will teach',
              bottom: FilterChips<SessionStatus?>(
                options: [
                  ('All (${_countFor(provider.sessions, null)})', null),
                  (
                    'Live (${_countFor(provider.sessions, SessionStatus.live)})',
                    SessionStatus.live,
                  ),
                  (
                    'Upcoming (${_countFor(provider.sessions, SessionStatus.upcoming)})',
                    SessionStatus.upcoming,
                  ),
                  (
                    'Completed (${_countFor(provider.sessions, SessionStatus.completed)})',
                    SessionStatus.completed,
                  ),
                ],
                selected: _selectedFilter,
                onSelected: (status) {
                  setState(() => _selectedFilter = status);
                },
              ),
            ),
            const SizedBox(height: 20),
            if (sessions.isEmpty)
              const EmptyState(
                icon: Icons.school_outlined,
                title: 'No sessions here',
                message: 'Try a different filter.',
              )
            else
              ...sessions.map(
                (s) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: HoverLift(
                    child: SessionCard(
                      session: s,
                      onTap: s.status == SessionStatus.live
                          ? () => context.router.push(
                              WhiteboardShellRoute(sessionId: s.id),
                            )
                          : null,
                      trailing: s.status == SessionStatus.live
                          ? JoinSessionButton(sessionId: s.id)
                          : null,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
