import 'package:flutter/material.dart';

import '../extensions/responsive_ext.dart';
import '../resources/app_assets.dart';
import '../resources/app_colors.dart';
import '../resources/app_text_styles.dart';

/// A destination item for [SideNavRail].
class NavRailDestination {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final int? badgeCount;

  const NavRailDestination({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    this.badgeCount,
  });
}

/// Reusable side navigation rail for desktop/tablet layouts.
///
/// Use inside a [Row] — this widget is just the rail column.
/// For a full layout with rail + content, use [ResponsiveShellLayout].
class SideNavRail extends StatelessWidget {
  final List<NavRailDestination> destinations;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;
  final String? userName;
  final String? userRole;
  final String? userInitial;
  final bool isSettingsSelected;
  final VoidCallback? onSettingsTap;

  const SideNavRail({
    super.key,
    required this.destinations,
    required this.selectedIndex,
    required this.onDestinationSelected,
    this.userName,
    this.userRole,
    this.userInitial,
    this.isSettingsSelected = false,
    this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = context.isDesktop ? 220.0 : 72.0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: width,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(right: BorderSide(color: AppColors.line, width: 1)),
      ),
      child: Column(
        children: [
          // ── Logo ──
          const SizedBox(height: 16),
          _LogoSection(),
          const SizedBox(height: 8),
          // ── Divider ──
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(color: AppColors.line, height: 1, thickness: 1),
          ),
          const SizedBox(height: 12),
          // ── Nav items ──
          Expanded(
            child: ListView.builder(
              itemCount: destinations.length,
              padding: const EdgeInsets.symmetric(horizontal: 10),
              itemBuilder: (context, index) {
                final d = destinations[index];
                final isSelected = selectedIndex == index;
                return _RailItem(
                  destination: d,
                  isSelected: isSelected,
                  onTap: () => onDestinationSelected(index),
                );
              },
            ),
          ),
          // ── Footer: User profile card ──
          if (userName != null) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Divider(color: AppColors.line, height: 1, thickness: 1),
            ),
            const SizedBox(height: 12),
            _UserProfileFooter(
              name: userName!,
              role: userRole ?? '',
              initial: userInitial ?? '?',
              isSelected: isSettingsSelected,
              onSettingsTap: onSettingsTap,
            ),
            const SizedBox(height: 16),
          ] else
            const SizedBox(height: 16),
        ],
      ),
    );
  }
}

// ── Logo ──

class _LogoSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: isDesktop
          ? Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: AppColors.deepGreen,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepGreen.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(AppAssets.logo, width: 26, height: 26),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Learnease',
                  style: AppTextStyles.tileTitle.copyWith(
                    color: AppColors.deepGreen,
                  ),
                ),
              ],
            )
          : Column(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.deepGreen,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepGreen.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Image.asset(AppAssets.logo, width: 28, height: 28),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Learnease',
                  style: AppTextStyles.label11Bold.copyWith(
                    color: AppColors.deepGreen,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
    );
  }
}

// ── Rail item ──

class _RailItem extends StatefulWidget {
  final NavRailDestination destination;
  final bool isSelected;
  final VoidCallback onTap;

  const _RailItem({
    required this.destination,
    required this.isSelected,
    required this.onTap,
  });

  @override
  State<_RailItem> createState() => _RailItemState();
}

