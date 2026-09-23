import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for role reports + CSV (POC ch.13.1).
///
/// The endpoint delegates to [IReportingService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Reporting endpoint', (sessionBuilder, endpoints) {
    test('tutor report aggregates sessions, take-homes and earnings', () async {
      final report = await endpoints.reporting.getReport(
        sessionBuilder,
        UserRole.tutor,
        'tutor-jane',
      );
      expect(report.id, 'tutor-jane');
      expect(report.sessions, greaterThan(0));
      expect(report.attendancePct, inInclusiveRange(0, 100));
      expect(report.takeHomes, greaterThanOrEqualTo(0));
      expect(report.earnings, greaterThanOrEqualTo(0));
      expect(report.conversionPct, inInclusiveRange(0, 100));
    });

    test('agent report rolls up enrollments, money and leaderboard', () async {
      final report = await endpoints.reporting.getReport(
        sessionBuilder,
        UserRole.agent,
        'house',
      );
      expect(report.id, 'house');
      expect(report.enrollments, greaterThan(0));
      expect(report.revenue, greaterThan(0));
      expect(report.leaderboard, isNotEmpty);
      for (var i = 0; i + 1 < report.leaderboard!.length; i++) {
        expect(
          report.leaderboard![i].earnings,
          greaterThanOrEqualTo(report.leaderboard![i + 1].earnings),
        );
      }
    });

    test('platform report serves admins and denies agents', () async {
      final report = await endpoints.reporting.getReport(
        sessionBuilder,
        UserRole.admin,
        'admin',
        requesterRole: UserRole.admin,
        requesterIdentity: 'admin',
      );
      expect(report.users, greaterThan(0));
      expect(report.saasRevenue, greaterThanOrEqualTo(0));
      expect(report.houseRevenue, greaterThanOrEqualTo(0));

      await expectLater(
        endpoints.reporting.getReport(
          sessionBuilder,
          UserRole.admin,
          'agent-bright',
          requesterRole: UserRole.agent,
          requesterIdentity: 'agent-bright',
        ),
        throwsException,
      );

      // The denied attempt is audited (ch.13.1 edge case).
      final audit = await endpoints.admin.listAuditLog(
        sessionBuilder,
        action: 'report.house-denied',
        limit: 20,
      );
      expect(
        audit.any((e) => e.actorIdentity == 'agent-bright'),
        isTrue,
      );
    });

    test('parent report reflects the child cycle', () async {
      final report = await endpoints.reporting.getReport(
        sessionBuilder,
        UserRole.student,
        'ward-1',
      );
      expect(report.id, 'ward-1');
      expect(report.progressPct, inInclusiveRange(0, 100));
      expect(report.attendancePct, inInclusiveRange(0, 100));
      expect(report.averageGrade, greaterThanOrEqualTo(0));
    });

    test('CSV export matches the report shapes', () async {
      final agent = await endpoints.reporting.exportCsv(
        sessionBuilder,
        'agent',
        'house',
      );
      expect(agent.filename, 'agent-house.csv');
      expect(
        agent.content,
        startsWith('tutorId,displayName,sessions,earnings'),
      );
      expect(agent.rowCount, greaterThan(0));

      final tutor = await endpoints.reporting.exportCsv(
        sessionBuilder,
        'tutor',
        'tutor-jane',
      );
      expect(tutor.rowCount, 1);
      expect(tutor.content, contains('tutor-jane'));

      await expectLater(
        endpoints.reporting.exportCsv(sessionBuilder, 'nope', 'x'),
        throwsA(anything),
      );
    });
  });
}
