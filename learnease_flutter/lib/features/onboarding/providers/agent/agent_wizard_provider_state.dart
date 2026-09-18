import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:learnease_client/learnease_client.dart';

import '../../models/agent_application.dart';

part 'agent_wizard_provider_state.freezed.dart';

@freezed
abstract class AgentWizardProviderState with _$AgentWizardProviderState {
  const factory AgentWizardProviderState({
    @Default(false) bool loading,
    String? error,
    @Default([]) List<AgentSubjectOption> subjects,
    @Default([]) List<AgentSeatTier> tiers,
    AgentApplicationResult? result,
    @Default(AgentApplication()) AgentApplication application,
  }) = _AgentWizardProviderState;
}
