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

  @override
  Widget build(BuildContext context) {
    final sessions = _filteredSessions;

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Classes', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'All your sessions',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 24),
        _FilterChipRow(
          selectedFilter: _selectedFilter,
          onSelected: (status) {
            setState(() => _selectedFilter = status);
          },
        ),
        const SizedBox(height: 20),
        if (sessions.isEmpty)
          _EmptyState()
        else
          ...sessions.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: SessionCard(
                session: s,
                onTap: s.status == SessionStatus.live
                    ? () => context.router.push(
                        WhiteboardShellRoute(sessionId: s.id),
                      )
                    : null,
                trailing: s.status == SessionStatus.live
                    ? FilledButton(
                        onPressed: () => context.router.push(
                          WhiteboardShellRoute(sessionId: s.id),
                        ),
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
}

class _FilterChipRow extends StatelessWidget {
  final SessionStatus? selectedFilter;
  final ValueChanged<SessionStatus?> onSelected;

  const _FilterChipRow({
    required this.selectedFilter,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final filters = <(String label, SessionStatus?)>[
      ('All', null),
      ('Live', SessionStatus.live),
      ('Upcoming', SessionStatus.upcoming),
      ('Completed', SessionStatus.completed),
    ];

    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: filters.map((filter) {
        final isSelected = selectedFilter == filter.$2;
        return ChoiceChip(
          label: Text(
            filter.$1,
            style: AppTextStyles.chipText.copyWith(
              color: isSelected ? Colors.white : AppColors.ink,
            ),
          ),
          selected: isSelected,
          selectedColor: AppColors.deepGreen,
          backgroundColor: AppColors.surface,
          side: BorderSide(
            color: isSelected ? AppColors.deepGreen : AppColors.line,
          ),
          onSelected: (_) => onSelected(filter.$2),
        );
      }).toList(),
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
              Icons.school_outlined,
              size: 56,
              color: AppColors.muted,
            ),
            const SizedBox(height: 16),
            Text(
              'No sessions',
              style: AppTextStyles.tileTitle,
            ),
            const SizedBox(height: 8),
            Text(
              'Try a different filter.',
              style: AppTextStyles.body14.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}
