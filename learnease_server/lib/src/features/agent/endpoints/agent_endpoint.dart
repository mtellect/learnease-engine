import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/agent/services/i_agent_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Agent join endpoint (POC).
//
// Thin delegation layer over [IAgentService] (registered via [StartupService]).
// The service holds the canned POC data; persisted logic replaces it WITHOUT
// changing these signatures.

/// Agent join flow: subjects, seat tiers, application submission.
class AgentEndpoint extends Endpoint {
  IAgentService get _service => GetIt.instance<IAgentService>();

  /// Subjects an agent can offer.
  Future<List<AgentSubjectOption>> listSubjects(Session session) =>
      _service.listSubjects(session);

  /// Seat tiers with pricing and limits.
  Future<List<AgentSeatTier>> listTiers(Session session) =>
      _service.listTiers(session);

  /// Submits an agent application (canned: always succeeds).
  Future<AgentApplicationResult> submitApplication(
    Session session,
    AgentApplicationRequest request,
  ) => _service.submitApplication(session, request);
}
