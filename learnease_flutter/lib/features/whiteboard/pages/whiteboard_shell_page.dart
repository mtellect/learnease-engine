import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/navigation/app_router.gr.dart';
import '../../../../core/resources/app_assets.dart';
import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../../../../core/widgets/learnease_dialog.dart';

/// Shell for live class session — room, chat, take-home handoff.
@RoutePage()
class WhiteboardShellPage extends StatelessWidget {
  final String sessionId;

  const WhiteboardShellPage({
    super.key,
    @pathParam required this.sessionId,
  });

  @override
  Widget build(BuildContext context) {
    return AutoTabsRouter(
      routes: [
        WhiteboardRoomRoute(sessionId: sessionId),
        const WhiteboardChatRoute(),
        const WhiteboardTakeHomeRoute(),
      ],
      builder: (context, child) {
        final tabsRouter = AutoTabsRouter.of(context);

        return Scaffold(
          backgroundColor: AppColors.surfaceSoft,
          body: Column(
            children: [
              _TopBar(sessionId: sessionId),
              Expanded(child: child),
              _BottomBar(tabsRouter: tabsRouter),
            ],
          ),
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  final String sessionId;

  const _TopBar({required this.sessionId});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(AppAssets.logo, width: 28, height: 28),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Mathematics — Fractions', style: AppTextStyles.tileTitle),
              Text('Session: $sessionId · Live', style: AppTextStyles.tileMeta),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.error,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.surface,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 6),
                const Text(
                  'REC',
                  style: TextStyle(
                    color: AppColors.surface,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final TabsRouter tabsRouter;

  const _BottomBar({required this.tabsRouter});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _ControlButton(icon: Icons.mic, label: 'Mic', isActive: true),
          const SizedBox(width: 12),
          _ControlButton(icon: Icons.videocam, label: 'Camera', isActive: true),
          const SizedBox(width: 12),
          _ControlButton(
            icon: Icons.screen_share_outlined,
            label: 'Share',
            isActive: false,
          ),
          const SizedBox(width: 12),
          _ControlButton(
            icon: Icons.back_hand_outlined,
            label: 'Raise hand',
            isActive: false,
          ),
          const SizedBox(width: 24),
          GestureDetector(
            onTap: () => LearneaseDialog.show(
              context,
              title: 'Leave class?',
              message:
                  'Are you sure you want to leave this live session? You can rejoin anytime from Today.',
              confirmLabel: 'Leave',
              destructive: true,
              icon: Icons.logout_outlined,
              onConfirm: () => context.router.maybePop(),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                color: AppColors.error,
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'Leave',
                style: TextStyle(
                  color: AppColors.surface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: isActive ? AppColors.deepGreen : AppColors.surfaceSoft,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.line),
          ),
          child: Icon(
            icon,
            color: isActive ? AppColors.surface : AppColors.inkSoft,
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: AppTextStyles.label11Bold),
      ],
    );
  }
}
