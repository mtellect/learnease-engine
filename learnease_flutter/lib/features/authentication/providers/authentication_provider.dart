import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../../core/services/i_localdb_service.dart';
import '../services/i_authentication_service.dart';
import 'authentication_provider_state.dart';

export 'authentication_provider_state.dart';

class AuthenticationProvider
    extends ValueNotifier<AuthenticationProviderState> {
  final IAuthenticationService _authenticationService;

  /// Local persistence for the login token so the session survives app
  /// restarts (see [restoreSession]). Optional: providers created without
  /// local db simply keep the session in memory.
  final ILocaldbService? _localdbService;

  AuthenticationProvider({
    required this._authenticationService,
    required this._localdbService,
  }) : super(const AuthenticationProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  String? get email => value.email;
  String? get password => value.password;
  LoginResult? get result => value.result;
  UserProfile? get profile => value.profile;
  bool get loggedIn => value.result != null;

  /// The bearer token the server minted at login. The frontend holds it and
  /// presents it on authenticated calls (e.g. [loadProfile]); the server
  /// resolves the signed-in user from it.
  String? get token => value.result?.token;

  /// Signed-in role: profile first (richer), falling back to the login result.
  /// Comes straight from the server response — nothing is decided client-side.
  /// Drives [HomeShellPage]'s role tab selection.
  UserRole? get role => value.profile?.role ?? value.result?.role;
  bool get canSubmit =>
      (value.email?.isNotEmpty ?? false) &&
      (value.password?.isNotEmpty ?? false) &&
      !value.loading;

  void updateEmail(String v) => value = value.copyWith(email: v, error: null);

  void updatePassword(String v) =>
      value = value.copyWith(password: v, error: null);

  Future<void> submit() async {
    if (!canSubmit) return;
    value = value.copyWith(loading: true, error: null);
    try {
      final res = await _authenticationService.authenticate(
        value.email!,
        value.password!,
      );
      value = value.copyWith(loading: false, result: res);
      // Hold on to the token: presented on authenticated calls and used to
      // restore the session on the next app launch.
      await _localdbService?.saveAuthSession(token: res.token);
      await loadProfile();
    } catch (e) {
      value = value.copyWith(loading: false, error: e.toString());
    }
  }

  /// On app launch: if a token from a previous login is stored, the server
  /// tells us who it belongs to and the session is restored. Returns true
  /// when a session was restored. A rejected token is cleared.
  Future<bool> restoreSession() async {
    final token = _localdbService?.authToken;
    if (token == null || token.isEmpty) return false;
    try {
      final profile = await _authenticationService.getProfile(token);
      value = value.copyWith(
        result: LoginResult(
          userId: profile.userId,
          displayName: profile.displayName,
          role: profile.role,
          token: token,
        ),
        profile: profile,
      );
      return true;
    } catch (_) {
      await _localdbService?.clearSession();
      return false;
    }
  }

  /// Fetches the profile for the held token. Best-effort: login stays valid
  /// if the profile call fails.
  Future<void> loadProfile() async {
    final token = value.result?.token;
    if (token == null) return;
    try {
      final profile = await _authenticationService.getProfile(token);
      value = value.copyWith(profile: profile);
    } catch (_) {}
  }

  void logout() {
    _localdbService?.clearSession();
    value = const AuthenticationProviderState();
  }
}
