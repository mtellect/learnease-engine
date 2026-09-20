import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_painter/flutter_painter.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/app_colors.dart';
import '../providers/whiteboard_provider.dart';
import '../widgets/whiteboard_board_toolbar.dart';

/// The classroom board — a single-page collaborative canvas.
///
/// The tutor draws and (optionally) grants the student annotation; students
/// are read-only until granted. Content syncs over the room data channel.
@RoutePage()
class WhiteboardBoardPage extends StatelessWidget {
  const WhiteboardBoardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final board = context.watch<WhiteboardProvider>();
    final canAnnotate = board.value.canAnnotate;

    return Container(
      color: AppColors.surface,
      child: Column(
        children: [
          Expanded(
            child: IgnorePointer(
              // Students can view but not draw until the tutor grants access.
              ignoring: !canAnnotate,
              child: FlutterPainter(controller: board.controller),
            ),
          ),
          if (canAnnotate || board.isTutor)
            WhiteboardBoardToolbar(provider: board),
        ],
      ),
    );
  }
}
