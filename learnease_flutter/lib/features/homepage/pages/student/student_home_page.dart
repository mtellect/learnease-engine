import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/widgets/responsive_shell_layout.dart';
import '../../../../core/widgets/side_nav_rail.dart';

@RoutePage()
class StudentHomePage extends StatelessWidget {
  const StudentHomePage({super.key});

  static const _destinations = [
    NavRailDestination(
      icon: Icons.today_outlined,
      selectedIcon: Icons.today,
      label: 'Today',
      route: StudentTodayRoute(),
    ),
    // Route is the shell so the parent stays active on its nested tabs too
    // (e.g. /student/courses and /student/courses/cycle).
    NavRailDestination(
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book,
      label: 'Courses',
      route: StudentCoursesShellRoute(),
    ),
    NavRailDestination(
      icon: Icons.assignment_outlined,
      selectedIcon: Icons.assignment,
      label: 'Homework',
      route: StudentHomeworkShellRoute(),
    ),
    NavRailDestination(
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics,
      label: 'Progress',
      route: StudentProgressRoute(),
    ),
    NavRailDestination(
      icon: Icons.school_outlined,
      selectedIcon: Icons.school,
      label: 'Curriculum',
      route: StudentCurriculumRoute(),
    ),
  ];

  static const _settingsDestination = NavRailDestination(
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings,
    label: 'Settings',
    route: SettingsShellRoute(),
  );

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        StudentTodayRoute(),
        StudentCoursesShellRoute(),
        StudentHomeworkShellRoute(),
        StudentProgressRoute(),
        StudentCurriculumRoute(),
        SettingsShellRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return ResponsiveShellLayout(
          destinations: _destinations,
          selectedIndex: tabsRouter.activeIndex,
          onDestinationSelected: tabsRouter.setActiveIndex,
          mobileSettingsDestination: _settingsDestination,
          userName: 'Maugost',
          userRole: 'Student',
          userInitial: 'M',
          isSettingsSelected: tabsRouter.activeIndex == _destinations.length,
          onSettingsTap: () => tabsRouter.setActiveIndex(_destinations.length),
          // To be determined
          // appBar: AppBar(
          //   title: context.isMobile
          //       ? Text('Learnease', style: AppTextStyles.topBarTitle)
          //       : null,
          //   backgroundColor: AppColors.surface,
          //   elevation: 0,
          //   actions: [
          //     IconButton(
          //       icon: const Icon(Icons.notifications_outlined),
          //       onPressed: () {},
          //     ),
          //   ],
          // ),
          body: child,
        );
      },
    );
  }
}
