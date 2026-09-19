import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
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
    ),
    NavRailDestination(
      icon: Icons.video_library_outlined,
      selectedIcon: Icons.video_library,
      label: 'Classes',
    ),
    NavRailDestination(
      icon: Icons.account_balance_wallet_outlined,
      selectedIcon: Icons.account_balance_wallet,
      label: 'Earnings',
    ),
    NavRailDestination(
      icon: Icons.local_offer_outlined,
      selectedIcon: Icons.local_offer,
      label: 'Offers',
    ),
    NavRailDestination(
      icon: Icons.people_outlined,
      selectedIcon: Icons.people,
      label: 'Students',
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
        TutorScheduleRoute(),
        TutorClassesRoute(),
        TutorEarningsRoute(),
        TutorOffersRoute(),
        TutorStudentsRoute(),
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
                      'T',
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
