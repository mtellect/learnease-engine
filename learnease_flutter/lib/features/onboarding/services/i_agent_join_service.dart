import 'package:learnease_client/learnease_client.dart';

/// Agent join data contract. Sprint 1 swaps for real endpoint.
abstract class IAgentJoinService {
  Future<List<AgentSubjectOption>> availableSubjects();
  Future<List<AgentSeatTier>> availableTiers();
  Future<AgentApplicationResult> submit(AgentApplicationRequest request);
}
