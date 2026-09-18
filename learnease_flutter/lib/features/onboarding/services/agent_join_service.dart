import 'package:learnease_client/learnease_client.dart';

import 'i_agent_join_service.dart';

export 'i_agent_join_service.dart';

/// Agent join backend: thin wrapper over the generated agent endpoint.
class AgentJoinService implements IAgentJoinService {
  final EndpointAgent _agent;

  AgentJoinService({required this._agent});

  @override
  Future<List<AgentSubjectOption>> availableSubjects() =>
      _agent.listSubjects();

  @override
  Future<List<AgentSeatTier>> availableTiers() => _agent.listTiers();

  @override
  Future<AgentApplicationResult> submit(AgentApplicationRequest request) =>
      _agent.submitApplication(request);
}
