import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_authentication_service.dart';
import 'authentication_provider_state.dart';

export 'authentication_provider_state.dart';

class AuthenticationProvider
    extends ValueNotifier<AuthenticationProviderState> {
  final IAuthenticationService _service;

  AuthenticationProvider(this._service)
    : super(const AuthenticationProviderState());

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
      final res = await _service.authenticate(
        value.email!,
        value.password!,
      );
      value = value.copyWith(loading: false, result: res);
      await loadProfile();
    } catch (e) {
      value = value.copyWith(loading: false, error: e.toString());
    }
  }

  /// Fetches the profile for the held token. Best-effort: login stays valid
  /// if the profile call fails.
  Future<void> loadProfile() async {
    final token = value.result?.token;
    if (token == null) return;
    try {
      final profile = await _service.getProfile(token);
      value = value.copyWith(profile: profile);
    } catch (_) {}
  }

  void logout() {
    value = const AuthenticationProviderState();
  }
}
