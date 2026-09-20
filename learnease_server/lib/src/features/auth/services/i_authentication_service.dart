import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Authentication service contract (POC).
///
/// The endpoint delegates to this abstraction so the POC stub and the future
/// real auth (OTP, password hashing, token issuance) are interchangeable.
abstract class IAuthenticationService {
  /// Authenticates a user and returns their session identity.
  Future<LoginResult> authenticate(Session session, LoginRequest request);

  /// The currently authenticated user's profile (`me`).
  ///
  /// POC mock: returns the last authenticated user, falling back to a stub
  /// identity. Real auth reads the caller from `session.authenticated`.
  Future<UserProfile> getProfile(Session session);
}
