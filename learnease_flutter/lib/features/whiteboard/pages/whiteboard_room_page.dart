import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';

/// The video room — camera grid + shared content overlay.
@RoutePage()
class WhiteboardRoomPage extends StatelessWidget {
  final String sessionId;

  const WhiteboardRoomPage({
    super.key,
    @pathParam required this.sessionId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.ink,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Camera grid
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Expanded(
                  child: Row(
                    children: [
                      Expanded(child: _CameraPlaceholder(label: 'Tutor')),
                      const SizedBox(width: 12),
                      Expanded(child: _CameraPlaceholder(label: 'Student')),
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
                color: AppColors.surface.withValues(alpha: 0.9),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.line),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.screen_share_outlined, size: 32, color: AppColors.muted),
                  const SizedBox(height: 8),
                  Text('Shared content', style: AppTextStyles.tileMeta),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CameraPlaceholder extends StatelessWidget {
  final String label;
  const _CameraPlaceholder({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.inkSoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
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
