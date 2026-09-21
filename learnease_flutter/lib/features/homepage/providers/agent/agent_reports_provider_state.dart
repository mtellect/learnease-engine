import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

part 'agent_reports_provider_state.freezed.dart';

@freezed
abstract class AgentReportsProviderState with _$AgentReportsProviderState {
  const factory AgentReportsProviderState({
    @Default(false) bool loading,
    String? error,
    AgentReport? report,
    String? exportedFilename,
  }) = _AgentReportsProviderState;
}
