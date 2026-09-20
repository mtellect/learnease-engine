import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the authentication endpoint.
///
/// The endpoint delegates to [IAuthenticationService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Authentication endpoint', (sessionBuilder, endpoints) {
    test('rejects empty credentials', () async {
      await expectLater(
        endpoints.authentication.authenticate(
          sessionBuilder,
          LoginRequest(email: '', password: 'secret'),
        ),
        throwsA(isA<Exception>()),
      );
      await expectLater(
        endpoints.authentication.authenticate(
          sessionBuilder,
          LoginRequest(email: 'parent@example.com', password: ''),
        ),
        throwsA(isA<Exception>()),
      );
    });

    test('infers the role from the email local part', () async {
      Future<UserRole> roleFor(String email) async {
        final res = await endpoints.authentication.authenticate(
          sessionBuilder,
          LoginRequest(email: email, password: 'secret'),
        );
        return res.role;
      }

      expect(await roleFor('admin@example.com'), UserRole.admin);
      expect(await roleFor('jane.tutor@example.com'), UserRole.tutor);
      expect(await roleFor('bright.agent@example.com'), UserRole.agent);
      expect(await roleFor('adaeze@example.com'), UserRole.student);
    });

    test('returns a non-empty identity and token', () async {
      final res = await endpoints.authentication.authenticate(
        sessionBuilder,
        LoginRequest(email: 'adaeze@example.com', password: 'secret'),
      );
      expect(res.userId, isNotEmpty);
      expect(res.displayName, 'adaeze');
      expect(res.token, isNotEmpty);
    });

    test('getProfile reflects the last authenticated user', () async {
      await endpoints.authentication.authenticate(
        sessionBuilder,
        LoginRequest(email: 'jane.tutor@example.com', password: 'secret'),
      );
      final profile = await endpoints.authentication.getProfile(sessionBuilder);
      expect(profile.displayName, 'jane.tutor');
      expect(profile.email, 'jane.tutor@example.com');
      expect(profile.role, UserRole.tutor);
    });
  });
}
