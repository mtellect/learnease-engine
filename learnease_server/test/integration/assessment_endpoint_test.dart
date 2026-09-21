import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for learning & assessment (POC ch.7.1 / 7.3).
///
/// The endpoint delegates to [IAssessmentService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Assessment endpoint', (sessionBuilder, endpoints) {
    test('getTakeHomeDetail returns the questions', () async {
      final detail = await endpoints.assessment.getTakeHomeDetail(
        sessionBuilder,
        'th-1',
      );
      expect(detail.takeHome.id, 'th-1');
      expect(detail.questions, isNotEmpty);
      for (final q in detail.questions) {
        expect(q.prompt, isNotEmpty);
        expect(q.options, isNotEmpty);
      }
    });

    test('submitTakeHome auto-grades objective answers', () async {
      final perfect = await endpoints.assessment.submitTakeHome(
        sessionBuilder,
        'th-1',
        [1, 0, 2, 1, 0],
        null,
      );
      expect(perfect.autoGrade, 100);
      expect(perfect.late, isFalse);

      final partial = await endpoints.assessment.submitTakeHome(
        sessionBuilder,
        'th-1',
        [1, 0, 2, 1, 1],
        null,
      );
      expect(partial.autoGrade, 80);
    });

    test('gradeTakeHome records the tutor grade and feedback', () async {
      final graded = await endpoints.assessment.gradeTakeHome(
        sessionBuilder,
        'th-1',
        88,
        'Nice work — tidy your fractions.',
      );
      expect(graded.grade, 88);
      expect(graded.feedback, isNotEmpty);
    });

    test('getCycleProgress derives attendance from the cycle', () async {
      final progress = await endpoints.assessment.getCycleProgress(
        sessionBuilder,
        'cycle-1',
      );
      expect(progress.cycleId, 'cycle-1');
      expect(progress.sessionsDone, greaterThan(0));
      expect(progress.sessionsLeft, greaterThanOrEqualTo(0));
      expect(progress.attendancePct, inInclusiveRange(0, 100));
      expect(progress.takeHomePct, inInclusiveRange(0, 100));
    });

    test('assignTakeHome grows the session list', () async {
      final before = await endpoints.assessment.listSessionTakeHomes(
        sessionBuilder,
        'sess-assign-1',
      );

      final created = await endpoints.assessment.assignTakeHome(
        sessionBuilder,
        TakeHomeAssignRequest(
          sessionId: 'sess-assign-1',
          subject: 'Mathematics',
          title: 'Algebra worksheet',
          description: 'Solve for x.',
          dueDate: DateTime.now().add(const Duration(days: 3)),
          type: TakeHomeType.theory,
        ),
      );
      expect(created.title, 'Algebra worksheet');
      expect(created.status, TakeHomeStatus.pending);

      final after = await endpoints.assessment.listSessionTakeHomes(
        sessionBuilder,
        'sess-assign-1',
      );
      expect(after.length, before.length + 1);
      expect(after.last.id, created.id);
    });

    test('assignTakeHome rejects an empty title', () async {
      await expectLater(
        endpoints.assessment.assignTakeHome(
          sessionBuilder,
          TakeHomeAssignRequest(
            sessionId: 'sess-assign-1',
            subject: 'Mathematics',
            title: '  ',
            description: 'Solve for x.',
            dueDate: DateTime.now().add(const Duration(days: 3)),
            type: TakeHomeType.theory,
          ),
        ),
        throwsArgumentError,
      );
    });
  });
}
