import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the tutor join endpoint.
///
/// The endpoint delegates to [ITutorService] via get_it, so tests must register
/// services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Tutor endpoint', (sessionBuilder, endpoints) {
    test('listSubjects returns a unique, non-empty catalog', () async {
      final subjects = await endpoints.tutor.listSubjects(sessionBuilder);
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

    test('listSlots returns unique, non-empty options', () async {
      final slots = await endpoints.tutor.listSlots(sessionBuilder);
      expect(slots, isNotEmpty);
      for (final s in slots) {
        expect(s.id, isNotEmpty);
        expect(s.label, isNotEmpty);
      }
      expect(slots.map((s) => s.id).toSet(), hasLength(slots.length));
    });

    test('submitApplication lands in pending review', () async {
      final result = await endpoints.tutor.submitApplication(
        sessionBuilder,
        TutorApplicationRequest(
          fullName: 'Jane Doe',
          phone: '+2340000000000',
          email: 'jane@example.com',
          subjectCodes: ['maths'],
          availableSlots: ['mon-16'],
          kycSubmitted: true,
        ),
      );
      expect(result.applicationId, isNotEmpty);
      expect(result.status, 'pending_review');
    });
  });
}
