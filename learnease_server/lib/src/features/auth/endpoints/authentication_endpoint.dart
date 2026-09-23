import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/auth/services/i_authentication_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Authentication endpoint (POC).
//
// Thin delegation layer over [IAuthenticationService] (registered via
// [StartupService]). The service holds the POC stub; real auth replaces it
// WITHOUT changing this signature.

class AuthenticationEndpoint extends Endpoint {
  IAuthenticationService get _service =>
      GetIt.instance<IAuthenticationService>();

  Future<LoginResult> authenticate(
    Session session,
    LoginRequest request,
  ) => _service.authenticate(session, request);

  /// The profile for the bearer of [token].
  Future<UserProfile> getProfile(Session session, String token) =>
      _service.getProfile(session, token);
}
