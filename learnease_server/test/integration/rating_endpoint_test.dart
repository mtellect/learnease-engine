import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for class & cycle ratings (POC ch.7.2).
///
/// The endpoint delegates to [IRatingService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Rating endpoint', (sessionBuilder, endpoints) {
    test('getTutorRatings aggregates seeded ratings', () async {
      final summary = await endpoints.rating.getTutorRatings(
        sessionBuilder,
        'tutor-jane',
      );
      expect(summary.count, greaterThan(0));
      expect(summary.average, inInclusiveRange(1, 5));
      expect(summary.distribution, hasLength(5));
      expect(
        summary.distribution.fold<int>(0, (a, b) => a + b),
        summary.count,
      );
    });

    test('submitRating is reflected in the class aggregate', () async {
      final before = await endpoints.rating.getClassRatings(
        sessionBuilder,
        'sess-001',
      );

      final saved = await endpoints.rating.submitRating(
        sessionBuilder,
        Rating(
          id: '',
          targetType: RatingTarget.classSession,
          targetId: 'sess-001',
          tutorId: 'tutor-jane',
          stars: 5,
          comment: 'Great class',
          raterRole: UserRole.student,
          createdAt: DateTime.now(),
        ),
      );
      expect(saved.id, isNotEmpty);

      final after = await endpoints.rating.getClassRatings(
        sessionBuilder,
        'sess-001',
      );
      expect(after.count, before.count + 1);
    });

    test('stars are clamped to 1..5', () async {
      final saved = await endpoints.rating.submitRating(
        sessionBuilder,
        Rating(
          id: '',
          targetType: RatingTarget.cycle,
          targetId: 'cycle-1',
          tutorId: 'tutor-jane',
          stars: 9,
          comment: null,
          raterRole: UserRole.student,
          createdAt: DateTime.now(),
        ),
      );
      expect(saved.stars, 5);
    });
  });
}
