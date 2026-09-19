import 'package:flutter/foundation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_auth_service.dart';
import 'authentication_provider_state.dart';

export 'authentication_provider_state.dart';

class AuthenticationProvider
    extends ValueNotifier<AuthenticationProviderState> {
  final IAuthService _service;

  AuthenticationProvider(this._service)
    : super(const AuthenticationProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  String? get email => value.email;
  String? get password => value.password;
  LoginResult? get result => value.result;
  bool get loggedIn => value.result != null;
  // UserRole? get role => value.result?.role; // TODO: Uncomment this
  UserRole? get role => UserRole.student;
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
    } catch (e) {
      value = value.copyWith(loading: false, error: e.toString());
    }
  }

  void logout() {
    value = const AuthenticationProviderState();
  }
}
