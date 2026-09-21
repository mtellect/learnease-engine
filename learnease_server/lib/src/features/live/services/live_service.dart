import 'dart:convert';
import 'dart:io';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:http/http.dart' as http;
import 'package:learnease_server/src/generated/protocol.dart';
import 'package:serverpod/serverpod.dart';

import 'i_live_service.dart';

/// LiveKit-backed live classroom service.
///
/// Token minting and RoomService admin calls are implemented directly here:
/// the official `livekit_server_sdk` pins `protobuf ^3`, which conflicts with
/// this workspace's protobuf 6. Access tokens are standard HS256 JWTs, and
/// admin calls use LiveKit's Twirp HTTP API
/// (`/twirp/livekit.RoomService/<Method>`).
///
/// Config (env overrides `config/passwords.yaml`):
///  - `LIVEKIT_API_KEY`      / `livekitApiKey`   (default `devkey`)
///  - `LIVEKIT_API_SECRET`   / `livekitApiSecret` (default `secret`)
///  - `LIVEKIT_URL`          public ws URL handed to the client
///  - `LIVEKIT_API_URL`      server -> LiveKit admin HTTP base
class LiveService implements ILiveService {
  static const _tokenTtl = Duration(hours: 2);
  static const _adminTokenTtl = Duration(minutes: 5);
  static const _roomPrefix = 'class-';

  // ── Config ───────────────────────────────────────────────────────

  String get _wsUrl =>
      Platform.environment['LIVEKIT_URL'] ?? 'ws://localhost:7880';

  String get _apiUrl =>
      Platform.environment['LIVEKIT_API_URL'] ?? 'http://localhost:7880';

  String? _apiKey(Session session) =>
      _read(session, 'LIVEKIT_API_KEY', 'livekitApiKey');

  String? _apiSecret(Session session) =>
      _read(session, 'LIVEKIT_API_SECRET', 'livekitApiSecret');

  String? _read(Session session, String envName, String passwordKey) {
    final env = Platform.environment[envName];
    if (env != null && env.isNotEmpty) return env;
    final pw = session.passwords[passwordKey];
    return (pw == null || pw.isEmpty) ? null : pw;
  }

  String _roomName(String sessionId) => '$_roomPrefix$sessionId';

  // ── Join token ───────────────────────────────────────────────────

  @override
  Future<LiveSessionToken> sessionToken(
    Session session,
    LiveJoinRequest request,
  ) async {
    final apiKey = _apiKey(session);
    final apiSecret = _apiSecret(session);
    final sessionId = request.sessionId;
    final roomName = _roomName(sessionId);
    final expiresAt = DateTime.now().add(_tokenTtl);

    // Mock fallback: no keys configured → canned token (no RTC).
    if (apiKey == null || apiSecret == null) {
      session.log(
        'LiveKit keys not configured; returning mock join token.',
        level: LogLevel.warning,
      );
      return LiveSessionToken(
        token: 'mock-livekit-token-$sessionId',
        url: _wsUrl,
        roomName: roomName,
        identity: request.identity,
        expiresAt: expiresAt,
      );
    }

    final isTutor =
        request.role == UserRole.tutor ||
        request.role == UserRole.agent ||
        request.role == UserRole.admin;
    // Drop-in observers are watch-only: no mic/cam (spec 6.5).
    final isObserver = request.role == UserRole.observer;

    final jwt = JWT(
      {
        'name': request.displayName,
        'video': {
          'room': roomName,
          'roomJoin': true,
          'canPublish': !isObserver,
          'canSubscribe': true,
          'canPublishData': true,
          'canUpdateOwnMetadata': true,
          // Students may publish camera + mic only: screen share is off by
          // default (spec 6.2), enforced at the token, not just the UI.
          if (!isTutor && !isObserver)
            'canPublishSources': ['camera', 'microphone'],
        },
        'attributes': {'role': request.role.name},
      },
      issuer: apiKey,
      subject: request.identity,
      jwtId: request.identity,
    );

    final token = jwt.sign(
      SecretKey(apiSecret),
      algorithm: JWTAlgorithm.HS256,
      expiresIn: _tokenTtl,
      notBefore: Duration.zero,
    );

    return LiveSessionToken(
      token: token,
      url: _wsUrl,
      roomName: roomName,
      identity: request.identity,
      expiresAt: expiresAt,
    );
  }

