import 'package:learnease_client/learnease_client.dart';

abstract class IAuthService {
  Future<LoginResult> authenticate(String email, String password);
}
