import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/providers/room_provider_state.dart';

/// An application-level data message carried over the room's data channel
/// (whiteboard ops, chat, tutor controls). LiveKit's client SDK exposes this
/// as `publishData` / `DataReceivedEvent`.
class RoomDataMessage {
  final String? topic;
  final Uint8List data;
  final String? senderIdentity;

  const RoomDataMessage({
    required this.data,
    this.topic,
    this.senderIdentity,
  });
}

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

  /// Whether enabling the camera has failed (permission denied / no device).
  ///
  /// Callers should not retry `setCameraEnabled(true)` while true, to avoid
  /// re-prompting. Resets when the adapter reconnects.
  bool get cameraPermissionDenied;

  /// Tutor-only: mute a remote participant.
  Future<void> muteParticipant(String identity);

  /// Tutor-only: remove a remote participant.
  Future<void> removeParticipant(String identity);

  /// Raise/lower the local hand.
  Future<void> setHandRaised(bool raised);

  /// Application-level data messages (whiteboard ops, chat, tutor controls).
  ///
  /// Broadcast; empty in the mock unless [sendData] echoes locally.
  Stream<RoomDataMessage> get dataMessages;

  /// Publish an application-level data message to the room.
  ///
  /// [reliable] maps to LiveKit's reliable (ordered) vs lossy (fast) delivery.
  Future<void> sendData(List<int> bytes, {bool reliable = true});

  /// A view for [identity]'s camera video track, or null when there is none
  /// (callers render a placeholder). Keeps the RTC SDK out of the UI.
  Widget? videoViewFor(String identity);

  /// A view for the room's active screen share (local or remote), or null.
  Widget? screenShareView();
}
