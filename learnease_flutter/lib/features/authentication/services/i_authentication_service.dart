import 'package:learnease_client/learnease_client.dart';

abstract class IAuthenticationService {
  Future<LoginResult> authenticate(String email, String password);

  /// The profile for the bearer of [token] (minted by [authenticate]).
  Future<UserProfile> getProfile(String token);
}
