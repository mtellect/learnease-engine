import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/navigation/app_router.gr.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';
import '../../../core/widgets/page_header.dart';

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

        return Align(
          alignment: Alignment.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: context.maxContentWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(
                    context.pagePadding,
                    context.pagePadding,
                    context.pagePadding,
                    0,
                  ),
                  child: PageHeader(
                    eyebrow: 'Account',
                    title: 'Settings',
                    subtitle: 'Manage your profile and preferences',
                    bottom: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          for (var i = 0; i < _tabs.length; i++) ...[
                            _TabItem(
                              label: _tabs[i],
                              icon: _icons[i],
                              selectedIcon: _selectedIcons[i],
                              isSelected: tabsRouter.activeIndex == i,
                              onTap: () => tabsRouter.setActiveIndex(i),
                            ),
                            if (i < _tabs.length - 1) const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Divider(height: 1, color: AppColors.line),
                Expanded(child: child),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _TabItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final bool isSelected;
  final VoidCallback onTap;

  const _TabItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.deepGreen.withValues(alpha: 0.08)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          border: isSelected
              ? Border.all(
                  color: AppColors.deepGreen.withValues(alpha: 0.2),
                  width: 1,
                )
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isSelected ? selectedIcon : icon,
              size: 18,
              color: isSelected ? AppColors.deepGreen : AppColors.muted,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: AppTextStyles.label13Bold.copyWith(
                color: isSelected ? AppColors.deepGreen : AppColors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
