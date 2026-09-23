import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_authentication_service.dart';

/// Authentication service (POC).
///
/// The frontend submits email + password; the server resolves who is signing
/// in and returns the token and profile — nothing is decided client-side:
///  1. **Seeded mock users** — [seeds] holds one [UserProfile] per role. A
///     matching email with the right password (see [_passwords]) signs that
///     user in; a wrong password throws, so failure is exercised for real.
///  2. **Permissive fallback** — any other non-empty credentials are accepted
///     and the role is inferred from the email local part (original POC).
///
/// Persisted/real logic replaces these bodies WITHOUT changing the signature.
class AuthenticationService implements IAuthenticationService {
  /// Seeded logins — one per role (+ observer), with their hardcoded tokens.
  ///
  /// These are real [UserProfile]s: the same shape every screen already
  /// consumes, so a seeded login and a future persisted one are identical.
  static final seeds = <UserProfile>[
    UserProfile(
      userId: 'usr-student-001',
      displayName: 'Adaeze Okafor',
      email: 'student@learnease.test',
      role: UserRole.student,
      token: 'mock-token-student',
    ),
    UserProfile(
      userId: 'usr-tutor-001',
      displayName: 'Jane Adeyemi',
      email: 'tutor@learnease.test',
      role: UserRole.tutor,
      token: 'mock-token-tutor',
    ),
    UserProfile(
      userId: 'usr-agent-001',
      displayName: 'Maugost Udo',
      email: 'agent@learnease.test',
      role: UserRole.agent,
      token: 'mock-token-agent',
    ),
    UserProfile(
      userId: 'usr-admin-001',
      displayName: 'Platform Admin',
      email: 'admin@learnease.test',
      role: UserRole.admin,
      token: 'mock-token-admin',
    ),
    UserProfile(
      userId: 'usr-observer-001',
      displayName: 'Vera Eze',
      email: 'observer@learnease.test',
      role: UserRole.observer,
      token: 'mock-token-observer',
    ),
  ];

  /// Dev passwords for [seeds], keyed by email (server-side only).
  static const _passwords = <String, String>{
    'student@learnease.test': 'student123',
    'tutor@learnease.test': 'tutor123',
    'agent@learnease.test': 'agent123',
    'admin@learnease.test': 'admin123',
    'observer@learnease.test': 'observer123',
  };

  @override
  Future<LoginResult> authenticate(
    Session session,
    LoginRequest request,
  ) async {
    if (request.email.isEmpty || request.password.isEmpty) {
      throw Exception('Email and password are required.');
    }

    final email = request.email.trim().toLowerCase();
    final seeded = _seedByEmail(email);

    // 1) Seeded user → enforce the password (a wrong one fails for real).
    if (seeded != null) {
      if (_passwords[seeded.email] != request.password) {
        throw Exception('Incorrect email or password.');
      }
      return _signIn(seeded);
    }

    // 2) Permissive fallback (POC): any non-empty credentials, role inferred.
    return _signIn(
      UserProfile(
        userId: 'user_${email.hashCode.toRadixString(16)}',
        displayName: email.split('@').first,
        email: email,
        role: _inferRole(email),
      ),
    );
  }

  @override
  Future<UserProfile> getProfile(Session session, String token) async {
    // Mock: tokens are hardcoded on the seeds, so resolution is a lookup —
    // no session store needed. A real implementation validates the
    // token/JWT here.
    for (final seed in seeds) {
      if (seed.token == token) return seed;
    }
    throw Exception('Invalid or expired token.');
  }

  /// Returns the login result for [profile], using its hardcoded token
  /// (seeds) or a stub derived from the user id (ad-hoc fallback logins).
  LoginResult _signIn(UserProfile profile) {
    final token = profile.token ?? 'stub_token_${profile.userId}';
    return LoginResult(
      userId: profile.userId,
      displayName: profile.displayName,
      role: profile.role,
      token: token,
    );
  }

  UserProfile? _seedByEmail(String email) {
    for (final seed in seeds) {
      if (seed.email.toLowerCase() == email) return seed;
    }
    return null;
  }

  UserRole _inferRole(String email) {
    final lower = email.toLowerCase();
    if (lower.contains('admin')) return UserRole.admin;
    if (lower.contains('tutor')) return UserRole.tutor;
    if (lower.contains('agent')) return UserRole.agent;
    if (lower.contains('observer')) return UserRole.observer;
    return UserRole.student;
  }
}
