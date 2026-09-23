import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Authentication service contract (POC).
///
/// The endpoint delegates to this abstraction so the POC stub and the future
/// real auth (OTP, password hashing, token issuance) are interchangeable.
abstract class IAuthenticationService {
  /// Authenticates a user and returns their session identity.
  Future<LoginResult> authenticate(Session session, LoginRequest request);

  /// The profile for the bearer of [token].
  ///
  /// POC mock: resolves the token minted at [authenticate] back to the user
  /// who signed in. Throws when the token is unknown. Real auth validates the
  /// token/JWT and reads the caller from `session.authenticated`.
  Future<UserProfile> getProfile(Session session, String token);
}
