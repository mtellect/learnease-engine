import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

@RoutePage()
class AgentTutorsPage extends StatelessWidget {
  const AgentTutorsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('Tutors', style: context.headingLarge),
        const SizedBox(height: 4),
        Text(
          'Manage your assigned tutors',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        _SearchBar(),
        const SizedBox(height: 20),
        _TutorCard(
          name: 'Dr. Oluwaseun Adekunle',
          initials: 'OA',
          subjects: ['Mathematics', 'Further Math'],
          rating: 4.9,
          status: _TutorStatus.active,
          avatarColor: AppColors.deepGreen,
        ),
        const SizedBox(height: 12),
        _TutorCard(
          name: 'Mrs. Ngozi Obi',
          initials: 'NO',
          subjects: ['English Language', 'Literature'],
          rating: 4.7,
          status: _TutorStatus.active,
          avatarColor: AppColors.infoBlueDeep,
        ),
        const SizedBox(height: 12),
        _TutorCard(
          name: 'Mr. Tunde Bakare',
          initials: 'TB',
          subjects: ['Physics', 'Chemistry'],
          rating: 4.5,
          status: _TutorStatus.inactive,
          avatarColor: AppColors.goldInk,
        ),
        const SizedBox(height: 12),
        _TutorCard(
          name: 'Dr. Amina Danjuma',
          initials: 'AD',
          subjects: ['Biology', 'Health Science'],
          rating: 4.8,
          status: _TutorStatus.active,
          avatarColor: AppColors.error,
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.line),
          ),
          child: Column(
            children: [
              Icon(
                Icons.school_outlined,
                size: 48,
                color: AppColors.dotInactive,
              ),
              const SizedBox(height: 12),
              Text(
                'No more tutors',
                style: AppTextStyles.label14Bold.copyWith(
                  color: AppColors.ink,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Invite tutors to join your agency.',
                style: AppTextStyles.body14.copyWith(
                  color: AppColors.inkSoft,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

enum _TutorStatus { active, inactive }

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
            hintText: 'Search tutors...',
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

class _TutorCard extends StatelessWidget {
  final String name;
  final String initials;
  final List<String> subjects;
  final double rating;
  final _TutorStatus status;
  final Color avatarColor;

  const _TutorCard({
    required this.name,
    required this.initials,
    required this.subjects,
    required this.rating,
    required this.status,
    required this.avatarColor,
  });

  String get _statusLabel =>
      status == _TutorStatus.active ? 'Active' : 'Inactive';

  Color get _statusBg =>
      status == _TutorStatus.active ? AppColors.surfaceTint : AppColors.errorBg;

  Color get _statusColor =>
      status == _TutorStatus.active ? AppColors.deepGreen : AppColors.error;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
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
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: _statusBg,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    _statusLabel,
                    style: AppTextStyles.label11Bold.copyWith(
                      color: _statusColor,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.star_rounded,
                      size: 16,
                      color: AppColors.gold,
                    ),
                    const SizedBox(width: 2),
                    Text(
                      rating.toStringAsFixed(1),
                      style: AppTextStyles.label13Bold.copyWith(
                        color: AppColors.goldInk,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
