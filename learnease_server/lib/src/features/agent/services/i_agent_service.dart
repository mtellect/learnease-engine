import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Agent join service contract (POC).
///
/// All agent endpoints delegate to this abstraction so the POC canned data and
/// the future persisted implementation are interchangeable.
abstract class IAgentService {
  /// Subjects an agent can offer.
  Future<List<AgentSubjectOption>> listSubjects(Session session);

  /// Seat tiers with pricing and limits.
  Future<List<AgentSeatTier>> listTiers(Session session);

  /// Submits an agent application (canned: always succeeds).
  Future<AgentApplicationResult> submitApplication(
    Session session,
    AgentApplicationRequest request,
  );
}
