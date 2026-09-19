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
  final NavRailDestination? footerDestination;
  final bool isFooterSelected;
  final VoidCallback? onFooterTap;

  const ResponsiveShellLayout({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.appBar,
    required this.body,
    this.footerDestination,
    this.isFooterSelected = false,
    this.onFooterTap,
  });

  @override
  Widget build(BuildContext context) {
    if (context.isMobile) {
      return _MobileLayout(
        destinations: destinations,
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        appBar: appBar,
        body: body,
        footerDestination: footerDestination,
        isFooterSelected: isFooterSelected,
        onFooterTap: onFooterTap,
      );
    }
    return _DesktopLayout(
      destinations: destinations,
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      appBar: appBar,
      body: body,
      footerDestination: footerDestination,
      isFooterSelected: isFooterSelected,
      onFooterTap: onFooterTap,
    );
  }
}

// ── Mobile ──

class _MobileLayout extends StatelessWidget {
  final List<NavRailDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final PreferredSizeWidget? appBar;
  final Widget body;
  final NavRailDestination? footerDestination;
  final bool isFooterSelected;
  final VoidCallback? onFooterTap;

  const _MobileLayout({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.appBar,
    required this.body,
    this.footerDestination,
    this.isFooterSelected = false,
    this.onFooterTap,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      appBar: appBar,
      body: body,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: onDestinationSelected,
        backgroundColor: AppColors.surface,
        elevation: 8,
        destinations: [
          ...destinations.map(
            (d) => NavigationDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: d.label,
            ),
          ),
          if (footerDestination != null)
            NavigationDestination(
              icon: Icon(footerDestination!.icon),
              selectedIcon: Icon(footerDestination!.selectedIcon),
              label: footerDestination!.label,
            ),
        ],
      ),
    );
  }
}

// ── Desktop / Tablet ──

class _DesktopLayout extends StatelessWidget {
  final List<NavRailDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final PreferredSizeWidget? appBar;
  final Widget body;
  final NavRailDestination? footerDestination;
  final bool isFooterSelected;
  final VoidCallback? onFooterTap;

  const _DesktopLayout({
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.appBar,
    required this.body,
    this.footerDestination,
    this.isFooterSelected = false,
    this.onFooterTap,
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
            selectedIndex: selectedIndex,
            onDestinationSelected: onDestinationSelected,
            footerDestination: footerDestination,
            isFooterSelected: isFooterSelected,
            onFooterTap: onFooterTap,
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
