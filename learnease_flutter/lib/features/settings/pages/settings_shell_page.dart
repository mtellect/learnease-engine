import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/navigation/app_router.gr.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

@RoutePage()
class SettingsShellPage extends StatelessWidget {
  const SettingsShellPage({super.key});

  static const _labels = ['Profile', 'Settings', 'Notifications'];

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: const [
        ProfileRoute(),
        SettingsRoute(),
        NotificationsRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return Scaffold(
          backgroundColor: AppColors.surfaceSoft,
          body: Column(
            children: [
              // ── Top bar ──
              Container(
                height: 56,
                color: AppColors.surface,
                child: Row(
                  children: [
                    const SizedBox(width: 16),
                    IconButton(
                      icon: const Icon(Icons.arrow_back_outlined),
                      onPressed: () => context.router.maybePop(),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _labels[tabsRouter.activeIndex],
                      style: AppTextStyles.topBarTitle,
                    ),
                  ],
                ),
              ),
              const Divider(height: 1, color: AppColors.line),
              // ── Content ──
              Expanded(child: child),
              // ── Bottom nav (mobile only) ──
              if (context.isMobile)
                NavigationBar(
                  selectedIndex: tabsRouter.activeIndex,
                  onDestinationSelected: tabsRouter.setActiveIndex,
                  backgroundColor: AppColors.surface,
                  elevation: 8,
                  destinations: const [
                    NavigationDestination(
                      icon: Icon(Icons.person_outline),
                      selectedIcon: Icon(Icons.person),
                      label: 'Profile',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.settings_outlined),
                      selectedIcon: Icon(Icons.settings),
                      label: 'Settings',
                    ),
                    NavigationDestination(
                      icon: Icon(Icons.notifications_outlined),
                      selectedIcon: Icon(Icons.notifications),
                      label: 'Notifications',
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }
}
