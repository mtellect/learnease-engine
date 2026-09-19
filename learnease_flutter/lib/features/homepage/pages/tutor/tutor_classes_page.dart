import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/models/app_session.dart';
import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/filter_chips.dart';
import '../../../../core/widgets/home/session_card.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/live_session_hero.dart';
import '../../../../core/widgets/page_header.dart';

@RoutePage()
class TutorClassesPage extends StatefulWidget {
  const TutorClassesPage({super.key});

  @override
  State<TutorClassesPage> createState() => _TutorClassesPageState();
}

class _TutorClassesPageState extends State<TutorClassesPage> {
  SessionStatus? _selectedFilter;

  List<AppSession> get _filteredSessions {
    if (_selectedFilter == null) return MockData.tutorSessions;
    return MockData.tutorSessions
        .where((s) => s.status == _selectedFilter)
        .toList();
  }

  int _countFor(SessionStatus? status) {
    if (status == null) return MockData.tutorSessions.length;
    return MockData.tutorSessions.where((s) => s.status == status).length;
  }

  @override
  Widget build(BuildContext context) {
    final sessions = _filteredSessions;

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
                  ('All (${_countFor(null)})', null),
                  (
                    'Live (${_countFor(SessionStatus.live)})',
                    SessionStatus.live,
                  ),
                  (
                    'Upcoming (${_countFor(SessionStatus.upcoming)})',
                    SessionStatus.upcoming,
                  ),
                  (
                    'Completed (${_countFor(SessionStatus.completed)})',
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
