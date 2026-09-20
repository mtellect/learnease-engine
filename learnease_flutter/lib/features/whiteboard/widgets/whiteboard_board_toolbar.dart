import 'package:flutter/material.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../providers/whiteboard_provider.dart';
import 'whiteboard_bottom_bar.dart';

/// Classroom board toolbar: drawing tools, actions, and tutor controls.
///
/// Shown to the tutor always, and to a student only once the tutor grants
/// annotation. Reuses [WhiteboardControlButton] for visual consistency with
/// the media bar.
class WhiteboardBoardToolbar extends StatelessWidget {
  final WhiteboardProvider provider;

  const WhiteboardBoardToolbar({super.key, required this.provider});

  @override
  Widget build(BuildContext context) {
    final s = provider.value;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _tool(Icons.edit_outlined, 'Pen', WhiteboardTool.pen, s),
                _tool(
                  Icons.brush_outlined,
                  'Marker',
                  WhiteboardTool.highlighter,
                  s,
                ),
                _tool(
                  Icons.auto_fix_normal_outlined,
                  'Eraser',
                  WhiteboardTool.eraser,
                  s,
                ),
                _tool(Icons.text_fields, 'Text', WhiteboardTool.text, s),
                _tool(Icons.horizontal_rule, 'Line', WhiteboardTool.line, s),
                _tool(
                  Icons.arrow_right_alt,
                  'Arrow',
                  WhiteboardTool.arrow,
                  s,
                ),
                _tool(
                  Icons.crop_square,
                  'Rect',
                  WhiteboardTool.rectangle,
                  s,
                ),
                _tool(Icons.circle_outlined, 'Oval', WhiteboardTool.oval, s),
                const _Divider(),
                _action(Icons.undo, 'Undo', provider.undo),
                _action(Icons.redo, 'Redo', provider.redo),
                _action(
                  Icons.delete_outline,
                  'Clear',
                  provider.clearBoard,
                ),
                const _Divider(),
                ..._swatches(s),
                const SizedBox(width: 8),
                ..._widths(s),
              ],
            ),
          ),
          if (provider.isTutor) ...[
            const SizedBox(height: 4),
            _TutorControls(provider: provider),
          ],
        ],
      ),
    );
  }

  Widget _tool(
    IconData icon,
    String label,
    WhiteboardTool tool,
    WhiteboardState s,
  ) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: WhiteboardControlButton(
      icon: icon,
      label: label,
      isActive: s.tool == tool,
      onTap: () => provider.setTool(tool),
    ),
  );

  Widget _action(IconData icon, String label, VoidCallback onTap) => Padding(
    padding: const EdgeInsets.only(right: 8),
    child: WhiteboardControlButton(
      icon: icon,
      label: label,
      isActive: false,
      onTap: onTap,
    ),
  );

  List<Widget> _swatches(WhiteboardState s) {
    const colors = [
      Colors.black,
      Colors.red,
      Colors.blue,
      Colors.green,
    ];
    return [
      for (final c in colors)
        Padding(
          padding: const EdgeInsets.only(right: 6),
          child: GestureDetector(
            onTap: () => provider.setColor(c),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: c,
                shape: BoxShape.circle,
                border: Border.all(
                  color: s.color == c ? AppColors.deepGreen : AppColors.line,
                  width: s.color == c ? 3 : 1,
                ),
              ),
            ),
          ),
        ),
    ];
  }

  List<Widget> _widths(WhiteboardState s) {
    const widths = [2.0, 4.0, 8.0];
    return [
      for (final w in widths)
        Padding(
          padding: const EdgeInsets.only(right: 6),
          child: GestureDetector(
            onTap: () => provider.setStrokeWidth(w),
            child: Container(
              width: 32,
              height: 32,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: s.strokeWidth == w
                    ? AppColors.deepGreen
                    : AppColors.surfaceSoft,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.line),
              ),
              child: Container(
                width: w + 6,
                height: w,
                decoration: BoxDecoration(
                  color: s.strokeWidth == w
                      ? AppColors.surface
                      : AppColors.inkSoft,
                  borderRadius: BorderRadius.circular(w),
                ),
              ),
            ),
          ),
        ),
    ];
  }
}

class _TutorControls extends StatelessWidget {
  final WhiteboardProvider provider;

  const _TutorControls({required this.provider});

  @override
  Widget build(BuildContext context) {
    final s = provider.value;
    return Row(
      children: [
        Switch(
          value: s.canAnnotate,
          onChanged: provider.grantAnnotation,
        ),
        Expanded(
          child: Text('Let student draw', style: AppTextStyles.label11Bold),
        ),
        Text('Leading', style: AppTextStyles.label11Bold),
        Switch(
          value: s.leading,
          onChanged: (v) => provider.present(s.presentSurface, leading: v),
        ),
        Text('Lock', style: AppTextStyles.label11Bold),
        Switch(
          value: s.locked,
          onChanged: (v) => provider.present(s.presentSurface, locked: v),
        ),
      ],
    );
  }
}

class _Divider extends StatelessWidget {
  const _Divider();

  @override
  Widget build(BuildContext context) => Container(
    width: 1,
    height: 36,
    margin: const EdgeInsets.symmetric(horizontal: 8),
    color: AppColors.line,
  );
}
