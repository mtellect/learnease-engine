import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/mocks/mock_data.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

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
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_CourseData> get _courses {
    final Map<String, _CourseData> map = {};
    for (final s in MockData.studentSessions) {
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
        completedSessions: course.completedSessions +
            (s.status.name == 'completed' ? 1 : 0),
      );
    }
    var list = map.values.toList();
    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      list = list
          .where((c) =>
              c.subject.toLowerCase().contains(q) ||
              c.tutorName.toLowerCase().contains(q))
          .toList();
    }
    return list;
  }

  @override
  Widget build(BuildContext context) {
    final courses = _courses;

    return ListView(
      padding: EdgeInsets.all(context.pagePadding),
      children: [
        Text('My Courses', style: context.headingLarge),
        const SizedBox(height: 8),
        Text(
          'All enrolled subjects and upcoming sessions',
          style: AppTextStyles.body14.copyWith(color: AppColors.inkSoft),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: _searchController,
          onChanged: (v) => setState(() => _searchQuery = v),
          style: AppTextStyles.body14.copyWith(color: AppColors.ink),
          decoration: InputDecoration(
            hintText: 'Search courses or tutors...',
            hintStyle: AppTextStyles.body14.copyWith(color: AppColors.muted),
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
              borderSide: const BorderSide(color: AppColors.deepGreen, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 24),
        if (courses.isEmpty)
          _EmptyState()
        else
          ...courses.map(
            (c) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _CourseCard(course: c),
            ),
          ),
      ],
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

class _CourseCard extends StatelessWidget {
  final _CourseData course;

  const _CourseCard({required this.course});

  @override
  Widget build(BuildContext context) {
    final percent = (course.progress * 100).toInt();

    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.line),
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
                    color: AppColors.deepGreen.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.menu_book_outlined,
                    color: AppColors.deepGreen,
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
                Text(
                  '$percent%',
                  style: AppTextStyles.label14Bold.copyWith(
                    color: percent >= 100
                        ? AppColors.deepGreen
                        : AppColors.ink,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: course.progress,
                      backgroundColor: AppColors.line,
                      color: AppColors.deepGreen,
                      minHeight: 6,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  '${course.completedSessions}/${course.totalSessions}',
                  style: AppTextStyles.label13.copyWith(color: AppColors.muted),
                ),
              ],
            ),
          ],
        ),
      ),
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
              'No courses yet',
              style: AppTextStyles.tileTitle,
            ),
            const SizedBox(height: 8),
            Text(
              'Book a free demo to get started!',
              style: AppTextStyles.body14.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}
