import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../providers/room_provider.dart';

/// The video room — camera grid + shared-content overlay.
///
/// Renders from [RoomProvider]; camera tiles use the adapter's video views
/// (LiveKit) and fall back to a placeholder when no track exists.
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
    final share = room.screenShareView();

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
                          child: _ParticipantTile(
                            participant: participants[i],
                            view: room.videoViewFor(participants[i].identity),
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
          // Shared screen overlay — renders the actual share (local or remote).
          if (share != null)
            Positioned(
              bottom: 24,
              left: 24,
              child: _SharedScreen(view: share),
            )
          else if (room.sharing)
            const Positioned(
              bottom: 24,
              left: 24,
              child: _SharedScreenPlaceholder(),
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

/// A participant tile: the camera video (with a name pill) or a placeholder.
class _ParticipantTile extends StatelessWidget {
  final LiveParticipant participant;
  final Widget? view;

  const _ParticipantTile({required this.participant, this.view});

  @override
  Widget build(BuildContext context) {
    final observer = participant.role == UserRole.observer;
    final view = this.view;
    if (view == null) {
      return _CameraPlaceholder(
        label: participant.displayName,
        active: participant.videoEnabled,
        badge: observer ? 'Observer' : null,
      );
    }
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Stack(
        fit: StackFit.expand,
        children: [
          view,
          Positioned(
            left: 8,
            bottom: 8,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _NamePill(participant.displayName),
                if (observer) ...[
                  const SizedBox(width: 6),
                  _ObserverPill(),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraPlaceholder extends StatelessWidget {
  final String label;
  final bool active;
  final String? badge;

  const _CameraPlaceholder({
    required this.label,
    this.active = false,
    this.badge,
  });

  @override
  Widget build(BuildContext context) {
    final badge = this.badge;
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
          if (badge != null) ...[
            const SizedBox(height: 6),
            _ObserverPill(label: badge),
          ],
        ],
      ),
    );
  }
}

/// Visible observer marker (spec 6.5): drop-ins are always identified.
class _ObserverPill extends StatelessWidget {
  final String label;

  const _ObserverPill({this.label = 'Observer'});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.gold,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.visibility, size: 11, color: AppColors.ink),
          const SizedBox(width: 4),
          Text(
            label,
            style: AppTextStyles.label11Bold.copyWith(color: AppColors.ink),
          ),
        ],
      ),
    );
  }
}

class _NamePill extends StatelessWidget {
  final String label;

  const _NamePill(this.label);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.ink.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: AppTextStyles.label11Bold.copyWith(color: AppColors.surface),
      ),
    );
  }
}

/// Picture-in-picture shared screen (the real video track).
class _SharedScreen extends StatelessWidget {
  final Widget view;

  const _SharedScreen({required this.view});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      height: 220,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: AppColors.inkSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.deepGreen, width: 2),
      ),
      child: view,
    );
  }
}

class _SharedScreenPlaceholder extends StatelessWidget {
  const _SharedScreenPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,
      height: 220,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.deepGreen),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.screen_share_outlined,
            size: 32,
            color: AppColors.deepGreen,
          ),
          const SizedBox(height: 8),
          Text('Screen sharing…', style: AppTextStyles.tileMeta),
        ],
      ),
    );
  }
}
