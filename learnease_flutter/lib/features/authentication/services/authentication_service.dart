import 'package:learnease_client/learnease_client.dart';

import 'i_authentication_service.dart';

export 'i_authentication_service.dart';

class AuthenticationService implements IAuthenticationService {
  final EndpointAuthentication _auth;

  AuthenticationService({required this._auth});

  @override
  Future<LoginResult> authenticate(String email, String password) =>
      _auth.authenticate(LoginRequest(email: email, password: password));

  @override
  Future<UserProfile> getProfile(String token) => _auth.getProfile(token);
}
