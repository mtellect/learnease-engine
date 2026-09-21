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
  // To be uncommented
  // UserRole? get role => value.profile?.role ?? value.result?.role;
  UserRole? get role => UserRole.agent;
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

  /// Fetches the signed-in user's profile (`me`). Best-effort: login stays
  /// valid if the profile call fails.
  Future<void> loadProfile() async {
    try {
      final profile = await _service.getProfile();
      value = value.copyWith(profile: profile);
    } catch (_) {}
  }

  void logout() {
    value = const AuthenticationProviderState();
  }
}
