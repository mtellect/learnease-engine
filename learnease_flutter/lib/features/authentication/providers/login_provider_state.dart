import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'login_provider_state.freezed.dart';

@freezed
abstract class LoginProviderState with _$LoginProviderState {
  const factory LoginProviderState({
    @Default(false) bool loading,
    String? error,
    String? email,
    String? password,
    LoginResult? result,
  }) = _LoginProviderState;
}
