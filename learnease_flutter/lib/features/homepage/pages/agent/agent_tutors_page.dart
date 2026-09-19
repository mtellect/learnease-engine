import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/page_header.dart';

@RoutePage()
class AgentTutorsPage extends StatefulWidget {
  const AgentTutorsPage({super.key});

  @override
  State<AgentTutorsPage> createState() => _AgentTutorsPageState();
}

class _AgentTutorsPageState extends State<AgentTutorsPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  static const _allTutors = [
    (
      name: 'Dr. Oluwaseun Adekunle',
      initials: 'OA',
      subjects: ['Mathematics', 'Further Math'],
      rating: 4.9,
      status: _TutorStatus.active,
      avatarColor: AppColors.deepGreen,
    ),
    (
      name: 'Mrs. Ngozi Obi',
      initials: 'NO',
      subjects: ['English Language', 'Literature'],
      rating: 4.7,
      status: _TutorStatus.active,
      avatarColor: AppColors.infoBlueDeep,
    ),
    (
      name: 'Mr. Tunde Bakare',
      initials: 'TB',
      subjects: ['Physics', 'Chemistry'],
      rating: 4.5,
      status: _TutorStatus.inactive,
      avatarColor: AppColors.goldInk,
    ),
    (
      name: 'Dr. Amina Danjuma',
      initials: 'AD',
      subjects: ['Biology', 'Health Science'],
      rating: 4.8,
      status: _TutorStatus.active,
      avatarColor: AppColors.error,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<
    ({
      String name,
      String initials,
      List<String> subjects,
      double rating,
      _TutorStatus status,
      Color avatarColor,
    })
  >
  get _tutors {
    if (_searchQuery.isEmpty) return _allTutors;
    final q = _searchQuery.toLowerCase();
    return _allTutors
        .where(
          (t) =>
              t.name.toLowerCase().contains(q) ||
              t.subjects.any((s) => s.toLowerCase().contains(q)),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final tutors = _tutors;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${_allTutors.length} tutors',
              title: 'Tutors',
              subtitle: 'Manage your assigned tutors',
              bottom: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: AppTextStyles.body14.copyWith(color: AppColors.ink),
                decoration: InputDecoration(
                  hintText: 'Search tutors or subjects...',
                  hintStyle: AppTextStyles.body14.copyWith(
                    color: AppColors.muted,
                  ),
                  prefixIcon: const Icon(Icons.search, color: AppColors.muted),
                  suffixIcon: _searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear, size: 18),
                          onPressed: () {
                            _searchController.clear();
                            setState(() => _searchQuery = '');
                          },
                        )
                      : null,
                  filled: true,
                  fillColor: AppColors.surface,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(color: AppColors.line),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      color: AppColors.deepGreen,
                      width: 1.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (tutors.isEmpty)
              const EmptyState(
                icon: Icons.school_outlined,
                title: 'No tutors found',
                message: 'Try a different search.',
              )
            else
              ...tutors.map(
                (t) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(
                    child: _TutorCard(
                      name: t.name,
                      initials: t.initials,
                      subjects: t.subjects,
                      rating: t.rating,
                      status: t.status,
                      avatarColor: t.avatarColor,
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

enum _TutorStatus { active, inactive }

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
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
          boxShadow: AppShadows.shadowSm,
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
                  const SizedBox(height: 6),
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
                              borderRadius: BorderRadius.circular(999),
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
                    borderRadius: BorderRadius.circular(999),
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
