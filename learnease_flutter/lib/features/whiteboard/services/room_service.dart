import 'package:learnease_client/learnease_client.dart';

import 'i_room_adapter.dart';
import 'i_room_service.dart';
import 'livekit_room_adapter.dart';
import 'mock_room_adapter.dart';

export 'i_room_adapter.dart';
export 'i_room_service.dart';

/// Live classroom backend: thin wrapper over the generated `live` endpoint
/// (token, roster, session info, admin mute/remove) plus the RTC transport
/// adapter.
///
/// The transport is chosen here: [MockRoomAdapter] by default so the app runs
/// with zero RTC, or [LiveKitRoomAdapter] when built with
/// `--dart-define=USE_LIVEKIT=true`. Constructor injection still allows tests
/// to pass an explicit adapter.
class RoomService implements IRoomService {
  final EndpointLive live;
  final IRoomAdapter _adapter;

  RoomService({required this.live, IRoomAdapter? adapter})
    : _adapter = adapter ?? _defaultAdapter(live);

  static IRoomAdapter _defaultAdapter(EndpointLive live) {
    if (const bool.fromEnvironment('USE_LIVEKIT')) {
      return LiveKitRoomAdapter(
        onMute: (roomName, identity) =>
            live.muteParticipant(roomName, identity),
        onRemove: (roomName, identity) =>
            live.removeParticipant(roomName, identity),
      );
    }
    return MockRoomAdapter();
  }

  @override
  Future<LiveSessionToken> sessionToken(LiveJoinRequest request) =>
      live.sessionToken(request);

  @override
  Future<LiveSessionInfo> sessionInfo(String sessionId) =>
      live.sessionInfo(sessionId);

  @override
  Future<List<LiveParticipant>> participants(String sessionId) =>
      live.participants(sessionId);

  @override
  IRoomAdapter get roomAdapter => _adapter;
}
