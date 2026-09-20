import 'dart:async';

import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/providers/room_provider_state.dart';

/// Transport seam for the live room.
///
/// Today this is implemented by [MockRoomAdapter] (timers + canned roster)
/// so the whiteboard shell is fully clickable with zero RTC dependency.
/// When `livekit_client` is added, a `LiveKitRoomAdapter` implements this
/// same interface and the provider swaps one line — no page changes.
abstract class IRoomAdapter {
  /// Broadcast of the current roster (local + remote participants).
  Stream<List<LiveParticipant>> get roster;

  /// Local media state.
  Stream<bool> get micEnabled;
  Stream<bool> get cameraEnabled;
  Stream<bool> get sharingScreen;

  /// Connection state: disconnected → connecting → connected → reconnecting.
  Stream<RoomConnectionState> get connectionState;

  /// Connect to a room with a server-minted token.
  Future<void> connect({required String url, required String token});

  /// Leave the room and release local media.
  Future<void> disconnect();

  /// Local media controls.
  Future<void> setMicEnabled(bool enabled);
  Future<void> setCameraEnabled(bool enabled);
  Future<void> setScreenShare(bool enabled);

  /// Tutor-only: mute a remote participant.
  Future<void> muteParticipant(String identity);

  /// Tutor-only: remove a remote participant.
  Future<void> removeParticipant(String identity);

  /// Raise/lower the local hand.
  Future<void> setHandRaised(bool raised);
}
