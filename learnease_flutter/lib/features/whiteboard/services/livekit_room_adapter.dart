import 'dart:async';

import 'package:livekit_client/livekit_client.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/features/whiteboard/providers/room_provider_state.dart';

import 'i_room_adapter.dart';

class LiveKitRoomAdapter implements IRoomAdapter {
  final _rosterCtrl = StreamController<List<LiveParticipant>>.broadcast();
  final _micCtrl = StreamController<bool>.broadcast();
  final _cameraCtrl = StreamController<bool>.broadcast();
  final _sharingCtrl = StreamController<bool>.broadcast();
  final _connCtrl = StreamController<RoomConnectionState>.broadcast();

  LiveKitClient? _client;
  Room? _room;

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
  Future<void> connect({required String url, required String token}) async {
    _connCtrl.add(RoomConnectionState.connecting);
    _client = LiveKitClient();
    _room = Room(
      roomOptions: const RoomOptions(),
    );

    await _room!.connect(
      url,
      token,
      connectOptions: const ConnectOptions(),
    );

    _connCtrl.add(RoomConnectionState.connected);
  }

  @override
  Future<void> setMicEnabled(bool enabled) async {
    _micCtrl.add(enabled);
  }

  @override
  Future<void> setCameraEnabled(bool enabled) async {
    _cameraCtrl.add(enabled);
  }

  @override
  Future<void> setScreenShare(bool enabled) async {
    _sharingCtrl.add(enabled);
  }

  @override
  Future<void> muteParticipant(String identity) async {
    // TODO: implement mute
  }

  @override
  Future<void> removeParticipant(String identity) async {
    // TODO: implement remove
  }

  @override
  Future<void> setHandRaised(bool raised) async {
    // TODO: implement hand raise
  }

  @override
  Future<void> disconnect() async {
    _room?.dispose();
    _room = null;
  }
}
