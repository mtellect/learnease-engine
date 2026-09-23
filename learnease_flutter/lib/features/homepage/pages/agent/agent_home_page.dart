import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/extensions/responsive_ext.dart';
import '../../../../core/widgets/responsive_shell_layout.dart';
import '../../../../core/widgets/side_nav_rail.dart';

@RoutePage()
class AgentHomePage extends StatelessWidget {
  const AgentHomePage({super.key});

  static const _destinations = [
    NavRailDestination(
      icon: Icons.person_add_outlined,
      selectedIcon: Icons.person_add,
      label: 'Leads',
      route: AgentLeadsRoute(),
    ),
    NavRailDestination(
      icon: Icons.how_to_reg_outlined,
      selectedIcon: Icons.how_to_reg,
      label: 'Enroll',
      route: AgentEnrollmentsRoute(),
    ),
    NavRailDestination(
      icon: Icons.school_outlined,
      selectedIcon: Icons.school,
      label: 'Tutors',
      route: AgentTutorsRoute(),
    ),
    NavRailDestination(
      icon: Icons.payments_outlined,
      selectedIcon: Icons.payments,
      label: 'Payments',
      route: AgentPaymentsShellRoute(),
    ),
    NavRailDestination(
      icon: Icons.account_balance_outlined,
      selectedIcon: Icons.account_balance,
      label: 'Payouts',
      route: AgentPayoutsRoute(),
    ),
    NavRailDestination(
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics,
      label: 'Reports',
      route: AgentReportsRoute(),
    ),
    NavRailDestination(
      icon: Icons.school_outlined,
      selectedIcon: Icons.school,
      label: 'Curriculum',
      route: AgentCurriculumRoute(),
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
        AgentLeadsRoute(),
        AgentEnrollmentsRoute(),
        AgentTutorsRoute(),
        AgentPaymentsShellRoute(),
        AgentPayoutsRoute(),
        AgentReportsRoute(),
        AgentCurriculumRoute(),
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
          userRole: 'Agent',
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
