import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/extensions/responsive_ext.dart';
import 'package:learnease_flutter/core/resources/app_colors.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';

@RoutePage()
class TutorStudentsPage extends StatelessWidget {
  const TutorStudentsPage({super.key});

  static const _mockStudents = [
    (
      name: 'Alice Johnson',
      initials: 'AJ',
      subjects: ['Mathematics', 'Physics'],
      lastActive: '2 hours ago',
      color: AppColors.deepGreen,
    ),
    (
      name: 'Bob Martinez',
      initials: 'BM',
      subjects: ['Chemistry'],
      lastActive: '1 day ago',
      color: AppColors.infoBlueDeep,
    ),
    (
      name: 'Carol Chen',
      initials: 'CC',
      subjects: ['English Literature', 'History'],
      lastActive: '3 days ago',
      color: AppColors.goldInk,
    ),
    (
      name: 'David Kim',
      initials: 'DK',
      subjects: ['Biology'],
      lastActive: '5 days ago',
      color: AppColors.error,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Students', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          'Your enrolled students',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        _SearchBar(),
        const SizedBox(height: 20),
        ..._mockStudents.map(
          (s) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _StudentTile(
              name: s.name,
              initials: s.initials,
              subjects: s.subjects,
              lastActive: s.lastActive,
              avatarColor: s.color,
            ),
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            'No more students',
            style: AppTextStyles.body14.copyWith(color: AppColors.muted),
          ),
        ),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.line),
        ),
        child: TextField(
          decoration: InputDecoration(
            hintText: 'Search students...',
            hintStyle: AppTextStyles.body14.copyWith(color: AppColors.muted),
            prefixIcon: const Icon(Icons.search, color: AppColors.muted),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }
}

class _StudentTile extends StatelessWidget {
  final String name;
  final String initials;
  final List<String> subjects;
  final String lastActive;
  final Color avatarColor;

  const _StudentTile({
    required this.name,
    required this.initials,
    required this.subjects,
    required this.lastActive,
    required this.avatarColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.line),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: avatarColor.withValues(alpha: 0.12),
              child: Text(
                initials,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                  color: avatarColor,
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.tileTitle),
                  const SizedBox(height: 4),
                  Wrap(
                    spacing: 6,
                    runSpacing: 4,
                    children: subjects
                        .map(
                          (s) => Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.surfaceTint,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              s,
                              style: AppTextStyles.label13.copyWith(
                                color: AppColors.deepGreen,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              lastActive,
              style: AppTextStyles.tileMeta,
            ),
          ],
        ),
      ),
    );
  }
}
