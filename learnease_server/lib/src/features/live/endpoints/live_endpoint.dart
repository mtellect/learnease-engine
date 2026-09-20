import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Live classroom placeholder endpoint (POC).
//
// PLACEHOLDER: every method returns canned stub data so the Flutter
// whiteboard shell is clickable end-to-end with zero RTC. When LiveKit is
// wired up, these SAME signatures get real bodies:
//  - sessionToken() mints a real LiveKit JWT (see livekit.yaml keys)
//    with room = session roomName, identity = caller, grants = publish.
//  - participants()/sessionInfo() read LiveKit room state (or the DB).
// The Flutter side never changes: IRoomService hides the transport.

/// Live classroom session data: tokens, roster and session info.
class LiveEndpoint extends Endpoint {
  /// Mints a join token for a live session room.
  ///
  /// Real impl: sign a LiveKit AccessToken with apiKey/apiSecret from env,
  /// roomName = 'class-{sessionId}', ttl 2h, grants{roomJoin, canPublish}.
  /// The token and URL are consumed by [LiveKitRoomAdapter] on the Flutter side.
  ///
  /// POC: returns a canned token so the Flutter room is clickable end-to-end.
  Future<LiveSessionToken> sessionToken(
    Session session,
    String sessionId,
  ) async {
    return LiveSessionToken(
      token: 'mock-livekit-token-$sessionId',
      url: 'ws://livekit.localhost',
      roomName: 'class-$sessionId',
      identity: 'mock-user',
      expiresAt: DateTime.now().add(const Duration(hours: 2)),
    );
  }

  /// Roster for a live session room (POC: canned tutor + student).
  Future<List<LiveParticipant>> participants(
    Session session,
    String sessionId,
  ) async {
    return [
      LiveParticipant(
        identity: 'tutor-jane',
        displayName: 'Jane (Tutor)',
        role: 'tutor',
        audioEnabled: true,
        videoEnabled: true,
        handRaised: false,
        isLocal: false,
      ),
      LiveParticipant(
        identity: 'student-adaeze',
        displayName: 'Adaeze',
        role: 'student',
        audioEnabled: true,
        videoEnabled: false,
        handRaised: false,
        isLocal: true,
      ),
    ];
  }

  /// Session info for the room header (POC: canned subject/topic).
  Future<LiveSessionInfo> sessionInfo(
    Session session,
    String sessionId,
  ) async {
    return LiveSessionInfo(
      sessionId: sessionId,
      roomName: 'class-$sessionId',
      subject: 'Mathematics',
      topic: 'Fractions',
      status: 'live',
      recordingEnabled: true,
    );
  }
}
