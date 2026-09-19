import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_shadows.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/empty_state.dart';
import '../../../../core/widgets/hover_lift.dart';
import '../../../../core/widgets/load_error_views.dart';
import '../../../../core/widgets/page_header.dart';
import '../../../../core/widgets/stat_card.dart';
import '../../providers/student/student_home_provider.dart';

@RoutePage()
class StudentCoursesPage extends StatefulWidget {
  const StudentCoursesPage({super.key});

  @override
  State<StudentCoursesPage> createState() => _StudentCoursesPageState();
}

class _StudentCoursesPageState extends State<StudentCoursesPage> {
  final _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    context.read<StudentHomeProvider>().loadAll();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_CourseData> _coursesOf(List<ClassSession> sessions) {
    final Map<String, _CourseData> map = {};
    for (final s in sessions) {
      if (!map.containsKey(s.subject)) {
        map[s.subject] = _CourseData(
          subject: s.subject,
          tutorName: s.tutorName,
          totalSessions: 0,
          completedSessions: 0,
        );
      }
      final course = map[s.subject]!;
      map[s.subject] = _CourseData(
        subject: course.subject,
        tutorName: course.tutorName,
        totalSessions: course.totalSessions + 1,
        completedSessions:
            course.completedSessions + (s.status.name == 'completed' ? 1 : 0),
      );
    }
    var list = map.values.toList();
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list
          .where(
            (c) =>
                c.subject.toLowerCase().contains(q) ||
                c.tutorName.toLowerCase().contains(q),
          )
          .toList();
    }
    return list;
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
        onRetry: () => context.read<StudentHomeProvider>().refresh(),
      );
    }

    final courses = _coursesOf(provider.sessions);
    final totalSessions = courses.fold<int>(
      0,
      (sum, c) => sum + c.totalSessions,
    );
    final completedSessions = courses.fold<int>(
      0,
      (sum, c) => sum + c.completedSessions,
    );
    final overallProgress = totalSessions > 0
        ? completedSessions / totalSessions
        : 0.0;

    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: context.maxContentWidth),
        child: ListView(
          padding: EdgeInsets.all(context.pagePadding),
          children: [
            PageHeader(
              eyebrow: '${courses.length} enrolled',
              title: 'My Courses',
              subtitle: 'All enrolled subjects and upcoming sessions',
            ),
            const SizedBox(height: 20),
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
                        icon: Icons.menu_book_outlined,
                        iconBackground: AppColors.deepGreen.withValues(
                          alpha: 0.1,
                        ),
                        iconColor: AppColors.deepGreen,
                        value: '${courses.length}',
                        label: 'Courses',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.check_circle_outlined,
                        iconBackground: AppColors.infoBlueSoft,
                        iconColor: AppColors.infoBlueDeep,
                        value: '$completedSessions',
                        label: 'Sessions Done',
                      ),
                    ),
                    const SizedBox(width: spacing),
                    SizedBox(
                      width: cardWidth,
                      child: StatCard(
                        icon: Icons.trending_up_outlined,
                        iconBackground: AppColors.goldSoft,
                        iconColor: AppColors.goldInk,
                        value: '${(overallProgress * 100).toInt()}%',
                        label: 'Overall Progress',
                      ),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _searchController,
              onChanged: (v) => setState(() => _searchQuery = v),
              style: AppTextStyles.body14.copyWith(color: AppColors.ink),
              decoration: InputDecoration(
                hintText: 'Search courses or tutors...',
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
            const SizedBox(height: 24),
            if (courses.isEmpty)
              const EmptyState(
                icon: Icons.school_outlined,
                title: 'No courses yet',
                message: 'Book a free demo to get started!',
              )
            else
              ...courses.map(
                (c) => Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: HoverLift(child: _CourseCard(course: c)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CourseData {
  final String subject;
  final String tutorName;
  final int totalSessions;
  final int completedSessions;

  const _CourseData({
    required this.subject,
    required this.tutorName,
    required this.totalSessions,
    required this.completedSessions,
  });

  double get progress =>
      totalSessions > 0 ? completedSessions / totalSessions : 0.0;
}

/// Subject → (tile background, icon color) from the brand tokens.
(Color, Color) _subjectTint(String subject) {
  switch (subject.toLowerCase()) {
    case 'mathematics':
      return (AppColors.deepGreen.withValues(alpha: 0.1), AppColors.deepGreen);
    case 'english':
      return (AppColors.infoBlueSoft, AppColors.infoBlueDeep);
    case 'science':
      return (AppColors.goldSoft, AppColors.goldInk);
    default:
      return (AppColors.deepGreen.withValues(alpha: 0.1), AppColors.deepGreen);
  }
}

class _CourseCard extends StatelessWidget {
  final _CourseData course;

  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final percent = (course.progress * 100).toInt();
    final (tileBg, tileColor) = _subjectTint(course.subject);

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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: tileBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.menu_book_outlined,
                    color: tileColor,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(course.subject, style: AppTextStyles.tileTitle),
                      const SizedBox(height: 2),
                      Text(
                        'with ${course.tutorName}',
                        style: AppTextStyles.tileMeta,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: percent >= 100
                        ? AppColors.deepGreen.withValues(alpha: 0.1)
                        : AppColors.surfaceTint,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    '$percent%',
                    style: AppTextStyles.label13Bold.copyWith(
                      color: percent >= 100
                          ? AppColors.deepGreen
                          : AppColors.inkSoft,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: course.progress,
                      backgroundColor: AppColors.line,
                      color: tileColor,
                      minHeight: 8,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${course.completedSessions}/${course.totalSessions}',
                  style: AppTextStyles.label13.copyWith(
                    color: AppColors.muted,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
