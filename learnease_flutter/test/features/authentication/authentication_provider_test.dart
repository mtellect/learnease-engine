import 'package:flutter_test/flutter_test.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:learnease_flutter/core/services/i_localdb_service.dart';
import 'package:learnease_flutter/features/authentication/providers/authentication_provider.dart';
import 'package:learnease_flutter/features/authentication/services/i_authentication_service.dart';

class _FakeAuthenticationService implements IAuthenticationService {
  @override
  Future<LoginResult> authenticate(String email, String password) async {
    return LoginResult(
      userId: '1',
      displayName: 'Student One',
      role: UserRole.student,
      token: 'mock-token-student',
    );
  }

  @override
  Future<UserProfile> getProfile(String token) async {
    if (token != 'mock-token-student') throw Exception('Unknown token');
    return UserProfile(
      userId: '1',
      email: 'student@learnease.test',
      displayName: 'Student One',
      role: UserRole.student,
      token: token,
    );
  }
}

/// In-memory [ILocaldbService] — stands in for shared_preferences in tests.
class _FakeLocaldbService implements ILocaldbService {
  String? _token;

  _FakeLocaldbService([this._token]);

  @override
  Future<void> init() async {}

  @override
  String? get authToken => _token;

  @override
  bool get isAuthenticated => _token != null && _token!.isNotEmpty;

  @override
  Future<void> saveAuthSession({required String token}) async {
    _token = token;
  }

  @override
  Future<void> clearSession() async {
    _token = null;
  }
}

void main() {
  (AuthenticationProvider, _FakeLocaldbService) providerWith({
    String? storedToken,
  }) {
    final localdb = _FakeLocaldbService(storedToken);
    return (
      AuthenticationProvider(
        authenticationService: _FakeAuthenticationService(),
        localdbService: localdb,
      ),
      localdb,
    );
  }

  group('AuthenticationProvider session persistence', () {
    test('login persists the token for the next launch', () async {
      final (auth, localdb) = providerWith();
      auth.updateEmail('student@learnease.test');
      auth.updatePassword('student123');
      await auth.submit();

      expect(auth.loggedIn, isTrue);
      expect(auth.token, 'mock-token-student');
      expect(localdb.authToken, 'mock-token-student');
    });

    test('restoreSession logs back in from the stored token', () async {
      final (auth, _) = providerWith(storedToken: 'mock-token-student');

      expect(await auth.restoreSession(), isTrue);
      expect(auth.loggedIn, isTrue);
      expect(auth.role, UserRole.student);
      expect(auth.profile?.displayName, 'Student One');
    });

    test('restoreSession returns false when nothing was stored', () async {
      final (auth, _) = providerWith();

      expect(await auth.restoreSession(), isFalse);
      expect(auth.loggedIn, isFalse);
    });

    test('restoreSession clears a token the server rejects', () async {
      final (auth, localdb) = providerWith(storedToken: 'stale-token');

      expect(await auth.restoreSession(), isFalse);
      expect(auth.loggedIn, isFalse);
      expect(localdb.authToken, isNull);
    });

    test('logout clears the stored token', () async {
      final (auth, localdb) = providerWith(storedToken: 'mock-token-student');
      await auth.restoreSession();

      auth.logout();

      expect(auth.loggedIn, isFalse);
      expect(localdb.authToken, isNull);
    });
  });
}
