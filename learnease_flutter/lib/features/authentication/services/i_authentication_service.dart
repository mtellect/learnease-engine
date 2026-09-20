import 'package:learnease_client/learnease_client.dart';

abstract class IAuthenticationService {
  Future<LoginResult> authenticate(String email, String password);

  /// The currently authenticated user's profile (`me`).
  Future<UserProfile> getProfile();
}
