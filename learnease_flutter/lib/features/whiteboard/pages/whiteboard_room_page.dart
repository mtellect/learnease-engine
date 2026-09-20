import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../providers/room_provider.dart';

/// The video room — camera grid + shared content overlay.
///
/// Renders from [RoomProvider] (roster streams from the mock adapter
/// today, from LiveKit tomorrow). Connection state drives the overlay.
@RoutePage()
class WhiteboardRoomPage extends StatelessWidget {
  final String sessionId;

  const WhiteboardRoomPage({
    super.key,
    @pathParam required this.sessionId,
  });

  @override
  Widget build(BuildContext context) {
    final room = context.watch<RoomProvider>();

    // Grid: local participant last, max 4 visible for POC.
    final participants = room.roster.take(4).toList();

    return Container(
      color: AppColors.ink,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Connection overlay (connecting/reconnecting states)
          if (room.connection != RoomConnectionState.connected)
            const _ConnectionOverlay(),
          // Camera grid
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      for (var i = 0; i < participants.length; i++) ...[
                        if (i > 0) const SizedBox(width: 12),
                        Expanded(
                          child: _CameraPlaceholder(
                            label: participants[i].displayName,
                            active: participants[i].videoEnabled,
                          ),
                        ),
                      ],
                      // Keep at least two tiles so the grid doesn't collapse.
                      if (participants.length < 2) ...[
                        const SizedBox(width: 12),
                        const Expanded(
                          child: _CameraPlaceholder(label: 'Waiting…'),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Shared content overlay
          Positioned(
            bottom: 24,
            left: 24,
            child: Container(
              width: 240,
              height: 160,
              decoration: BoxDecoration(
                color: room.sharing
                    ? AppColors.surface
                    : AppColors.surface.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: room.sharing ? AppColors.deepGreen : AppColors.line,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.screen_share_outlined,
                    size: 32,
                    color: room.sharing ? AppColors.deepGreen : AppColors.muted,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    room.sharing ? 'Screen sharing (you)' : 'Shared content',
                    style: AppTextStyles.tileMeta,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ConnectionOverlay extends StatelessWidget {
  const _ConnectionOverlay();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        color: AppColors.ink.withValues(alpha: 0.6),
        alignment: Alignment.center,
        child: Text(
          'Connecting…',
          style: AppTextStyles.label14Bold.copyWith(color: AppColors.surface),
        ),
      ),
    );
  }
}

class _CameraPlaceholder extends StatelessWidget {
  final String label;
  final bool active;

  const _CameraPlaceholder({required this.label, this.active = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.inkSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: active ? AppColors.deepGreen : AppColors.line,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: AppColors.deepGreen.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person, size: 32, color: AppColors.surface),
          ),
          const SizedBox(height: 12),
          Text(
            label,
            style: AppTextStyles.label14Bold.copyWith(color: AppColors.surface),
          ),
        ],
      ),
    );
  }
}
