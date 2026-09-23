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

    test('seeded mock users sign in per role', () async {
      Future<UserProfile> signIn(String email, String password) async {
        final res = await endpoints.authentication.authenticate(
          sessionBuilder,
          LoginRequest(email: email, password: password),
        );
        // The frontend holds the token; the server resolves the user from it.
        return endpoints.authentication.getProfile(sessionBuilder, res.token);
      }

      expect(
        (await signIn('student@learnease.test', 'student123')).role,
        UserRole.student,
      );
      expect(
        (await signIn('tutor@learnease.test', 'tutor123')).role,
        UserRole.tutor,
      );
      expect(
        (await signIn('agent@learnease.test', 'agent123')).role,
        UserRole.agent,
      );
      expect(
        (await signIn('admin@learnease.test', 'admin123')).role,
        UserRole.admin,
      );
      expect(
        (await signIn('observer@learnease.test', 'observer123')).role,
        UserRole.observer,
      );
    });

    test('seeded user with a wrong password is rejected', () async {
      await expectLater(
        endpoints.authentication.authenticate(
          sessionBuilder,
          LoginRequest(
            email: 'tutor@learnease.test',
            password: 'not-my-password',
          ),
        ),
        throwsA(isA<Exception>()),
      );
    });

    test('getProfile resolves the user from the login token', () async {
      final res = await endpoints.authentication.authenticate(
        sessionBuilder,
        LoginRequest(email: 'tutor@learnease.test', password: 'tutor123'),
      );
      final profile = await endpoints.authentication.getProfile(
        sessionBuilder,
        res.token,
      );
      expect(profile.displayName, 'Jane Adeyemi');
      expect(profile.email, 'tutor@learnease.test');
      expect(profile.role, UserRole.tutor);
      expect(profile.token, res.token);
    });

    test('seeded logins return their hardcoded token', () async {
      final res = await endpoints.authentication.authenticate(
        sessionBuilder,
        LoginRequest(
          email: 'student@learnease.test',
          password: 'student123',
        ),
      );
      expect(res.token, 'mock-token-student');
      final profile = await endpoints.authentication.getProfile(
        sessionBuilder,
        'mock-token-student',
      );
      expect(profile.userId, 'usr-student-001');
      expect(profile.role, UserRole.student);
    });

    test('getProfile rejects an unknown token', () async {
      await expectLater(
        endpoints.authentication.getProfile(sessionBuilder, 'stub_token_nope'),
        throwsA(isA<Exception>()),
      );
    });
  });
}
