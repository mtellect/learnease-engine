import 'package:learnease_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

/// Live classroom service contract.
///
/// POC: [LiveService] mints real LiveKit access tokens (HS256 JWT) and drives
/// the LiveKit RoomService admin API for mute/remove. When LiveKit keys/URL are
/// not configured it degrades to a mock (canned roster/info, no-op admin) so the
/// Flutter whiteboard stays clickable end-to-end with zero RTC.
abstract class ILiveService {
  /// Mints a join token for a session room.
  ///
  /// Real impl: signs a LiveKit access token with `livekitApiKey`/
  /// `livekitApiSecret` (config/passwords.yaml), room `class-{sessionId}`,
  /// ttl 2h, grants `roomJoin` + publish/subscribe/data.
  Future<LiveSessionToken> sessionToken(
    Session session,
    LiveJoinRequest request,
  );

  /// Session header info (subject/topic/status/recording flag).
  Future<LiveSessionInfo> sessionInfo(Session session, String sessionId);

  /// Room roster (mock-backed for now; later read from LiveKit state).
  Future<List<LiveParticipant>> participants(Session session, String sessionId);

  /// Tutor-only: mute a remote participant's microphone (LiveKit admin API).
  ///
  /// [roomName] is the LiveKit room (`class-{sessionId}`); [identity] is the
  /// remote participant's identity. Returns false when LiveKit is not
  /// configured or the participant/audio track is not found.
  Future<bool> muteParticipant(
    Session session,
    String roomName,
    String identity,
  );

  /// Tutor-only: remove a remote participant from the room (LiveKit admin API).
  Future<bool> removeParticipant(
    Session session,
    String roomName,
    String identity,
  );

  /// Room chat history, oldest first (POC ch.6.3).
  ///
  /// Mock-backed in POC (per-room in-memory list). Real impl reads persisted
  /// messages; the same list also carries `isSystem` room events such as
  /// observer joins so the UI needs no second channel.
  Future<List<LiveChatMessage>> listMessages(
    Session session,
    String sessionId,
  );

  /// Posts a chat message and returns the stored entry (POC ch.6.3).
  Future<LiveChatMessage> sendMessage(
    Session session,
    LiveChatRequest request,
  );

  /// Appends a room event to the chat history (POC ch.6.5).
  ///
  /// Used for policy-visible notices such as "Observer joined" and
  /// "Recording started" so the room surfaces them without a second channel.
  Future<void> appendSystemMessage(
    Session session,
    String sessionId,
    String text,
  );

  /// Logs a drop-in observer join/leave and announces it in the room (6.5).
  ///
  /// Covert observation is never built: every drop-in is VISIBLE (an
  /// `isSystem` chat message with a timestamp) and audit-logged via
  /// `session.log`. Returns true when the notice was recorded.
  Future<bool> noteObserverEvent(
    Session session,
    String sessionId,
    String displayName,
    bool joined,
  );
}
