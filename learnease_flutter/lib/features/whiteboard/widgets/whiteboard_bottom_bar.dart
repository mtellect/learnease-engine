import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/widgets/learnease_dialog.dart';
import '../providers/room_provider.dart';

/// Bottom control bar for the live class: mic, camera, share, hand, leave.
/// Binds to [RoomProvider] for state + toggles.
class WhiteboardBottomBar extends StatelessWidget {
  final TabsRouter tabsRouter;

  const WhiteboardBottomBar({super.key, required this.tabsRouter});

  @override
  Widget build(BuildContext context) {
    final room = context.watch<RoomProvider>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          WhiteboardControlButton(
            icon: Icons.mic,
            label: 'Mic',
            isActive: room.micOn,
            onTap: room.toggleMic,
          ),
          const SizedBox(width: 12),
          WhiteboardControlButton(
            icon: Icons.videocam,
            label: 'Camera',
            isActive: room.cameraOn,
            onTap: room.toggleCamera,
          ),
          const SizedBox(width: 12),
          WhiteboardControlButton(
            icon: Icons.screen_share_outlined,
            label: 'Share',
            isActive: room.sharing,
            onTap: room.toggleShare,
          ),
          const SizedBox(width: 12),
          WhiteboardControlButton(
            icon: Icons.back_hand_outlined,
            label: 'Raise hand',
            isActive: _localHandRaised(room),
            onTap: room.toggleHand,
          ),
          const SizedBox(width: 24),
          const _LeaveButton(),
        ],
      ),
    );
  }

  bool _localHandRaised(RoomProvider room) {
    final local = room.roster.where((p) => p.isLocal);
    return local.isNotEmpty && local.first.handRaised;
  }
}

/// Red "Leave" pill with a confirmation dialog; pops the shell on confirm.
class _LeaveButton extends StatelessWidget {
  const _LeaveButton();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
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
    );
  }
}

/// Circular media-control button (active = filled brand green).
class WhiteboardControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback? onTap;

  const WhiteboardControlButton({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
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
      ),
    );
  }
}
