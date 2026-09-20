import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_authentication_service.dart';

/// Authentication service (POC): accepts any non-empty credentials and infers
/// the role from the email local part.
///
/// Persisted/real logic replaces these bodies WITHOUT changing the signature.
class AuthenticationService implements IAuthenticationService {
  /// POC mock session: the last authenticated user. A real implementation
  /// reads the caller from `session.authenticated` instead.
  UserProfile? _current;

  @override
  Future<LoginResult> authenticate(
    Session session,
    LoginRequest request,
  ) async {
    if (request.email.isEmpty || request.password.isEmpty) {
      throw Exception('Email and password are required.');
    }

    // POC stub — accept any non-empty credentials
    final role = _inferRole(request.email);
    final profile = UserProfile(
      userId: 'user_${request.email.hashCode.toRadixString(16)}',
      displayName: request.email.split('@').first,
      email: request.email,
      role: role,
    );
    _current = profile;
    return LoginResult(
      userId: profile.userId,
      displayName: profile.displayName,
      role: profile.role,
      token: 'stub_token_${DateTime.now().millisecondsSinceEpoch}',
    );
  }

  @override
  Future<UserProfile> getProfile(Session session) async {
    return _current ??
        UserProfile(
          userId: 'user_adaeze',
          displayName: 'Adaeze',
          email: 'adaeze@example.com',
          role: UserRole.student,
        );
  }

  UserRole _inferRole(String email) {
    final lower = email.toLowerCase();
    if (lower.contains('admin')) return UserRole.admin;
    if (lower.contains('tutor')) return UserRole.tutor;
    if (lower.contains('agent')) return UserRole.agent;
    return UserRole.student;
  }
}
