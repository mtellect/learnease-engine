import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Authentication service contract (POC).
///
/// The endpoint delegates to this abstraction so the POC stub and the future
/// real auth (OTP, password hashing, token issuance) are interchangeable.
abstract class IAuthenticationService {
  /// Authenticates a user and returns their session identity.
  Future<LoginResult> authenticate(Session session, LoginRequest request);
}
