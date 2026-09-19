import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../navigation/app_router.gr.dart';
import '../resources/app_colors.dart';

/// A compact settings icon button for the SideNavRail footer.
/// Navigates to the settings shell (child of HomeShellRoute).
class SettingsFooterButton extends StatelessWidget {
  const SettingsFooterButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.router.navigate(const SettingsShellRoute()),
      child: const Icon(
        Icons.settings_outlined,
        color: AppColors.muted,
        size: 20,
      ),
    );
  }
}
