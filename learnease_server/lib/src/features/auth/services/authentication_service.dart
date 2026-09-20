import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_authentication_service.dart';

/// Authentication service (POC): accepts any non-empty credentials and infers
/// the role from the email local part.
///
/// Persisted/real logic replaces these bodies WITHOUT changing the signature.
class AuthenticationService implements IAuthenticationService {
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
    return LoginResult(
      userId: 'user_${request.email.hashCode.toRadixString(16)}',
      displayName: request.email.split('@').first,
      role: role,
      token: 'stub_token_${DateTime.now().millisecondsSinceEpoch}',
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
