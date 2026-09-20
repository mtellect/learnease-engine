import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_flutter/core/resources/app_text_styles.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/widgets/learnease_dialog.dart';
import '../providers/room_provider.dart';

/// Bottom control bar for the live class: mic, camera, share, hand, leave.
/// Binds to [RoomProvider] for state + toggles.
///
/// On web/desktop it collapses to icon-only controls to stay compact.
class WhiteboardBottomBar extends StatelessWidget {
  const WhiteboardBottomBar({super.key});

  static const _desktopBreakpoint = 900.0;

  @override
  Widget build(BuildContext context) {
    final room = context.watch<RoomProvider>();
    final compact = MediaQuery.sizeOf(context).width >= _desktopBreakpoint;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16,
        vertical: compact ? 8 : 12,
      ),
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
            compact: compact,
          ),
          SizedBox(width: compact ? 8 : 12),
          WhiteboardControlButton(
            icon: Icons.videocam,
            label: 'Camera',
            isActive: room.cameraOn,
            onTap: room.toggleCamera,
            compact: compact,
          ),
          SizedBox(width: compact ? 8 : 12),
          WhiteboardControlButton(
            icon: Icons.screen_share_outlined,
            label: 'Share',
            isActive: room.sharing,
            onTap: room.toggleShare,
            compact: compact,
          ),
          SizedBox(width: compact ? 8 : 12),
          WhiteboardControlButton(
            icon: Icons.back_hand_outlined,
            label: 'Raise hand',
            isActive: _localHandRaised(room),
            onTap: room.toggleHand,
            compact: compact,
          ),
          SizedBox(width: compact ? 16 : 24),
          _LeaveButton(compact: compact),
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
  final bool compact;

  const _LeaveButton({this.compact = false});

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
        onConfirm: () async {
          // Turn off local media and disconnect before leaving the route.
          await context.read<RoomProvider>().leave();
          if (context.mounted) context.router.maybePop();
        },
      ),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 20,
          vertical: compact ? 8 : 10,
        ),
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

/// Media-control button. Active = filled brand green.
///
/// When [compact] (web/desktop) it renders as an icon-only circle with a
/// tooltip; otherwise the label shows beneath the icon.
class WhiteboardControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  final VoidCallback? onTap;
  final bool compact;

  const WhiteboardControlButton({
    super.key,
    required this.icon,
    required this.label,
    required this.isActive,
    this.onTap,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final diameter = compact ? 36.0 : 44.0;

    final button = Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        color: isActive ? AppColors.deepGreen : AppColors.surfaceSoft,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.line),
      ),
      child: Icon(
        icon,
        size: compact ? 18 : 24,
        color: isActive ? AppColors.surface : AppColors.inkSoft,
      ),
    );

    if (compact) {
      return Tooltip(
        message: label,
        child: GestureDetector(onTap: onTap, child: button),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          button,
          const SizedBox(height: 4),
          Text(label, style: AppTextStyles.label11Bold),
        ],
      ),
    );
  }
}
