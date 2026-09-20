import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_room_service.dart';
import 'room_provider_state.dart';

export 'room_provider_state.dart';

/// Owns the join lifecycle: fetch token → connect adapter → stream roster.
///
/// dey_chop provider convention: ValueNotifier + plain state. The page
/// subscribes to [IRoomAdapter] streams; all RTC calls stay behind the
/// adapter so the mock → LiveKit swap touches this file only.
class RoomProvider extends ValueNotifier<RoomProviderState> {
  final IRoomService _service;
  final List<StreamSubscription> _subs = [];
  bool _joined = false;

  RoomProvider(this._service) : super(const RoomProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  List<LiveParticipant> get roster => value.roster;
  bool get micOn => value.micOn;
  bool get cameraOn => value.cameraOn;
  bool get sharing => value.sharing;
  RoomConnectionState get connection => value.connection;

  void _update(RoomProviderState Function(RoomProviderState) cb) =>
      value = cb(value);

  /// Join a session room (idempotent per instance).
  ///
  /// [identity]/[displayName]/[role] are minted into the join token; defaults
  /// are POC placeholders until auth supplies the real profile.
  Future<void> join(
    String sessionId, {
    String identity = 'student-adaeze',
    String displayName = 'Adaeze',
    UserRole role = UserRole.student,
  }) async {
    if (_joined || value.loading) return;
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final token = await _service.sessionToken(
        LiveJoinRequest(
          sessionId: sessionId,
          identity: identity,
          displayName: displayName,
          role: role,
        ),
      );
      final info = await _service.sessionInfo(sessionId);
      final adapter = _service.roomAdapter;

      _subs.addAll([
        adapter.roster.listen(
          (roster) => _update((s) => s.copyWith(roster: roster)),
        ),
        adapter.micEnabled.listen(
          (on) => _update((s) => s.copyWith(micOn: on)),
        ),
        adapter.cameraEnabled.listen(
          (on) => _update((s) => s.copyWith(cameraOn: on)),
        ),
        adapter.sharingScreen.listen(
          (on) => _update((s) => s.copyWith(sharing: on)),
        ),
        adapter.connectionState.listen(
          (c) => _update((s) => s.copyWith(connection: c)),
        ),
      ]);

      await adapter.connect(url: token.url, token: token.token);
      _joined = true;
      _update(
        (s) => s.copyWith(token: token, info: info, loading: false),
      );
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> toggleMic() => _service.roomAdapter.setMicEnabled(!value.micOn);

  Future<void> toggleCamera() async {
    final adapter = _service.roomAdapter;
    if (value.cameraOn) {
      await adapter.setCameraEnabled(false);
    } else if (!adapter.cameraPermissionDenied) {
      // Skip once denied so we don't re-prompt on every tap.
      await adapter.setCameraEnabled(true);
    }
  }

  Future<void> toggleShare() =>
      _service.roomAdapter.setScreenShare(!value.sharing);

  Future<void> toggleHand() async {
    final local = value.roster.where((p) => p.isLocal);
    final raised = local.isNotEmpty && local.first.handRaised;
    await _service.roomAdapter.setHandRaised(!raised);
  }

  Future<void> muteParticipant(String identity) =>
      _service.roomAdapter.muteParticipant(identity);

  Future<void> removeParticipant(String identity) =>
      _service.roomAdapter.removeParticipant(identity);

  /// A view for a participant's camera, or null (caller shows a placeholder).
  Widget? videoViewFor(String identity) =>
      _service.roomAdapter.videoViewFor(identity);

  /// A view for the room's active screen share (local or remote), or null.
  Widget? screenShareView() => _service.roomAdapter.screenShareView();

  /// Leave the room and drop subscriptions (call from the Leave control).
  ///
  /// Best-effort disables local media first so the camera/mic stop before the
  /// transport is torn down, then disconnects.
  Future<void> leave() async {
    _joined = false;
    final adapter = _service.roomAdapter;
    await adapter.setCameraEnabled(false);
    await adapter.setMicEnabled(false);
    await adapter.setScreenShare(false);
    for (final sub in _subs) {
      await sub.cancel();
    }
    _subs.clear();
    await adapter.disconnect();
    _update((s) => s.copyWith(connection: RoomConnectionState.disconnected));
  }

  @override
  void dispose() {
    for (final sub in _subs) {
      sub.cancel();
    }
    _subs.clear();
    // The provider owns the session, so disposal must leave the transport.
    unawaited(_service.roomAdapter.disconnect());
    super.dispose();
  }
}
