import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_painter/flutter_painter.dart';

import '../services/i_room_adapter.dart';
import '../services/whiteboard_codec.dart';
import 'room_provider_state.dart';
import 'whiteboard_provider_state.dart';

export 'whiteboard_provider_state.dart';

/// Owns the classroom board: the `flutter_painter` controller, tool state,
/// permission gating and leading-mode (present), synced over the room data
/// channel.
///
/// POC sync is full-state: on any drawable change the editor broadcasts the
/// board as `DrawableJsonCodec` JSON; late joiners request a snapshot from the
/// tutor (source of truth). This avoids `flutter_painter`'s lack of stable
/// drawable ids.
class WhiteboardProvider extends ValueNotifier<WhiteboardState> {
  final IRoomAdapter adapter;
  final bool isTutor;
  final PainterController controller;
  final DrawableJsonCodec _codec;

  StreamSubscription<RoomDataMessage>? _dataSub;
  StreamSubscription<RoomConnectionState>? _connSub;
  Timer? _debounce;
  bool _applyingRemote = false;
  String? _lastJson;

  WhiteboardProvider({
    required this.adapter,
    required this.isTutor,
    PainterController? controller,
    DrawableJsonCodec? codec,
  }) : controller = controller ?? PainterController(),
       _codec = codec ?? DrawableJsonCodec(),
       super(const WhiteboardState()) {
    if (isTutor) value = value.copyWith(canAnnotate: true);
    this.controller.background = Colors.white.backgroundDrawable;
    _applyTool();
    this.controller.addListener(_onLocalChange);
    _dataSub = adapter.dataMessages.listen(_onMessage);
    _connSub = adapter.connectionState.listen(_onConnection);
  }

  // ── Local edits → broadcast ──────────────────────────────────────

  void _onLocalChange() {
    if (_applyingRemote) return;
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 150), _broadcastSync);
  }

  Future<void> _broadcastSync() async {
    if (!value.canAnnotate) return;
    try {
      final json = await _codec.encodeJson(controller.drawables);
      if (json == _lastJson) return;
      _lastJson = json;
      await adapter.sendData(WhiteboardMessage.sync(json).encode());
    } catch (_) {
      // Serialization unavailable — ignore for POC.
    }
  }

  /// Tutor: publish the current board so late joiners receive it.
  Future<void> broadcastSnapshot() async {
    if (!isTutor) return;
    _lastJson = null; // force a send even if unchanged
    await _broadcastSync();
  }

  // ── Inbound ──────────────────────────────────────────────────────

  void _onConnection(RoomConnectionState state) {
    if (state != RoomConnectionState.connected) return;
    if (isTutor) {
      broadcastSnapshot();
    } else {
      adapter.sendData(WhiteboardMessage.requestSnapshot().encode());
    }
  }

  void _onMessage(RoomDataMessage message) {
    final msg = WhiteboardMessage.tryDecode(message.data);
    if (msg == null) return;
    switch (msg.type) {
      case WhiteboardMessage.typeSync:
        final json = msg.drawablesJson;
        if (json != null) _applyRemoteSync(json);
      case WhiteboardMessage.typeRequestSnapshot:
        if (isTutor) broadcastSnapshot();
      case WhiteboardMessage.typePermission:
        value = value.copyWith(canAnnotate: msg.canAnnotate);
      case WhiteboardMessage.typePresent:
        value = value.copyWith(
          presentSurface: _surfaceFromName(msg.surface),
          leading: msg.leading,
          locked: msg.locked,
        );
    }
  }

  Future<void> _applyRemoteSync(String json) async {
    if (json == _lastJson) return;
    _debounce?.cancel();
    _applyingRemote = true;
    try {
      final drawables = await _codec.decodeJson(json);
      controller.clearDrawables(newAction: false);
      controller.addDrawables(drawables, newAction: false);
      _lastJson = json;
    } catch (_) {
      // Malformed snapshot — ignore.
    } finally {
      _applyingRemote = false;
    }
  }

  // ── Tools ────────────────────────────────────────────────────────

  void setTool(WhiteboardTool tool) {
    value = value.copyWith(tool: tool);
    _applyTool();
  }

  void setColor(Color color) {
    value = value.copyWith(color: color);
    _applyTool();
  }

  void setStrokeWidth(double width) {
    value = value.copyWith(strokeWidth: width);
    _applyTool();
  }

  void _applyTool() {
    final s = value;
    switch (s.tool) {
      case WhiteboardTool.pen:
        controller.shapeSettings = const ShapeSettings(factory: null);
        controller.freeStyleColor = s.color;
        controller.freeStyleStrokeWidth = s.strokeWidth;
        controller.freeStyleMode = FreeStyleMode.draw;
      case WhiteboardTool.highlighter:
        controller.shapeSettings = const ShapeSettings(factory: null);
        controller.freeStyleColor = s.color.withValues(alpha: 0.35);
        controller.freeStyleStrokeWidth = s.strokeWidth * 3;
        controller.freeStyleMode = FreeStyleMode.draw;
      case WhiteboardTool.eraser:
        controller.shapeSettings = const ShapeSettings(factory: null);
        controller.freeStyleStrokeWidth = s.strokeWidth * 4;
        controller.freeStyleMode = FreeStyleMode.erase;
      case WhiteboardTool.text:
        controller.shapeSettings = const ShapeSettings(factory: null);
        controller.freeStyleMode = FreeStyleMode.none;
        controller.addText();
      case WhiteboardTool.line:
        _shape(LineFactory(), s);
      case WhiteboardTool.arrow:
        _shape(ArrowFactory(), s);
      case WhiteboardTool.rectangle:
        _shape(RectangleFactory(), s);
      case WhiteboardTool.oval:
        _shape(OvalFactory(), s);
    }
  }

  void _shape(ShapeFactory factory, WhiteboardState s) {
    controller.freeStyleMode = FreeStyleMode.none;
    controller.shapeSettings = ShapeSettings(
      factory: factory,
      paint: Paint()
        ..color = s.color
        ..strokeWidth = s.strokeWidth
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  void undo() => controller.undo();
  void redo() => controller.redo();
  void clearBoard() => controller.clearDrawables();

  // ── Tutor controls ───────────────────────────────────────────────

  /// Tutor: allow/deny the student to draw.
  void grantAnnotation(bool canAnnotate) {
    if (!isTutor) return;
    value = value.copyWith(canAnnotate: canAnnotate);
    adapter.sendData(
      WhiteboardMessage.permission(canAnnotate: canAnnotate).encode(),
    );
  }

  /// Tutor: present a surface to the class (leading mode).
  void present(WhiteboardSurface surface, {bool? leading, bool? locked}) {
    if (!isTutor) return;
    final nextLeading = leading ?? value.leading;
    final nextLocked = locked ?? value.locked;
    value = value.copyWith(
      presentSurface: surface,
      leading: nextLeading,
      locked: nextLocked,
    );
    adapter.sendData(
      WhiteboardMessage.present(
        surface: surface.name,
        leading: nextLeading,
        locked: nextLocked,
      ).encode(),
    );
  }

  static WhiteboardSurface _surfaceFromName(String? name) => switch (name) {
    'room' => WhiteboardSurface.room,
    'chat' => WhiteboardSurface.chat,
    'takeHome' => WhiteboardSurface.takeHome,
    _ => WhiteboardSurface.board,
  };

  @override
  void dispose() {
    _debounce?.cancel();
    _dataSub?.cancel();
    _connSub?.cancel();
    controller.removeListener(_onLocalChange);
    controller.dispose();
    super.dispose();
  }
}