class _RailItemState extends State<_RailItem>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 150),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.92).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;
    final isSelected = widget.isSelected;
    final isDesktop = context.isDesktop;

    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        child: GestureDetector(
          onTapDown: (_) => _controller.forward(),
          onTapUp: (_) {
            _controller.reverse();
            widget.onTap();
          },
          onTapCancel: () => _controller.reverse(),
          child: AnimatedBuilder(
            animation: _scaleAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _scaleAnimation.value,
                child: child,
              );
            },
            child: Tooltip(
              message: !isDesktop ? d.label : '',
              preferBelow: false,
              waitDuration: const Duration(milliseconds: 600),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeInOut,
                height: 44,
                padding: isDesktop
                    ? const EdgeInsets.symmetric(horizontal: 12)
                    : null,
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.deepGreen.withValues(alpha: 0.08)
                      : _isHovered
                      ? AppColors.surfaceTint
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                  border: isSelected
                      ? Border.all(
                          color: AppColors.deepGreen.withValues(alpha: 0.2),
                          width: 1,
                        )
                      : null,
                ),
                child: Stack(
                  alignment: Alignment.centerLeft,
                  children: [
                    // Active indicator pill
                    if (isSelected)
                      Positioned(
                        left: 0,
                        top: 10,
                        bottom: 10,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          width: 3,
                          decoration: BoxDecoration(
                            color: AppColors.deepGreen,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      ),
                    // Content row
                    Padding(
                      padding: isDesktop
                          ? const EdgeInsets.only(left: 12)
                          : EdgeInsets.zero,
                      child: Row(
                        mainAxisAlignment: isDesktop
                            ? MainAxisAlignment.start
                            : MainAxisAlignment.center,
                        children: [
                          Icon(
                            isSelected ? d.selectedIcon : d.icon,
                            color: isSelected
                                ? AppColors.deepGreen
                                : _isHovered
                                ? AppColors.ink
                                : AppColors.muted,
                            size: 20,
                          ),
                          if (isDesktop) ...[
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                d.label,
                                style: AppTextStyles.label13Bold.copyWith(
                                  color: isSelected
                                      ? AppColors.deepGreen
                                      : _isHovered
                                      ? AppColors.ink
                                      : AppColors.muted,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (d.badgeCount != null && d.badgeCount! > 0)
                              _Badge(count: d.badgeCount!),
                          ],
                        ],
                      ),
                    ),
                    // Mobile badge
                    if (!isDesktop && d.badgeCount != null && d.badgeCount! > 0)
                      Positioned(
                        top: 4,
                        right: 8,
                        child: _Badge(count: d.badgeCount!),
                      ),
                    // Mobile label below icon
                    if (!isDesktop)
                      Positioned(
                        left: 0,
                        right: 0,
                        bottom: 4,
                        child: Center(
                          child: Text(
                            d.label,
                            style: AppTextStyles.label11Bold.copyWith(
                              color: isSelected
                                  ? AppColors.deepGreen
                                  : _isHovered
                                  ? AppColors.ink
                                  : AppColors.muted,
                              fontSize: 9,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── User profile footer ──

class _UserProfileFooter extends StatelessWidget {
  final String name;
  final String role;
  final String initial;
  final bool isSelected;
  final VoidCallback? onSettingsTap;

  const _UserProfileFooter({
    required this.name,
    required this.role,
    required this.initial,
    this.isSelected = false,
    this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDesktop = context.isDesktop;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: isDesktop
          ? _DesktopProfile(
              name: name,
              role: role,
              initial: initial,
              isSelected: isSelected,
              onSettingsTap: onSettingsTap,
            )
          : _TabletProfile(
              initial: initial,
              isSelected: isSelected,
              onSettingsTap: onSettingsTap,
            ),
    );
  }
}

class _DesktopProfile extends StatelessWidget {
  final String name;
  final String role;
  final String initial;
  final bool isSelected;
  final VoidCallback? onSettingsTap;

  const _DesktopProfile({
    required this.name,
    required this.role,
    required this.initial,
    this.isSelected = false,
    this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSettingsTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.deepGreen.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(
                  color: AppColors.deepGreen.withValues(alpha: 0.2),
                  width: 1,
                )
              : null,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: isSelected
                  ? AppColors.deepGreen
                  : AppColors.deepGreen.withValues(alpha: 0.7),
              child: Text(
                initial,
                style: const TextStyle(
                  color: AppColors.surface,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: AppTextStyles.label13Bold.copyWith(
                      color: isSelected ? AppColors.deepGreen : AppColors.ink,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    role,
                    style: AppTextStyles.label11Bold.copyWith(
                      color: AppColors.muted,
                      fontSize: 9,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.settings_outlined,
              color: isSelected ? AppColors.deepGreen : AppColors.muted,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

class _TabletProfile extends StatelessWidget {
  final String initial;
  final bool isSelected;
  final VoidCallback? onSettingsTap;

  const _TabletProfile({
    required this.initial,
    this.isSelected = false,
    this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSettingsTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.deepGreen.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: isSelected
              ? Border.all(
                  color: AppColors.deepGreen.withValues(alpha: 0.2),
                  width: 1,
                )
              : null,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: isSelected
                  ? AppColors.deepGreen
                  : AppColors.deepGreen.withValues(alpha: 0.7),
              child: Text(
                initial,
                style: const TextStyle(
                  color: AppColors.surface,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Icon(
              Icons.settings_outlined,
              color: isSelected ? AppColors.deepGreen : AppColors.muted,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}

// ── Badge ──

class _Badge extends StatelessWidget {
  final int count;

  const _Badge({required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        count > 99 ? '99+' : '$count',
        style: const TextStyle(
          color: AppColors.surface,
          fontSize: 9,
          fontWeight: FontWeight.w800,
          height: 1.2,
        ),
      ),
    );
  }
}
