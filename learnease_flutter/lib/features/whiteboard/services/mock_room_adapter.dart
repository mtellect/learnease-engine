import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/providers/room_provider_state.dart';

import 'i_room_adapter.dart';

/// Mock RTC transport: behaves like a LiveKit room with scripted state.
///
/// - connect() waits ~800ms, emits `connected`, then the canned roster.
/// - A timer flips the tutor's hand/video every ~12s so the UI visibly
///   reacts without any network.
/// - Local toggles (mic/camera/share/hand) update the local participant.
///
/// Swap for `LiveKitRoomAdapter` (real `livekit_client` SDK) behind the
/// same [IRoomAdapter] interface when going live.
class MockRoomAdapter implements IRoomAdapter {
  final _roster = StreamController<List<LiveParticipant>>.broadcast();
  final _mic = StreamController<bool>.broadcast();
  final _camera = StreamController<bool>.broadcast();
  final _sharing = StreamController<bool>.broadcast();
  final _connection = StreamController<RoomConnectionState>.broadcast();
  final _data = StreamController<RoomDataMessage>.broadcast();

  List<LiveParticipant> _current = [];
  bool _micOn = true;
  bool _cameraOn = true;
  bool _disposed = false;
  Timer? _script;

  @override
  Stream<List<LiveParticipant>> get roster => _roster.stream;

  @override
  Stream<bool> get micEnabled => _mic.stream;

  @override
  Stream<bool> get cameraEnabled => _camera.stream;

  @override
  Stream<bool> get sharingScreen => _sharing.stream;

  @override
  Stream<RoomConnectionState> get connectionState => _connection.stream;

  @override
  Stream<RoomDataMessage> get dataMessages => _data.stream;

  @override
  Future<void> sendData(List<int> bytes, {bool reliable = true}) async {
    // Loopback: the mock has no peers, so echo locally so a single client can
    // still exercise the sync path end-to-end.
    _emit(_data, RoomDataMessage(data: Uint8List.fromList(bytes)));
  }

  @override
  Widget? videoViewFor(String identity) => null;

  @override
  Widget? screenShareView() => null;

  @override
  bool get cameraPermissionDenied => false;

  @override
  Future<void> connect({required String url, required String token}) async {
    _emit(_connection, RoomConnectionState.connecting);
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (_disposed) return;
    _current = [
      LiveParticipant(
        identity: 'local-student',
        displayName: 'You',
        role: UserRole.student,
        audioEnabled: _micOn,
        videoEnabled: _cameraOn,
        handRaised: false,
        isLocal: true,
      ),
      LiveParticipant(
        identity: 'tutor-jane',
        displayName: 'Jane (Tutor)',
        role: UserRole.tutor,
        audioEnabled: true,
        videoEnabled: true,
        handRaised: false,
        isLocal: false,
      ),
    ];
    _emit(_connection, RoomConnectionState.connected);
    _emit(_roster, _current);
    // Publish the initial local media state so the UI reflects it.
    _emit(_mic, _micOn);
    _emit(_camera, _cameraOn);
    // Scripted liveness: tutor waves video/hand periodically.
    var tick = 0;
    _script = Timer.periodic(const Duration(seconds: 12), (_) {
      if (_disposed) return;
      tick++;
      _current = [
        for (final p in _current)
          if (p.role == UserRole.tutor)
            LiveParticipant(
              identity: p.identity,
              displayName: p.displayName,
              role: p.role,
              audioEnabled: p.audioEnabled,
              videoEnabled: tick.isEven,
              handRaised: tick.isOdd,
              isLocal: p.isLocal,
            )
          else
            p,
      ];
      _emit(_roster, _current);
    });
  }

  @override
  Future<void> disconnect() async {
    _script?.cancel();
    _emit(_connection, RoomConnectionState.disconnected);
    _current = [];
  }

  @override
  Future<void> setMicEnabled(bool enabled) async {
    _micOn = enabled;
    _emit(_mic, enabled);
    _patchLocal((p) => _copy(p, audioEnabled: enabled));
  }

  @override
  Future<void> setCameraEnabled(bool enabled) async {
    _cameraOn = enabled;
    _emit(_camera, enabled);
    _patchLocal((p) => _copy(p, videoEnabled: enabled));
  }

  @override
  Future<void> setScreenShare(bool enabled) async {
    _emit(_sharing, enabled);
  }

  @override
  Future<void> muteParticipant(String identity) async {
    _current = [
      for (final p in _current)
        p.identity == identity ? _copy(p, audioEnabled: false) : p,
    ];
    _emit(_roster, _current);
  }

  @override
  Future<void> removeParticipant(String identity) async {
    _current = [
      for (final p in _current)
        if (p.identity != identity) p,
    ];
    _emit(_roster, _current);
  }

  @override
  Future<void> setHandRaised(bool raised) async {
    _patchLocal((p) => _copy(p, handRaised: raised));
  }

  void _patchLocal(
    LiveParticipant Function(LiveParticipant p) update,
  ) {
    _current = [for (final p in _current) p.isLocal ? update(p) : p];
    _emit(_roster, _current);
  }

  LiveParticipant _copy(
    LiveParticipant p, {
    bool? audioEnabled,
    bool? videoEnabled,
    bool? handRaised,
  }) => LiveParticipant(
    identity: p.identity,
    displayName: p.displayName,
    role: p.role,
    audioEnabled: audioEnabled ?? p.audioEnabled,
    videoEnabled: videoEnabled ?? p.videoEnabled,
    handRaised: handRaised ?? p.handRaised,
    isLocal: p.isLocal,
  );

  void _emit<T>(StreamController<T> c, T value) {
    if (!_disposed && !c.isClosed) c.add(value);
  }

  /// Release timers + streams (call from provider dispose).
  void dispose() {
    _disposed = true;
    _script?.cancel();
    _roster.close();
    _mic.close();
    _camera.close();
    _sharing.close();
    _connection.close();
    _data.close();
  }
}
