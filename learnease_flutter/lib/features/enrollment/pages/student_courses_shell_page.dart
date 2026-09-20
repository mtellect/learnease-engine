import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/navigation/app_router.gr.dart';

/// Student Courses tab shell: the course list plus the cycle detail, rendered
/// as nested tabs (no tab bar) so the home nav (rail / bottom bar) stays.
///
/// Mirrors the `SettingsShellPage` pattern — an `AutoTabsRouter` nested inside
/// a tab of the student `AutoTabsRouter`.
@RoutePage()
class StudentCoursesShellPage extends StatelessWidget {
  const StudentCoursesShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [StudentCoursesRoute(), CourseCycleDetailRoute()],
      builder: (context, child) => child,
    );
  }
}
