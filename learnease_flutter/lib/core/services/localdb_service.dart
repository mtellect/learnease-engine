import 'package:shared_preferences/shared_preferences.dart';

import 'i_localdb_service.dart';

/// [ILocaldbService] backed by [SharedPreferences].
class LocaldbService implements ILocaldbService {
  late SharedPreferences sharedPreferences;

  @override
  Future<void> init() async {
    sharedPreferences = await SharedPreferences.getInstance();
  }

  static const String _authTokenKey = 'auth_token';

  @override
  String? get authToken => sharedPreferences.getString(_authTokenKey);

  @override
  Future<void> saveAuthSession({required String token}) async {
    await sharedPreferences.setString(_authTokenKey, token);
  }

  @override
  Future<void> clearSession() async {
    await sharedPreferences.remove(_authTokenKey);
  }

  @override
  bool get isAuthenticated => authToken != null && authToken!.isNotEmpty;
}
