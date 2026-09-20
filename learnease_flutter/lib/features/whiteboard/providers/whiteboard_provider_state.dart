import 'package:flutter/material.dart';

/// Drawing tools available on the classroom board.
enum WhiteboardTool {
  pen,
  highlighter,
  eraser,
  text,
  line,
  arrow,
  rectangle,
  oval,
}

/// Which classroom surface the tutor is presenting to the class.
enum WhiteboardSurface { room, board, chat, takeHome }

/// Classroom board state: local tool + permission + leading-mode (present).
class WhiteboardState {
  final WhiteboardTool tool;
  final Color color;
  final double strokeWidth;

  /// Whether the local user may draw (tutor: yes; student: only when granted).
  final bool canAnnotate;

  /// Surface the tutor is presenting (mirrored to students in leading mode).
  final WhiteboardSurface presentSurface;

  /// Tutor-driven leading mode: students follow the tutor's surface.
  final bool leading;

  /// Hard-follow: students cannot navigate away while true.
  final bool locked;

  const WhiteboardState({
    this.tool = WhiteboardTool.pen,
    this.color = Colors.black,
    this.strokeWidth = 3,
    this.canAnnotate = false,
    this.presentSurface = WhiteboardSurface.board,
    this.leading = true,
    this.locked = false,
  });

  WhiteboardState copyWith({
    WhiteboardTool? tool,
    Color? color,
    double? strokeWidth,
    bool? canAnnotate,
    WhiteboardSurface? presentSurface,
    bool? leading,
    bool? locked,
  }) => WhiteboardState(
    tool: tool ?? this.tool,
    color: color ?? this.color,
    strokeWidth: strokeWidth ?? this.strokeWidth,
    canAnnotate: canAnnotate ?? this.canAnnotate,
    presentSurface: presentSurface ?? this.presentSurface,
    leading: leading ?? this.leading,
    locked: locked ?? this.locked,
  );
}
