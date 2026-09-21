import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the live classroom endpoint.
///
/// The endpoint delegates to [ILiveService] via get_it, so tests must register
/// services first (same as `lib/server.dart` does at boot). LiveKit itself is
/// not required: token minting is pure crypto, and the admin calls must degrade
/// to `false` (never throw) when the LiveKit server is unreachable.
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Live endpoint', (sessionBuilder, endpoints) {
    test('sessionToken mints a LiveKit JWT with the expected grants', () async {
      final token = await endpoints.live.sessionToken(
        sessionBuilder,
        LiveJoinRequest(
          sessionId: 'sess-42',
          identity: 'student-adaeze',
          displayName: 'Adaeze',
          role: UserRole.student,
        ),
      );

      expect(token.roomName, 'class-sess-42');
      expect(token.identity, 'student-adaeze');
      expect(token.url, isNotEmpty);

      // Verifies signature with the shared dev secret from passwords.yaml.
      final jwt = JWT.verify(token.token, SecretKey('secret'));
      final payload = jwt.payload as Map<String, dynamic>;
      expect(payload['iss'], 'devkey');
      expect(payload['sub'], 'student-adaeze');
      expect(payload['name'], 'Adaeze');

      final video = payload['video'] as Map<String, dynamic>;
      expect(video['room'], 'class-sess-42');
      expect(video['roomJoin'], isTrue);
      expect(video['canPublish'], isTrue);
      expect(video['canSubscribe'], isTrue);
      expect(video['canPublishData'], isTrue);
      expect(video['canUpdateOwnMetadata'], isTrue);
      // Students may publish camera + mic only (no screen share).
      expect(video['canPublishSources'], ['camera', 'microphone']);

      expect((payload['attributes'] as Map)['role'], 'student');
    });

    test('tutor token can publish all sources (incl. screen share)', () async {
      final token = await endpoints.live.sessionToken(
        sessionBuilder,
        LiveJoinRequest(
          sessionId: 'sess-42',
          identity: 'tutor-jane',
          displayName: 'Jane',
          role: UserRole.tutor,
        ),
      );

      final jwt = JWT.verify(token.token, SecretKey('secret'));
      final video = (jwt.payload as Map)['video'] as Map;
      expect(video['canPublish'], isTrue);
      expect(video.containsKey('canPublishSources'), isFalse);
    });

    test('participants/sessionInfo return canned POC data', () async {
      final info = await endpoints.live.sessionInfo(sessionBuilder, 'sess-1');
      expect(info.sessionId, 'sess-1');
      expect(info.roomName, 'class-sess-1');
      expect(info.status, 'live');

      final roster = await endpoints.live.participants(
        sessionBuilder,
        'sess-1',
      );
      expect(roster, isNotEmpty);
    });

    test(
      'admin mute/remove degrade gracefully when LiveKit is unreachable',
      () async {
        final muted = await endpoints.live.muteParticipant(
          sessionBuilder,
          'class-sess-1',
          'tutor-jane',
        );
        final removed = await endpoints.live.removeParticipant(
          sessionBuilder,
          'class-sess-1',
          'tutor-david',
        );
        // LiveKit is not running in tests → false, never throws.
        expect(muted, isFalse);
        expect(removed, isFalse);
      },
    );

    test('chat history loads and sent messages appear in it', () async {
      final before = await endpoints.live.listChatMessages(
        sessionBuilder,
        'sess-chat-1',
      );

      final sent = await endpoints.live.sendChatMessage(
        sessionBuilder,
        LiveChatRequest(
          sessionId: 'sess-chat-1',
          authorIdentity: 'student-adaeze',
          authorName: 'Adaeze',
          authorRole: UserRole.student,
          text: '  Hello class!  ',
        ),
      );
      expect(sent.text, 'Hello class!');
      expect(sent.authorName, 'Adaeze');
      expect(sent.isSystem, isFalse);

      final after = await endpoints.live.listChatMessages(
        sessionBuilder,
        'sess-chat-1',
      );
      expect(after.length, before.length + 1);
      expect(after.last.id, sent.id);
    });

    test('chat rejects empty messages', () async {
      await expectLater(
        endpoints.live.sendChatMessage(
          sessionBuilder,
          LiveChatRequest(
            sessionId: 'sess-chat-1',
            authorIdentity: 'student-adaeze',
            authorName: 'Adaeze',
            authorRole: UserRole.student,
            text: '   ',
          ),
        ),
        throwsArgumentError,
      );
    });

    test('observer token is watch-only (canPublish false)', () async {
      final token = await endpoints.live.sessionToken(
        sessionBuilder,
        LiveJoinRequest(
          sessionId: 'sess-42',
          identity: 'parent-adaeze',
          displayName: 'Adaeze (Observer)',
          role: UserRole.observer,
        ),
      );

      final jwt = JWT.verify(token.token, SecretKey('secret'));
      final video = (jwt.payload as Map)['video'] as Map;
      expect(video['roomJoin'], isTrue);
      expect(video['canPublish'], isFalse);
      expect(video['canSubscribe'], isTrue);
      expect(video.containsKey('canPublishSources'), isFalse);

      expect(
        (jwt.payload as Map<String, dynamic>)['attributes']['role'],
        'observer',
      );
    });

    test('observer join/leave is announced visibly in the room', () async {
      final noted = await endpoints.live.noteObserverEvent(
        sessionBuilder,
        'sess-dropin-1',
        'Adaeze (Observer)',
        true,
      );
      expect(noted, isTrue);

      final history = await endpoints.live.listChatMessages(
        sessionBuilder,
        'sess-dropin-1',
      );
      final notice = history.last;
      expect(notice.isSystem, isTrue);
      expect(notice.text, contains('Adaeze (Observer)'));
      expect(notice.text, contains('joined as observer'));

      await endpoints.live.noteObserverEvent(
        sessionBuilder,
        'sess-dropin-1',
        'Adaeze (Observer)',
        false,
      );
      final afterLeave = await endpoints.live.listChatMessages(
        sessionBuilder,
        'sess-dropin-1',
      );
      expect(afterLeave.last.text, contains('left the room'));
    });
  });
}
