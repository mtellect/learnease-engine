import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/extensions/responsive_ext.dart';
import 'package:learnease_flutter/core/resources/app_colors.dart';
import 'package:learnease_flutter/core/resources/app_shadows.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';
import 'package:learnease_flutter/core/widgets/empty_state.dart';
import 'package:learnease_flutter/core/widgets/hover_lift.dart';
import 'package:learnease_flutter/core/widgets/page_header.dart';

@RoutePage()
class TutorStudentsPage extends StatefulWidget {
  const TutorStudentsPage({super.key});

  @override
  State<TutorStudentsPage> createState() => _TutorStudentsPageState();
}

class _TutorStudentsPageState extends State<TutorStudentsPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  static const _allStudents = [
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
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<
    ({
      String name,
      String initials,
      List<String> subjects,
      String lastActive,
      Color color,
    })
  >
  get _students {
    if (_searchQuery.isEmpty) return _allStudents;
    final q = _searchQuery.toLowerCase();
    return _allStudents
        .where(
          (s) =>
              s.name.toLowerCase().contains(q) ||
              s.subjects.any((subj) => subj.toLowerCase().contains(q)),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final students = _students;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${_allStudents.length} enrolled',
              title: 'Students',
              subtitle: 'Everyone learning with you',
              bottom: TextField(
                controller: _searchController,
                onChanged: (v) => setState(() => _searchQuery = v),
                style: AppTextStyles.body14.copyWith(color: AppColors.ink),
                decoration: InputDecoration(
                  hintText: 'Search students or subjects...',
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
            if (students.isEmpty)
              const EmptyState(
                icon: Icons.people_outlined,
                title: 'No students found',
                message: 'Try a different search.',
              )
            else
              ...students.map(
                (s) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(
                    child: _StudentTile(
                      name: s.name,
                      initials: s.initials,
                      subjects: s.subjects,
                      lastActive: s.lastActive,
                      avatarColor: s.color,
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
