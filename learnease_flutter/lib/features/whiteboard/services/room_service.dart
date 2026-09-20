import 'package:learnease_client/learnease_client.dart';

import 'i_room_adapter.dart';
import 'i_room_service.dart';
import 'livekit_room_adapter.dart';

export 'i_room_adapter.dart';
export 'i_room_service.dart';

/// Live classroom backend: thin wrapper over the generated `live`
/// endpoint (currently canned: token, roster, session info) plus the
/// RTC transport adapter (currently [MockRoomAdapter]).
///
/// The transport is constructor-injected so `core/startup` (get_it) can
/// swap mock → real LiveKit SDK behind [IRoomAdapter] with no page or
/// provider changes.
class RoomService implements IRoomService {
  final EndpointLive live;
  final IRoomAdapter _adapter;

  RoomService({required this.live, IRoomAdapter? adapter})
    : _adapter = adapter ?? LiveKitRoomAdapter();

  @override
  Future<LiveSessionToken> sessionToken(String sessionId) =>
      live.sessionToken(sessionId);

  @override
  Future<LiveSessionInfo> sessionInfo(String sessionId) =>
      live.sessionInfo(sessionId);

  @override
  Future<List<LiveParticipant>> participants(String sessionId) =>
      live.participants(sessionId);

  @override
  IRoomAdapter get roomAdapter => _adapter;
}
