import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for cycles & enrollment (POC ch.4).
///
/// The endpoint delegates to [IEnrollmentService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot). The mock
/// service is a per-instance singleton, so tests are written to not depend on
/// pristine seed state where order could matter.
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Enrollment endpoint', (sessionBuilder, endpoints) {
    test('listEnrollments filters by status and pages', () async {
      final all = await endpoints.enrollment.listEnrollments(
        sessionBuilder,
        status: null,
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'createdAt',
        ascending: false,
      );
      expect(all.items, isNotEmpty);
      expect(all.total, greaterThanOrEqualTo(all.items.length));

      final active = await endpoints.enrollment.listEnrollments(
        sessionBuilder,
        status: 'active',
        search: null,
        pageNo: 1,
        pageSize: 20,
        orderBy: 'createdAt',
        ascending: false,
      );
      expect(active.items, isNotEmpty);
      expect(
        active.items.every((e) => e.status == EnrollmentStatus.active),
        isTrue,
      );
      expect(active.total, lessThanOrEqualTo(all.total));

      final page = await endpoints.enrollment.listEnrollments(
        sessionBuilder,
        status: null,
        search: null,
        pageNo: 1,
        pageSize: 1,
        orderBy: 'createdAt',
        ascending: false,
      );
      expect(page.items.length, 1);
      expect(page.hasMore, page.total > 1);
    });

    test('listChildCycles returns the child\'s cycles', () async {
      final cycles = await endpoints.enrollment.listChildCycles(
        sessionBuilder,
        'ward-1',
      );
      expect(cycles, isNotEmpty);
      expect(cycles.every((c) => c.childId == 'ward-1'), isTrue);
    });

    test(
      'acceptOffer creates an active enrollment and a locked cycle',
      () async {
        final enrollment = await endpoints.enrollment.acceptOffer(
          sessionBuilder,
          'offer-1',
        );
        expect(enrollment.status, EnrollmentStatus.active);
        expect(enrollment.cycleId, isNotEmpty);

        final cycle = await endpoints.enrollment.getCycle(
          sessionBuilder,
          enrollment.cycleId,
        );
        expect(cycle.status, CycleStatus.active);
        expect(cycle.locked, isTrue);
        expect(cycle.subjectLines, isNotEmpty);
        expect(cycle.subjectLines.every((l) => l.cycleId == cycle.id), isTrue);
      },
    );

    test('attemptAddSubject is rejected on a locked cycle', () async {
      await expectLater(
        endpoints.enrollment.attemptAddSubject(
          sessionBuilder,
          'cycle-1',
          'Science',
        ),
        throwsA(isA<CycleLockedException>()),
      );
    });

    test('reschedule request is approved', () async {
      final now = DateTime.now();
      final request = await endpoints.enrollment.requestReschedule(
        sessionBuilder,
        RescheduleRequest(
          id: '',
          cycleId: 'cycle-1',
          sessionId: 'sess-002',
          originalStart: now,
          proposedStart: now.add(const Duration(days: 2)),
          status: RescheduleStatus.pending,
        ),
      );
      expect(request.id, isNotEmpty);
      expect(request.status, RescheduleStatus.pending);

      final approved = await endpoints.enrollment.approveReschedule(
        sessionBuilder,
        request.id,
      );
      expect(approved.status, RescheduleStatus.approved);
    });

    test('free retake clones the cycle into a fresh active cycle', () async {
      final offered = await endpoints.enrollment.requestRetake(
        sessionBuilder,
        'cycle-1',
      );
      expect(offered.status, CycleStatus.retakeOffered);

      final clone = await endpoints.enrollment.approveRetake(
        sessionBuilder,
        'cycle-1',
      );
      expect(clone.id, isNot('cycle-1'));
      expect(clone.status, CycleStatus.active);
      expect(clone.locked, isTrue);
      expect(clone.subjectLines, isNotEmpty);
      expect(clone.startDate, offered.endDate);
    });

    test('completeCycle closes the cycle and its enrollment', () async {
      final completed = await endpoints.enrollment.completeCycle(
        sessionBuilder,
        'cycle-2',
      );
      expect(completed.status, CycleStatus.completed);
      expect(completed.locked, isFalse);

      final enrollment = await endpoints.enrollment.getEnrollment(
        sessionBuilder,
        'enr-2',
      );
      expect(enrollment.status, EnrollmentStatus.completed);
    });

    test('listAttendance returns records for a cycle', () async {
      final records = await endpoints.enrollment.listAttendance(
        sessionBuilder,
        'cycle-1',
      );
      expect(records, isNotEmpty);
      for (final r in records) {
        expect(r.studentId, isNotEmpty);
        expect(r.sessionId, isNotEmpty);
      }
    });
  });
}
