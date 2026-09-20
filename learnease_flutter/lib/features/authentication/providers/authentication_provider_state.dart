import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'authentication_provider_state.freezed.dart';

@freezed
abstract class AuthenticationProviderState with _$AuthenticationProviderState {
  const factory AuthenticationProviderState({
    @Default(false) bool loading,
    String? error,
    String? email,
    String? password,
    LoginResult? result,
    UserProfile? profile,
  }) = _AuthenticationProviderState;
}
