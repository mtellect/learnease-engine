import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:livekit_client/livekit_client.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/providers/room_provider_state.dart';

import 'i_room_adapter.dart';

/// Server-side admin action (mute/remove a remote participant), backed by the
/// generated `live` endpoint. LiveKit's client SDK cannot kick or remotely
/// mute, so those go through the server's RoomService admin API.
typedef LiveRoomAdmin = Future<bool> Function(String roomName, String identity);

/// Real LiveKit RTC transport adapter.
///
/// Wraps a LiveKit [Room] behind [IRoomAdapter] so [RoomProvider] and the
/// whiteboard pages never touch the SDK. Hand-raise is app-level state carried
/// on participant attributes; mute/remove are server admin actions.
class LiveKitRoomAdapter implements IRoomAdapter {
  final LiveRoomAdmin? onMute;
  final LiveRoomAdmin? onRemove;

  LiveKitRoomAdapter({this.onMute, this.onRemove});

  final _rosterCtrl = StreamController<List<LiveParticipant>>.broadcast();
  final _micCtrl = StreamController<bool>.broadcast();
  final _cameraCtrl = StreamController<bool>.broadcast();
  final _sharingCtrl = StreamController<bool>.broadcast();
  final _connCtrl = StreamController<RoomConnectionState>.broadcast();
  final _dataCtrl = StreamController<RoomDataMessage>.broadcast();

  /// LiveKit data-packet topic for whiteboard/control messages.
  static const dataTopic = 'learnease.wb';

  Room? _room;
  EventsListener<RoomEvent>? _listener;
  bool _disposed = false;
  bool _cameraDenied = false;

  @override
  bool get cameraPermissionDenied => _cameraDenied;

  // ── Streams ──────────────────────────────────────────────────────

  @override
  Stream<List<LiveParticipant>> get roster => _rosterCtrl.stream;

  @override
  Stream<bool> get micEnabled => _micCtrl.stream;

  @override
  Stream<bool> get cameraEnabled => _cameraCtrl.stream;

  @override
  Stream<bool> get sharingScreen => _sharingCtrl.stream;

  @override
  Stream<RoomConnectionState> get connectionState => _connCtrl.stream;

  @override
  Stream<RoomDataMessage> get dataMessages => _dataCtrl.stream;

  @override
  Future<void> sendData(List<int> bytes, {bool reliable = true}) async {
    try {
      await _room?.localParticipant?.publishData(
        bytes,
        reliable: reliable,
        topic: dataTopic,
      );
    } catch (_) {
      // Data channel unavailable / permission denied — ignore for POC.
    }
  }

  @override
  Widget? videoViewFor(String identity) {
    final participant = _room?.getParticipantByIdentity(identity);
    if (participant == null) return null;
    for (final pub in participant.videoTrackPublications) {
      final track = pub.track;
      if (!pub.isScreenShare && track is VideoTrack && !pub.muted) {
        return VideoTrackRenderer(track, fit: VideoViewFit.cover);
      }
    }
    return null;
  }

  @override
  Widget? screenShareView() {
    final room = _room;
    if (room == null) return null;
    final participants = <Participant>[
      if (room.localParticipant != null) room.localParticipant!,
      ...room.remoteParticipants.values,
    ];
    for (final p in participants) {
      for (final pub in p.videoTrackPublications) {
        final track = pub.track;
        if (pub.isScreenShare && track is VideoTrack && !pub.muted) {
          return VideoTrackRenderer(track, fit: VideoViewFit.contain);
        }
      }
    }
    return null;
  }

  // ── Lifecycle ────────────────────────────────────────────────────

  @override
  Future<void> connect({required String url, required String token}) async {
    _setConnection(RoomConnectionState.connecting);
    _cameraDenied = false;

    final room = Room(
      roomOptions: const RoomOptions(adaptiveStream: true, dynacast: true),
    );
    _room = room;
    final listener = room.createListener();
    _listener = listener;
    _wireEvents(room, listener);

    await room.connect(url, token, connectOptions: const ConnectOptions());
    _setConnection(RoomConnectionState.connected);
    _emitRoster();
  }

