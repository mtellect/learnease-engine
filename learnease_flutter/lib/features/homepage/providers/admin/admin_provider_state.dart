import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'admin_provider_state.freezed.dart';

@freezed
abstract class AdminProviderState with _$AdminProviderState {
  const factory AdminProviderState({
    @Default(false) bool loading,
    String? error,
    PlatformSettings? settings,
    @Default([]) List<ManagedUser> users,
    @Default([]) List<AuditLogEntry> audit,
    @Default([]) List<TutorApplication> queue,
    @Default([]) List<SubAgentGrant> grants,
  }) = _AdminProviderState;
}
