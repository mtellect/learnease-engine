import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';

/// Student Homework tab shell: the take-home list plus the detail, rendered as
/// nested tabs (no tab bar) so the home nav (rail / bottom bar) stays.
@RoutePage()
class StudentHomeworkShellPage extends StatelessWidget {
  const StudentHomeworkShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [StudentHomeworkRoute(), StudentTakeHomeDetailRoute()],
      builder: (context, child) => child,
    );
  }
}
