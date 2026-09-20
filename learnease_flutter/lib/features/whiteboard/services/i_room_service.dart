import 'package:learnease_client/learnease_client.dart';

import 'i_room_adapter.dart';

/// Live classroom data contract.
///
/// POC: the concrete service wraps the generated `live` endpoint (canned),
/// and RTC state is mocked through the [IRoomAdapter] binding. When the
/// real `livekit_client` SDK is added, only the [IRoomAdapter] binding
/// changes (mock → LiveKitRoomAdapter) — pages and providers never touch
/// the SDK.
abstract class IRoomService {
  /// Join token + URL for a session room (server-minted; mock when LiveKit is
  /// not configured server-side).
  Future<LiveSessionToken> sessionToken(LiveJoinRequest request);

  /// Session header info (subject/topic/status/recording flag).
  Future<LiveSessionInfo> sessionInfo(String sessionId);

  /// Room roster (server-mocked for now; later read from LiveKit state).
  Future<List<LiveParticipant>> participants(String sessionId);

  /// Transport adapter: mock today, real LiveKit SDK tomorrow.
  IRoomAdapter get roomAdapter;
}
