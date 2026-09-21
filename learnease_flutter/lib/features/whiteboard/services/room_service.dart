import 'package:learnease_client/learnease_client.dart';

import 'i_room_adapter.dart';
import 'i_room_service.dart';

export 'i_room_adapter.dart';
export 'i_room_service.dart';

/// Live classroom backend: thin wrapper over the generated `live` endpoint
/// (token, roster, session info, admin mute/remove) plus the RTC transport
/// adapter.
///
/// The transport is injected — the adapter is chosen once at startup
/// (`StartUpService.registerServices`): a mock by default so the app runs with
/// zero RTC, or the LiveKit SDK when built with `--dart-define=USE_LIVEKIT=true`.
/// Tests pass their own adapter.
class RoomService implements IRoomService {
  final EndpointLive live;
  final IRoomAdapter adapter;

  RoomService({required this.live, required this.adapter});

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
  IRoomAdapter get roomAdapter => adapter;

  @override
  Future<List<LiveChatMessage>> listMessages(String sessionId) =>
      live.listChatMessages(sessionId);

  @override
  Future<LiveChatMessage> sendMessage({
    required String sessionId,
    required String authorIdentity,
    required String authorName,
    required UserRole authorRole,
    required String text,
  }) => live.sendChatMessage(
    LiveChatRequest(
      sessionId: sessionId,
      authorIdentity: authorIdentity,
      authorName: authorName,
      authorRole: authorRole,
      text: text,
    ),
  );
}