  void _wireEvents(Room room, EventsListener<RoomEvent> listener) {
    listener
      ..on<RoomConnectedEvent>((_) {
        _setConnection(RoomConnectionState.connected);
        _emitRoster();
      })
      ..on<RoomReconnectingEvent>((_) {
        _setConnection(RoomConnectionState.reconnecting);
      })
      ..on<RoomResumingEvent>((_) {
        _setConnection(RoomConnectionState.reconnecting);
      })
      ..on<RoomAttemptReconnectEvent>((_) {
        _setConnection(RoomConnectionState.reconnecting);
      })
      ..on<RoomReconnectedEvent>((_) {
        _setConnection(RoomConnectionState.connected);
        _emitRoster();
      })
      ..on<RoomDisconnectedEvent>((_) {
        _setConnection(RoomConnectionState.disconnected);
      })
      ..on<ParticipantConnectedEvent>((_) => _emitRoster())
      ..on<ParticipantDisconnectedEvent>((_) => _emitRoster())
      ..on<ParticipantAttributesChanged>((_) => _emitRoster())
      ..on<TrackPublishedEvent>((_) => _emitRoster())
      ..on<TrackUnpublishedEvent>((_) => _emitRoster())
      ..on<TrackMutedEvent>((_) => _emitRoster())
      ..on<TrackUnmutedEvent>((_) => _emitRoster())
      ..on<LocalTrackPublishedEvent>((_) => _emitRoster())
      ..on<LocalTrackUnpublishedEvent>((_) => _emitRoster())
      ..on<ActiveSpeakersChangedEvent>((_) => _emitRoster())
      ..on<AudioPlaybackStatusChanged>((event) {
        // Web autoplay: browsers block audio until a user gesture.
        if (!event.isPlaying) unawaited(room.startAudio());
      })
      ..on<DataReceivedEvent>((event) {
        _emit(
          _dataCtrl,
          RoomDataMessage(
            topic: event.topic,
            data: Uint8List.fromList(event.data),
            senderIdentity: event.participant?.identity,
          ),
        );
      });
  }

  @override
  Future<void> disconnect() async {
    final room = _room;
    final listener = _listener;
    _room = null;
    _listener = null;

    // Stop + unpublish every local track first, so the camera/mic capture (and
    // its hardware LED) turns off even if the room teardown is interrupted.
    final local = room?.localParticipant;
    if (local != null) {
      for (final pub in local.trackPublications.values.toList(
        growable: false,
      )) {
        await _stopPublication(local, pub);
      }
    }

    await listener?.dispose();
    if (room != null) {
      await _tryAndSwallow(room.disconnect);
      await room.dispose();
    }
    _setConnection(RoomConnectionState.disconnected);
  }

  /// Release stream controllers. Call when the adapter is no longer needed.
  Future<void> dispose() async {
    _disposed = true;
    await disconnect();
    await _rosterCtrl.close();
    await _micCtrl.close();
    await _cameraCtrl.close();
    await _sharingCtrl.close();
    await _connCtrl.close();
    await _dataCtrl.close();
  }

  // ── Local media ──────────────────────────────────────────────────

  @override
  Future<void> setMicEnabled(bool enabled) async {
    final local = _room?.localParticipant;
    if (local == null) {
      _emit(_micCtrl, false);
      return;
    }
    try {
      if (enabled) {
        await local.setMicrophoneEnabled(true);
      } else {
        await _stopSource(TrackSource.microphone);
      }
      _emit(_micCtrl, _isLocalEnabled(TrackType.AUDIO));
    } catch (_) {
      // Permission denied / no device — report the actual state.
      _emit(_micCtrl, false);
    }
  }

  @override
  Future<void> setCameraEnabled(bool enabled) async {
    final local = _room?.localParticipant;
    if (local == null) {
      _emit(_cameraCtrl, false);
      return;
    }
    if (!enabled) {
      // Use the SDK's own path AND explicitly stop + unpublish, since
      // `setCameraEnabled(false)` only mutes and web teardown can be partial.
      await _tryAndSwallow(() => local.setCameraEnabled(false));
      await _stopSource(TrackSource.camera);
      _emit(_cameraCtrl, false);
      return;
    }
    // Don't re-attempt while denied (avoids re-prompting on every tap).
    if (_cameraDenied) {
      _emit(_cameraCtrl, false);
      return;
    }
    try {
      await local.setCameraEnabled(true);
      _cameraDenied = false;
      _emit(_cameraCtrl, _hasCameraTrack(local));
    } catch (_) {
      // Permission denied / no device — stay off.
      _cameraDenied = true;
      _emit(_cameraCtrl, false);
    }
  }

  @override
  Future<void> setScreenShare(bool enabled) async {
    final local = _room?.localParticipant;
    if (local == null) {
      _emit(_sharingCtrl, false);
      return;
    }
    try {
      if (enabled) {
        await local.setScreenShareEnabled(true);
      } else {
        await _stopSource(TrackSource.screenShareVideo);
      }
      final room = _room;
      _emit(_sharingCtrl, room != null && _isLocalScreenSharing(room));
    } catch (_) {
      // Unsupported / user cancelled the picker — not sharing.
      _emit(_sharingCtrl, false);
    }
  }