  // ── Session info / roster (mock-backed) ──────────────────────────

  @override
  Future<LiveSessionInfo> sessionInfo(Session session, String sessionId) async {
    return LiveSessionInfo(
      sessionId: sessionId,
      roomName: _roomName(sessionId),
      subject: 'Mathematics',
      topic: 'Fractions',
      status: 'live',
      recordingEnabled: true,
    );
  }

  @override
  Future<List<LiveParticipant>> participants(
    Session session,
    String sessionId,
  ) async {
    return [
      LiveParticipant(
        identity: 'tutor-jane',
        displayName: 'Jane (Tutor)',
        role: UserRole.tutor,
        audioEnabled: true,
        videoEnabled: true,
        handRaised: false,
        isLocal: false,
      ),
      LiveParticipant(
        identity: 'student-adaeze',
        displayName: 'Adaeze',
        role: UserRole.student,
        audioEnabled: true,
        videoEnabled: false,
        handRaised: false,
        isLocal: true,
      ),
    ];
  }

  // ── Admin: mute / remove ─────────────────────────────────────────

  @override
  Future<bool> muteParticipant(
    Session session,
    String roomName,
    String identity,
  ) async {
    final auth = _adminAuth(session, roomName);
    if (auth == null) {
      session.log(
        'LiveKit not configured; ignoring mute for $identity.',
        level: LogLevel.warning,
      );
      return false;
    }

    try {
      final participants = await _twirp(session, auth, 'ListParticipants', {
        'room': roomName,
      });
      final list = (participants['participants'] as List?) ?? const [];
      String? trackSid;
      for (final p in list) {
        if (p is! Map) continue;
        if (p['identity'] != identity) continue;
        final tracks = (p['tracks'] as List?) ?? const [];
        for (final t in tracks) {
          if (t is! Map) continue;
          final type = t['type']?.toString().toUpperCase();
          if (type == 'AUDIO') {
            trackSid = t['sid']?.toString();
            break;
          }
        }
        break;
      }
      if (trackSid == null || trackSid.isEmpty) {
        session.log('No audio track for $identity in $roomName.');
        return false;
      }

      await _twirp(session, auth, 'MutePublishedTrack', {
        'room': roomName,
        'identity': identity,
        'trackSid': trackSid,
        'muted': true,
      });
      return true;
    } catch (e) {
      session.log('LiveKit muteParticipant failed: $e');
      return false;
    }
  }

  @override
  Future<bool> removeParticipant(
    Session session,
    String roomName,
    String identity,
  ) async {
    final auth = _adminAuth(session, roomName);
    if (auth == null) {
      session.log(
        'LiveKit not configured; ignoring remove for $identity.',
        level: LogLevel.warning,
      );
      return false;
    }

    try {
      await _twirp(session, auth, 'RemoveParticipant', {
        'room': roomName,
        'identity': identity,
      });
      return true;
    } catch (e) {
      session.log('LiveKit removeParticipant failed: $e');
      return false;
    }
  }

  // ── Helpers ──────────────────────────────────────────────────────

  String? _adminAuth(Session session, String roomName) {
    final apiKey = _apiKey(session);
    final apiSecret = _apiSecret(session);
    if (apiKey == null || apiSecret == null) return null;

    final jwt = JWT(
      {
        'video': {
          'room': roomName,
          'roomAdmin': true,
          'roomList': true,
        },
      },
      issuer: apiKey,
      subject: 'learnease-server',
    );
    return jwt.sign(
      SecretKey(apiSecret),
      algorithm: JWTAlgorithm.HS256,
      expiresIn: _adminTokenTtl,
    );
  }

