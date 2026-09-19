import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/navigation/app_router.gr.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

/// Shell for the Settings area: Profile | Settings | Notifications tabs.
///
/// Professional look:
/// - Desktop/tablet: elevated header (title + subtitle) with pill segmented
///   tabs on the right; content centered at max 880px.
/// - Mobile: Material 3 [TabBar] in the app bar (thumb-friendly).
/// - Soft mint page background so content cards stand out.
@RoutePage()
class SettingsShellPage extends StatelessWidget {
  const SettingsShellPage({super.key});

  static const _tabs = ['Profile', 'Settings', 'Notifications'];

  static const _icons = [
    Icons.person_outline,
    Icons.settings_outlined,
    Icons.notifications_outlined,
  ];

  static const _selectedIcons = [
    Icons.person,
    Icons.settings,
    Icons.notifications,
  ];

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
        final isMobile = context.isMobile;

        if (isMobile) {
          // ── Mobile: app bar + Material 3 tab bar ──
          return Scaffold(
            backgroundColor: AppColors.surfaceSoft,
            appBar: AppBar(
              backgroundColor: AppColors.surface,
              surfaceTintColor: Colors.transparent,
              elevation: 0,
              centerTitle: false,
              titleSpacing: 16,
              automaticallyImplyLeading: false,
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Settings',
                    style: AppTextStyles.h1Mobile.copyWith(fontSize: 18),
                  ),
                  Text(
                    'Manage your Learnease account',
                    style: AppTextStyles.label11Bold.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
              bottom: PreferredSize(
                preferredSize: const Size.fromHeight(48),
                child: Material(
                  color: AppColors.surface,
                  child: TabBar(
                    controller: _tabControllerFor(context, tabsRouter),
                    labelColor: AppColors.deepGreen,
                    unselectedLabelColor: AppColors.muted,
                    indicatorColor: AppColors.deepGreen,
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: AppColors.line,
                    labelStyle: AppTextStyles.label13Bold,
                    unselectedLabelStyle: AppTextStyles.label13Bold,
                    tabs: [
                      for (var i = 0; i < _tabs.length; i++)
                        Tab(
                          height: 48,
                          text: _tabs[i],
                          icon: Icon(
                            tabsRouter.activeIndex == i
                                ? _selectedIcons[i]
                                : _icons[i],
                            size: 18,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            body: child,
          );
        }

        // ── Desktop / tablet: elevated header + centered content ──
        return Scaffold(
          backgroundColor: AppColors.surfaceSoft,
          body: Column(
            children: [
              Material(
                color: AppColors.surface,
                elevation: 0,
                child: Container(
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.ink.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: context.pagePadding,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Settings', style: AppTextStyles.h1Desktop),
                            const SizedBox(height: 2),
                            Text(
                              'Manage your Learnease account',
                              style: AppTextStyles.body14.copyWith(
                                color: AppColors.muted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      _SegmentedTabs(
                        tabs: _tabs,
                        icons: _icons,
                        selectedIcons: _selectedIcons,
                        activeIndex: tabsRouter.activeIndex,
                        onTabTap: tabsRouter.setActiveIndex,
                      ),
                    ],
                  ),
                ),
              ),
              Divider(height: 1, color: AppColors.line),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 880),
                    child: child,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// Bridges the AutoTabsRouter index to a TabBar controller on mobile.
  TabController _tabControllerFor(BuildContext context, TabsRouter tabsRouter) {
    final existing = DefaultTabController.maybeOf(context);
    if (existing != null && existing.index == tabsRouter.activeIndex) {
      return existing;
    }
    // Fallback controller driven by the tabsRouter index; switching is
    // animated by AutoTabsRouter itself.
    return TabController(
      length: _tabs.length,
      vsync: Navigator.of(context),
      initialIndex: tabsRouter.activeIndex,
    );
  }
}

/// Pill-style segmented control used on desktop/tablet.
class _SegmentedTabs extends StatelessWidget {
  final List<String> tabs;
  final List<IconData> icons;
  final List<IconData> selectedIcons;
  final int activeIndex;
  final ValueChanged<int> onTabTap;

  const _SegmentedTabs({
    required this.tabs,
    required this.icons,
    required this.selectedIcons,
    required this.activeIndex,
    required this.onTabTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceTint,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < tabs.length; i++) ...[
            _SegmentTab(
              label: tabs[i],
              icon: icons[i],
              selectedIcon: selectedIcons[i],
              isSelected: activeIndex == i,
              onTap: () => onTabTap(i),
            ),
            if (i < tabs.length - 1) const SizedBox(width: 4),
          ],
        ],
      ),
    );
  }
}

class _SegmentTab extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const _SegmentTab({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? AppColors.deepGreen : AppColors.muted;
    return Material(
      color: isSelected ? AppColors.surface : Colors.transparent,
      borderRadius: BorderRadius.circular(9),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          curve: Curves.easeOut,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(9),
            boxShadow: isSelected
                ? [
                    BoxShadow(
                      color: AppColors.ink.withValues(alpha: 0.06),
                      blurRadius: 4,
                      offset: const Offset(0, 1),
                    ),
                  ]
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(isSelected ? selectedIcon : icon, size: 17, color: color),
              const SizedBox(width: 7),
              Text(
                label,
                style: AppTextStyles.label13Bold.copyWith(color: color),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
