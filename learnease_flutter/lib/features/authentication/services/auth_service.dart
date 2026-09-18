import 'package:learnease_client/learnease_client.dart';

import 'i_auth_service.dart';

export 'i_auth_service.dart';

class AuthService implements IAuthService {
  final EndpointAuthentication _auth;

  AuthService({required this._auth});

  @override
  Future<LoginResult> authenticate(String email, String password) =>
      _auth.authenticate(LoginRequest(email: email, password: password));
}
