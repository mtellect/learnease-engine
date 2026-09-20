import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_agent_service.dart';

/// Agent join service (POC): canned stub data so the Flutter agent wizard is
/// clickable end-to-end with zero backend.
///
/// Persisted logic replaces these bodies WITHOUT changing the signatures.
class AgentService implements IAgentService {
  @override
  Future<List<AgentSubjectOption>> listSubjects(Session session) async {
    return [
      AgentSubjectOption(code: 'maths', name: 'Mathematics'),
      AgentSubjectOption(code: 'english', name: 'English'),
      AgentSubjectOption(code: 'science', name: 'Science'),
    ];
  }

  @override
  Future<List<AgentSeatTier>> listTiers(Session session) async {
    return [
      AgentSeatTier(
        id: 'free',
        name: 'Free',
        price: 0,
        maxStudents: 5,
        maxTutors: 3,
        features: [
          'Up to 5 students',
          'Up to 3 tutors',
          'Basic dashboard',
          'Email support',
        ],
      ),
      AgentSeatTier(
        id: 'starter',
        name: 'Starter',
        price: 10,
        maxStudents: 20,
        maxTutors: 10,
        features: [
          'Up to 20 students',
          'Up to 10 tutors',
          'Advanced dashboard',
          'Priority email support',
          'Custom branding',
        ],
      ),
      AgentSeatTier(
        id: 'growth',
        name: 'Growth',
        price: 49,
        maxStudents: 100,
        maxTutors: 50,
        features: [
          'Up to 100 students',
          'Up to 50 tutors',
          'Full analytics suite',
          'Phone + email support',
          'Custom branding',
          'API access',
        ],
      ),
      AgentSeatTier(
        id: 'scale',
        name: 'Scale',
        price: 149,
        maxStudents: -1,
        maxTutors: -1,
        features: [
          'Unlimited students',
          'Unlimited tutors',
          'Full analytics suite',
          'Dedicated account manager',
          'Custom branding',
          'API access',
          'Custom integrations',
        ],
      ),
    ];
  }

  @override
  Future<AgentApplicationResult> submitApplication(
    Session session,
    AgentApplicationRequest request,
  ) async {
    return AgentApplicationResult(
      applicationId: 'agt-app-001',
      status: 'pending_review',
    );
  }
}
