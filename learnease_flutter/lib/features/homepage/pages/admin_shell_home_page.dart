import 'package:flutter/material.dart';

import '../../../core/extensions/responsive_ext.dart';
import '../../../core/resources/app_assets.dart';
import '../../../core/resources/app_colors.dart';
import '../../../core/resources/app_text_styles.dart';

class AdminShellHomePage extends StatelessWidget {
  const AdminShellHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surfaceSoft,
      body: Row(
        children: [
          _SideNav(),
          Expanded(child: _AdminContent()),
        ],
      ),
    );
  }
}

class _SideNav extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      decoration: const BoxDecoration(
        color: AppColors.deepGreen,
        border: Border(right: BorderSide(color: AppColors.line)),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(context.pagePadding),
            child: Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    AppAssets.logo,
                    width: 32,
                    height: 32,
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  'Learnease',
                  style: AppTextStyles.topBarTitle.copyWith(
                    color: AppColors.surface,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: AppColors.line, height: 1),
          _NavItem(icon: Icons.dashboard_outlined, label: 'Dashboard'),
          _NavItem(icon: Icons.school_outlined, label: 'Tutors'),
          _NavItem(icon: Icons.people_outline, label: 'Students'),
          _NavItem(icon: Icons.business_outlined, label: 'Agencies'),
          _NavItem(icon: Icons.analytics_outlined, label: 'Analytics'),
          _NavItem(icon: Icons.settings_outlined, label: 'Settings'),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.surface.withValues(alpha: 0.7)),
      title: Text(
        label,
        style: context.textStyle14.copyWith(color: AppColors.surface),
      ),
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    );
  }
}

class _AdminContent extends StatelessWidget {
  const _AdminContent();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('Platform overview — tutors, students, agencies, analytics'),
    );
  }
}
