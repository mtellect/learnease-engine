import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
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
    ),
    NavRailDestination(
      icon: Icons.menu_book_outlined,
      selectedIcon: Icons.menu_book,
      label: 'Courses',
    ),
    NavRailDestination(
      icon: Icons.assignment_outlined,
      selectedIcon: Icons.assignment,
      label: 'Homework',
    ),
  ];

  static const _settingsDestination = NavRailDestination(
    icon: Icons.settings_outlined,
    selectedIcon: Icons.settings,
    label: 'Settings',
  );

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        StudentTodayRoute(),
        StudentCoursesRoute(),
        StudentHomeworkRoute(),
        SettingsShellRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);
        final isSettingsSelected =
            tabsRouter.activeIndex == _destinations.length;

        return ResponsiveShellLayout(
          destinations: _destinations,
          selectedIndex: tabsRouter.activeIndex,
          onDestinationSelected: tabsRouter.setActiveIndex,
          footerDestination: _settingsDestination,
          isFooterSelected: isSettingsSelected,
          onFooterTap: () =>
              tabsRouter.setActiveIndex(_destinations.length),
          appBar: AppBar(
            title: Text('Learnease', style: AppTextStyles.topBarTitle),
            backgroundColor: AppColors.surface,
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
              const SizedBox(width: 8),
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: GestureDetector(
                  onTap: () => tabsRouter.setActiveIndex(_destinations.length),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.deepGreen,
                    child: const Text(
                      'S',
                      style: TextStyle(
                        color: AppColors.surface,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          body: child,
        );
      },
    );
  }
}