  /// Stops and unpublishes every local publication for [source], if any.
  Future<void> _stopSource(TrackSource source) async {
    final local = _room?.localParticipant;
    if (local == null) return;
    final pubs = local.trackPublications.values
        .where((p) => p.source == source)
        .toList(growable: false);
    for (final pub in pubs) {
      await _stopPublication(local, pub);
    }
  }

  /// Stops a single local publication and removes it.
  ///
  /// Also calls the raw `mediaStreamTrack.stop()` so the browser/OS releases
  /// the capture device (camera LED off) even if the SDK teardown is partial.
  Future<void> _stopPublication(
    LocalParticipant local,
    TrackPublication pub,
  ) async {
    final track = pub.track;
    if (track != null) {
      await _tryAndSwallow(track.stop);
      await _tryAndSwallow(track.mediaStreamTrack.stop);
    }
    await _tryAndSwallow(() => local.removePublishedTrack(pub.sid));
  }

  /// Runs [action], swallowing errors — media teardown is best-effort and must
  /// not break the caller.
  Future<void> _tryAndSwallow(Future<void> Function() action) async {
    try {
      await action();
    } catch (_) {
      // Ignore.
    }
  }

  // ── Participant controls ─────────────────────────────────────────

  @override
  Future<void> muteParticipant(String identity) async {
    final roomName = _room?.name;
    final admin = onMute;
    if (admin == null || roomName == null) return;
    await admin(roomName, identity);
  }

  @override
  Future<void> removeParticipant(String identity) async {
    final roomName = _room?.name;
    final admin = onRemove;
    if (admin == null || roomName == null) return;
    await admin(roomName, identity);
  }

  @override
  Future<void> setHandRaised(bool raised) async {
    try {
      await _room?.localParticipant?.setAttributes({
        'handRaised': raised ? 'true' : 'false',
      });
    } catch (_) {
      // Requires canUpdateOwnMetadata on the join token; ignore if denied.
    }
    _emitRoster();
  }

  // ── Roster mapping ───────────────────────────────────────────────

  void _emitRoster() {
    if (_disposed) return;
    final room = _room;
    if (room == null) return;

    final roster = <LiveParticipant>[];
    LiveParticipant? local;
    final localParticipant = room.localParticipant;
    if (localParticipant != null) {
      local = _toLiveParticipant(localParticipant, isLocal: true);
      roster.add(local);
    }
    for (final p in room.remoteParticipants.values) {
      roster.add(_toLiveParticipant(p, isLocal: false));
    }

    _emit(_rosterCtrl, roster);
    if (local != null) {
      _emit(_micCtrl, local.audioEnabled);
      _emit(_cameraCtrl, local.videoEnabled);
      _emit(_sharingCtrl, _isLocalScreenSharing(room));
    }
  }

  LiveParticipant _toLiveParticipant(Participant p, {required bool isLocal}) {
    return LiveParticipant(
      identity: p.identity,
      displayName: p.name.isEmpty ? p.identity : p.name,
      role: _roleFromAttribute(p.attributes['role']),
      audioEnabled: _hasEnabledTrack(p, TrackType.AUDIO),
      videoEnabled: _hasCameraTrack(p),
      handRaised: p.attributes['handRaised'] == 'true',
      isLocal: isLocal,
    );
  }

  UserRole _roleFromAttribute(String? value) => switch (value) {
    'tutor' => UserRole.tutor,
    'agent' => UserRole.agent,
    'admin' => UserRole.admin,
    _ => UserRole.student,
  };

  bool _hasEnabledTrack(Participant p, TrackType kind) {
    for (final pub in p.trackPublications.values) {
      if (pub.kind == kind && !pub.muted) return true;
    }
    return false;
  }

  /// True when the participant has an unmuted **camera** video track.
  ///
  /// Excludes screen-share video, so `cameraOn` never reflects a share.
  bool _hasCameraTrack(Participant p) {
    for (final pub in p.videoTrackPublications) {
      if (!pub.isScreenShare && !pub.muted && pub.track != null) return true;
    }
    return false;
  }

  bool _isLocalEnabled(TrackType kind) {
    final local = _room?.localParticipant;
    if (local == null) return false;
    return _hasEnabledTrack(local, kind);
  }

  bool _isLocalScreenSharing(Room room) {
    final local = room.localParticipant;
    if (local == null) return false;
    for (final pub in local.trackPublications.values) {
      if (pub.source == TrackSource.screenShareVideo && !pub.muted) return true;
    }
    return false;
  }

  // ── Helpers ──────────────────────────────────────────────────────

  void _setConnection(RoomConnectionState state) => _emit(_connCtrl, state);

  void _emit<T>(StreamController<T> c, T value) {
    if (!_disposed && !c.isClosed) c.add(value);
  }
}
