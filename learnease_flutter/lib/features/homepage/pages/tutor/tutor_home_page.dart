import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/widgets/responsive_shell_layout.dart';
import '../../../../core/widgets/side_nav_rail.dart';

@RoutePage()
class TutorHomePage extends StatelessWidget {
  const TutorHomePage({super.key});

  static const _destinations = [
    NavRailDestination(
      icon: Icons.calendar_today_outlined,
      selectedIcon: Icons.calendar_today,
      label: 'Schedule',
      route: TutorScheduleRoute(),
    ),
    NavRailDestination(
      icon: Icons.video_library_outlined,
      selectedIcon: Icons.video_library,
      label: 'Classes',
      route: TutorClassesRoute(),
    ),
    NavRailDestination(
      icon: Icons.account_balance_wallet_outlined,
      selectedIcon: Icons.account_balance_wallet,
      label: 'Earnings',
      route: TutorEarningsRoute(),
    ),
    NavRailDestination(
      icon: Icons.local_offer_outlined,
      selectedIcon: Icons.local_offer,
      label: 'Offers',
      route: TutorOffersRoute(),
    ),
    NavRailDestination(
      icon: Icons.people_outlined,
      selectedIcon: Icons.people,
      label: 'Students',
      route: TutorStudentsRoute(),
    ),
    NavRailDestination(
      icon: Icons.assignment_outlined,
      selectedIcon: Icons.assignment,
      label: 'Grading',
      route: TutorGradingRoute(),
    ),
    NavRailDestination(
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics,
      label: 'Reports',
      route: TutorReportsRoute(),
    ),
    NavRailDestination(
      icon: Icons.school_outlined,
      selectedIcon: Icons.school,
      label: 'Curriculum',
      route: TutorCurriculumRoute(),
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
        TutorScheduleRoute(),
        TutorClassesRoute(),
        TutorEarningsRoute(),
        TutorOffersRoute(),
        TutorStudentsRoute(),
        TutorGradingRoute(),
        TutorReportsRoute(),
        TutorCurriculumRoute(),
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
          userRole: 'Tutor',
          userInitial: 'M',
          isSettingsSelected: tabsRouter.activeIndex == _destinations.length,
          onSettingsTap: () => tabsRouter.setActiveIndex(_destinations.length),
          appBar: AppBar(
            title: context.isMobile
                ? Text('Learnease', style: AppTextStyles.topBarTitle)
                : null,
            backgroundColor: AppColors.surface,
            elevation: 0,
            actions: [
              IconButton(
                icon: const Icon(Icons.notifications_outlined),
                onPressed: () {},
              ),
            ],
          ),
          body: child,
        );
      },
    );
  }
}
