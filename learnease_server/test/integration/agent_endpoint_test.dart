import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the agent join endpoint.
///
/// The endpoint delegates to [IAgentService] via get_it, so tests must register
/// services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Agent endpoint', (sessionBuilder, endpoints) {
    test('listSubjects returns a unique, non-empty catalog', () async {
      final subjects = await endpoints.agent.listSubjects(sessionBuilder);
      expect(subjects, isNotEmpty);
      for (final s in subjects) {
        expect(s.code, isNotEmpty);
        expect(s.name, isNotEmpty);
      }
      expect(
        subjects.map((s) => s.code).toSet(),
        hasLength(subjects.length),
      );
    });

    test('listTiers returns ascending tiers with Scale unlimited', () async {
      final tiers = await endpoints.agent.listTiers(sessionBuilder);
      expect(tiers.map((t) => t.id), ['free', 'starter', 'growth', 'scale']);

      for (var i = 1; i < tiers.length; i++) {
        expect(tiers[i].price, greaterThan(tiers[i - 1].price));
      }
      for (final t in tiers) {
        expect(t.name, isNotEmpty);
        expect(t.features, isNotEmpty);
      }

      final scale = tiers.last;
      expect(scale.maxStudents, -1);
      expect(scale.maxTutors, -1);
    });

    test('submitApplication lands in pending review', () async {
      final result = await endpoints.agent.submitApplication(
        sessionBuilder,
        AgentApplicationRequest(
          academyName: 'Bright Academy',
          description: 'Neighbourhood learning centre.',
          phone: '+2340000000000',
          email: 'agent@example.com',
          subjectCodes: ['maths'],
          seatTier: 'starter',
        ),
      );
      expect(result.applicationId, isNotEmpty);
      expect(result.status, 'pending_review');
    });
  });
}