  // ── Room chat (POC ch.6.3, mock-backed) ─────────────────────────
  //
  // Per-room in-memory history. Real impl persists these rows and pushes
  // them over the LiveKit data channel; the shape stays identical.

  final Map<String, List<LiveChatMessage>> _messages = {};

  List<LiveChatMessage> _seed(String sessionId) => [
    LiveChatMessage(
      id: 'msg-$sessionId-1',
      sessionId: sessionId,
      authorIdentity: 'system',
      authorName: 'Learnease',
      authorRole: UserRole.admin,
      text: 'Session started. Lesson recordings are available after class.',
      sentAt: DateTime.now().subtract(const Duration(minutes: 3)),
      isSystem: true,
    ),
    LiveChatMessage(
      id: 'msg-$sessionId-2',
      sessionId: sessionId,
      authorIdentity: 'tutor-jane',
      authorName: 'Jane',
      authorRole: UserRole.tutor,
      text: 'Welcome! We are starting with fractions today.',
      sentAt: DateTime.now().subtract(const Duration(minutes: 2)),
      isSystem: false,
    ),
  ];

  @override
  Future<List<LiveChatMessage>> listMessages(
    Session session,
    String sessionId,
  ) async {
    final room = _messages.putIfAbsent(sessionId, () => _seed(sessionId));
    return List<LiveChatMessage>.unmodifiable(room);
  }

  @override
  Future<LiveChatMessage> sendMessage(
    Session session,
    LiveChatRequest request,
  ) async {
    final room = _messages.putIfAbsent(
      request.sessionId,
      () => _seed(request.sessionId),
    );
    final trimmed = request.text.trim();
    if (trimmed.isEmpty) {
      throw ArgumentError('Chat message text must not be empty.');
    }
    final message = LiveChatMessage(
      id: 'msg-${request.sessionId}-${room.length + 1}',
      sessionId: request.sessionId,
      authorIdentity: request.authorIdentity,
      authorName: request.authorName,
      authorRole: request.authorRole,
      text: trimmed,
      sentAt: DateTime.now(),
      isSystem: false,
    );
    room.add(message);
    return message;
  }

  /// Records a drop-in observer join/leave: visible in-room notice plus an
  /// audit entry. Never silent, per the no-covert-observation policy (6.5).
  @override
  Future<bool> noteObserverEvent(
    Session session,
    String sessionId,
    String displayName,
    bool joined,
  ) async {
    final verb = joined ? 'joined as observer' : 'left the room';
    session.log('Observer $verb: $displayName in $sessionId');
    await appendSystemMessage(
      session,
      sessionId,
      '👁 $displayName $verb',
    );
    return true;
  }

  /// Appends a room event (observer join, recording started) to the chat
  /// history so the UI surfaces it without a second channel.
  @override
  Future<void> appendSystemMessage(
    Session session,
    String sessionId,
    String text,
  ) async {
    final room = _messages.putIfAbsent(sessionId, () => _seed(sessionId));
    room.add(
      LiveChatMessage(
        id: 'msg-$sessionId-${room.length + 1}',
        sessionId: sessionId,
        authorIdentity: 'system',
        authorName: 'Learnease',
        authorRole: UserRole.admin,
        text: text,
        sentAt: DateTime.now(),
        isSystem: true,
      ),
    );
  }

  Future<Map<String, dynamic>> _twirp(
    Session session,
    String authToken,
    String method,
    Map<String, dynamic> body,
  ) async {
    final uri = Uri.parse('$_apiUrl/twirp/livekit.RoomService/$method');
    final res = await http
        .post(
          uri,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $authToken',
          },
          body: jsonEncode(body),
        )
        .timeout(const Duration(seconds: 8));

    if (res.statusCode < 200 || res.statusCode >= 300) {
      throw HttpException(
        'LiveKit $method ${res.statusCode}: ${res.body}',
        uri: uri,
      );
    }
    if (res.body.isEmpty) return const {};
    final decoded = jsonDecode(res.body);
    return decoded is Map<String, dynamic> ? decoded : const {};
  }
}
