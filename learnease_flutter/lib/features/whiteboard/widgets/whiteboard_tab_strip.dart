import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../providers/whiteboard_provider.dart';

/// Segmented surface switcher for the live class: Room · Board · Chat ·
/// Take-Home. The tutor's selection is presented to the class (leading mode);
/// students see the followed tab and are locked out while the tutor locks.
class WhiteboardTabStrip extends StatelessWidget {
  final TabsRouter tabsRouter;

  const WhiteboardTabStrip({super.key, required this.tabsRouter});

  static const _labels = ['Room', 'Board', 'Chat', 'Take-home'];
  static const _surfaces = [
    WhiteboardSurface.room,
    WhiteboardSurface.board,
    WhiteboardSurface.chat,
    WhiteboardSurface.takeHome,
  ];

  @override
  Widget build(BuildContext context) {
    final board = context.watch<WhiteboardProvider>();
    final enabled = board.isTutor || !board.value.locked;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          for (var i = 0; i < _labels.length; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            Expanded(
              child: _Segment(
                label: _labels[i],
                active: tabsRouter.activeIndex == i,
                onTap: enabled
                    ? () {
                        tabsRouter.setActiveIndex(i);
                        if (board.isTutor) board.present(_surfaces[i]);
                      }
                    : null,
              ),
            ),
          ],
          if (!board.isTutor && board.value.leading) ...[
            const SizedBox(width: 8),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.visibility, size: 14, color: AppColors.muted),
                const SizedBox(width: 4),
                Text('Following', style: AppTextStyles.label11Bold),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Segment extends StatelessWidget {
  final String label;
  final bool active;
  final VoidCallback? onTap;

  const _Segment({
    required this.label,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: active ? AppColors.deepGreen : AppColors.surfaceSoft,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.line),
        ),
        child: Text(
          label,
          style: AppTextStyles.label11Bold.copyWith(
            color: active ? AppColors.surface : AppColors.inkSoft,
          ),
        ),
      ),
    );
  }
}
