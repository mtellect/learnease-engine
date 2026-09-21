import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/live/services/i_live_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Live classroom endpoint (POC).
//
// Thin delegation layer over [ILiveService] (registered via [StartupService]).
// The service mints real LiveKit access tokens and drives the LiveKit
// RoomService admin API for mute/remove; it degrades to a mock when LiveKit is
// not configured. The Flutter side never changes: IRoomService hides the
// transport.

/// Live classroom session data: tokens, roster and session info.
class LiveEndpoint extends Endpoint {
  ILiveService get _service => GetIt.instance<ILiveService>();

  /// Mints a join token for a live session room.
  ///
  /// The returned token/url are consumed by `LiveKitRoomAdapter` on the Flutter
  /// side. [request] carries the opaque identity, display name and role.
  Future<LiveSessionToken> sessionToken(
    Session session,
    LiveJoinRequest request,
  ) => _service.sessionToken(session, request);

  /// Roster for a live session room (POC: canned tutor + student).
  Future<List<LiveParticipant>> participants(
    Session session,
    String sessionId,
  ) => _service.participants(session, sessionId);

  /// Session info for the room header (POC: canned subject/topic).
  Future<LiveSessionInfo> sessionInfo(
    Session session,
    String sessionId,
  ) => _service.sessionInfo(session, sessionId);

  /// Tutor-only: mute a remote participant's microphone.
  Future<bool> muteParticipant(
    Session session,
    String roomName,
    String identity,
  ) => _service.muteParticipant(session, roomName, identity);

  /// Tutor-only: remove a remote participant from the room.
  Future<bool> removeParticipant(
    Session session,
    String roomName,
    String identity,
  ) => _service.removeParticipant(session, roomName, identity);

  /// Logs a drop-in observer join/leave and announces it in the room (6.5).
  ///
  /// Always visible + timestamp-logged; covert observation is never built.
  Future<bool> noteObserverEvent(
    Session session,
    String sessionId,
    String displayName,
    bool joined,
  ) => _service.noteObserverEvent(session, sessionId, displayName, joined);

  /// Room chat history, oldest first (POC ch.6.3).
  Future<List<LiveChatMessage>> listChatMessages(
    Session session,
    String sessionId,
  ) => _service.listMessages(session, sessionId);

  /// Post a chat message into the room (POC ch.6.3).
  Future<LiveChatMessage> sendChatMessage(
    Session session,
    LiveChatRequest request,
  ) => _service.sendMessage(session, request);
}
