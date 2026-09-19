import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/responsive_shell_layout.dart';
import '../../../../core/widgets/settings_footer_button.dart';
import '../../../../core/widgets/side_nav_rail.dart';

@RoutePage()
class AgentHomePage extends StatelessWidget {
  const AgentHomePage({super.key});

  static const _destinations = [
    NavRailDestination(
      icon: Icons.person_add_outlined,
      selectedIcon: Icons.person_add,
      label: 'Leads',
    ),
    NavRailDestination(
      icon: Icons.how_to_reg_outlined,
      selectedIcon: Icons.how_to_reg,
      label: 'Enroll',
    ),
    NavRailDestination(
      icon: Icons.school_outlined,
      selectedIcon: Icons.school,
      label: 'Tutors',
    ),
    NavRailDestination(
      icon: Icons.payments_outlined,
      selectedIcon: Icons.payments,
      label: 'Payments',
    ),
    NavRailDestination(
      icon: Icons.account_balance_outlined,
      selectedIcon: Icons.account_balance,
      label: 'Payouts',
    ),
    NavRailDestination(
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics,
      label: 'Reports',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        AgentLeadsRoute(),
        AgentEnrollmentsRoute(),
        AgentTutorsRoute(),
        AgentPaymentsRoute(),
        AgentPayoutsRoute(),
        AgentReportsRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return ResponsiveShellLayout(
          destinations: _destinations,
          selectedIndex: tabsRouter.activeIndex,
          onDestinationSelected: tabsRouter.setActiveIndex,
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
                  onTap: () => context.router.push(const SettingsShellRoute()),
                  child: CircleAvatar(
                    radius: 16,
                    backgroundColor: AppColors.infoBlue,
                    child: const Text(
                      'A',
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
          bottom: const SettingsFooterButton(),
        );
      },
    );
  }
}
