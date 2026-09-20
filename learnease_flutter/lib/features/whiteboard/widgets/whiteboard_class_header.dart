import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/resources/app_assets.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import 'whiteboard_tab_strip.dart';

/// Compact class header: brand + session meta, surface tabs, and live status.
///
/// Merges the former top bar and tab strip into a single low-height row for
/// web/desktop; stacks the tabs under the brand on narrow screens.
class WhiteboardClassHeader extends StatelessWidget {
  final String sessionId;
  final TabsRouter tabsRouter;

  const WhiteboardClassHeader({
    super.key,
    required this.sessionId,
    required this.tabsRouter,
  });

  static const _desktopBreakpoint = 900.0;

  @override
  Widget build(BuildContext context) {
    final wide = MediaQuery.sizeOf(context).width >= _desktopBreakpoint;
    final tabs = WhiteboardTabStrip(tabsRouter: tabsRouter);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: wide
          ? Row(
              children: [
                Expanded(child: _Brand(sessionId: sessionId)),
                tabs,
                const SizedBox(width: 14),
                const _LiveBadge(),
                const SizedBox(width: 4),
                const _SettingsButton(),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: _Brand(sessionId: sessionId)),
                    const _LiveBadge(),
                    const SizedBox(width: 4),
                    const _SettingsButton(),
                  ],
                ),
                const SizedBox(height: 8),
                tabs,
              ],
            ),
    );
  }
}

class _Brand extends StatelessWidget {
  final String sessionId;

  const _Brand({required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.asset(AppAssets.logo, width: 26, height: 26),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Mathematics — Fractions',
                style: AppTextStyles.label14Bold,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                'Session $sessionId · Live',
                style: AppTextStyles.label11Bold.copyWith(
                  color: AppColors.muted,
                  fontWeight: FontWeight.w400,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

/// Red REC pill shown while the session is recording.
class _LiveBadge extends StatelessWidget {
  const _LiveBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.error,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 7,
            height: 7,
            decoration: const BoxDecoration(
              color: AppColors.surface,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          const Text(
            'REC',
            style: TextStyle(
              color: AppColors.surface,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsButton extends StatelessWidget {
  const _SettingsButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      visualDensity: VisualDensity.compact,
      tooltip: 'Session settings',
      icon: const Icon(Icons.settings_outlined, size: 20),
      onPressed: () {},
    );
  }
}
