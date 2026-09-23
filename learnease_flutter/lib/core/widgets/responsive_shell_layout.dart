import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../extensions/responsive_ext.dart';
import '../resources/app_colors.dart';
import 'side_nav_rail.dart';

/// A responsive shell layout that switches between:
/// - **Mobile** (≤640px): bottom [NavigationBar]
/// - **Tablet/Desktop** (>640px): [SideNavRail] + top bar
class ResponsiveShellLayout extends StatelessWidget {
  final List<NavRailDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final PreferredSizeWidget? appBar;
  final Widget body;
  final String? userName;
  final String? userRole;
  final String? userInitial;

  const ResponsiveShellLayout({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.appBar,
    required this.body,
    this.userName,
    this.userRole,
    this.userInitial,
  });

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return _MobileLayout(
        destinations: destinations,
        selectedIndex: selectedIndex,
        // onDestinationSelected: onDestinationSelected,
        appBar: appBar,
        body: body,
      );
    }
    return _DesktopLayout(
      destinations: destinations,
      appBar: appBar,
      body: body,
      userName: userName,
      userRole: userRole,
      userInitial: userInitial,
    );
  }
}

// ── Mobile ──

class _MobileLayout extends StatelessWidget {
  final List<NavRailDestination> destinations;
  final int selectedIndex;
  final PreferredSizeWidget? appBar;
  final Widget body;

  const _MobileLayout({
    required this.destinations,
    required this.selectedIndex,
    this.appBar,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    final allDestinations = [
      ...destinations,
    ];

    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      appBar: appBar,
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) =>
            AutoTabsRouter.of(context).navigate(allDestinations[index].route),
        backgroundColor: AppColors.surface,
        elevation: 8,
        destinations: allDestinations
            .map(
              (d) => NavigationDestination(
                icon: Icon(d.icon),
                selectedIcon: Icon(d.selectedIcon),
                label: d.label,
              ),
            )
            .toList(),
      ),
    );
  }
}

// ── Desktop / Tablet ──

class _DesktopLayout extends StatelessWidget {
  final List<NavRailDestination> destinations;
  final PreferredSizeWidget? appBar;
  final Widget body;
  final String? userName;
  final String? userRole;
  final String? userInitial;

  const _DesktopLayout({
    required this.destinations,
    this.appBar,
    required this.body,
    this.userName,
    this.userRole,
    this.userInitial,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      body: Row(
        children: [
          // ── Side Rail ──
          SideNavRail(
            destinations: destinations,
            userName: userName,
            userRole: userRole,
            userInitial: userInitial,
          ),
          // ── Main content area ──
          Expanded(
            child: Column(
              children: [
                // Top bar
                _TopBar(child: appBar),
                // Divider
                const Divider(height: 1, color: AppColors.line),
                // Content
                Expanded(
                  child: Container(
                    color: AppColors.surfaceSoft,
                    child: body,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Top bar for desktop ──

class _TopBar extends StatelessWidget {
  final Widget? child;

  const _TopBar({this.child});

  @override
  Widget build(BuildContext context) {
    if (child != null) {
      return Container(
        height: 56,
        color: AppColors.surface,
        child: child,
      );
    }
    return const SizedBox.shrink();
  }
}
