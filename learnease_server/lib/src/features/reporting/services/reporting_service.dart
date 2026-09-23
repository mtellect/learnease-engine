import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/features/admin/services/i_admin_service.dart';
import 'package:learnease_server/src/features/assessment/services/i_assessment_service.dart';
import 'package:learnease_server/src/features/enrollment/services/i_enrollment_service.dart';
import 'package:learnease_server/src/features/home/services/i_home_service.dart';
import 'package:learnease_server/src/features/ledger/services/i_ledger_service.dart';
import 'package:learnease_server/src/features/tutor_management/services/i_tutor_management_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_reporting_service.dart';

/// Role reports composed from the queryable services (POC ch.13.1).
///
/// Nothing here owns primary data; all figures derive from home, enrollment,
/// ledger, tutor management, assessment and admin. State-free: persisted
/// logic replaces these bodies WITHOUT changing the signatures.
class ReportingService implements IReportingService {
  ReportingService(
    this._home,
    this._enrollment,
    this._ledger,
    this._tutors,
    this._assessment,
    this._admin,
  );

  final IHomeService _home;
  final IEnrollmentService _enrollment;
  final ILedgerService _ledger;
  final ITutorManagementService _tutors;
  final IAssessmentService _assessment;
  final IAdminService _admin;

  /// POC funnel constant: the offers store keeps pending offers only, so
  /// accepted/total conversion has no history to derive from yet.
  static const _conversionPct = 75.0;

  /// Maps a roster display name to its tutor id (POC seed convention).
  String _tutorIdFor(String displayName) =>
      'tutor-${displayName.split(' ').first.toLowerCase()}';

  double _creditsFor(
    List<LedgerEntry> entries, {
    String? sourceTag,
    String? accountId,
  }) {
    var total = 0.0;
    for (final entry in entries) {
      if (sourceTag != null && entry.sourceTag != sourceTag) continue;
      for (final posting in entry.postings) {
        if (posting.direction != LedgerDirection.credit) continue;
        if (accountId != null && posting.accountId != accountId) continue;
        total += posting.amount;
      }
    }
    return total;
  }

  double _debitsFor(List<LedgerEntry> entries, {String? sourceTag}) {
    var total = 0.0;
    for (final entry in entries) {
      if (sourceTag != null && entry.sourceTag != sourceTag) continue;
      for (final posting in entry.postings) {
        if (posting.direction != LedgerDirection.debit) continue;
        total += posting.amount;
      }
    }
    return total;
  }

  @override
  Future<Report> getReport(
    Session session,
    UserRole role,
    String id, {
    UserRole? requesterRole,
    String? requesterIdentity,
  }) => switch (role) {
    UserRole.tutor => _tutorReport(session, id),
    UserRole.agent => _agentReport(session, id),
    UserRole.admin => _platformReport(
      session,
      requesterRole ?? UserRole.admin,
      requesterIdentity ?? 'admin',
    ),
    UserRole.student || UserRole.observer => _parentReport(session, id),
  };

  Future<Report> _tutorReport(Session session, String tutorId) async {
    final sessions = await _home.tutorSessions(session);
    final completed = sessions
        .where((s) => s.status == SessionStatus.completed)
        .length;
    final takeHomes = await _home.tutorTakeHomes(session);
    double earnings = 0;
    try {
      earnings = (await _tutors.getEarnings(session, tutorId)).totalEarned;
    } catch (_) {
      // Unknown tutor in the mock roster: report zeros, not an error.
    }
    return Report(
      role: UserRole.tutor,
      id: tutorId,
      sessions: sessions.length,
      attendancePct: sessions.isEmpty ? 0 : completed / sessions.length * 100,
      takeHomes: takeHomes.length,
      earnings: earnings,
      conversionPct: _conversionPct,
    );
  }

  Future<Report> _agentReport(Session session, String agentId) async {
    final enrollments = await _enrollment.listEnrollments(session);
    final ledger = await _ledger.summary(session, limit: 100);
    final roster = await _home.getAgentTutors(session);

    final leaderboard = <TutorLeaderboardEntry>[];
    for (final student in roster.items) {
      final tutorId = _tutorIdFor(student.name);
      final sessions = (await _home.tutorSessions(
        session,
      )).where((s) => s.tutorName == student.name).length;
      double earnings = 0;
      try {
        earnings = (await _tutors.getEarnings(session, tutorId)).totalEarned;
      } catch (_) {
        // Tutor without an earnings seed: row still appears, at zero.
      }
      leaderboard.add(
        TutorLeaderboardEntry(
          tutorId: tutorId,
          displayName: student.name,
          sessions: sessions,
          earnings: earnings,
        ),
      );
    }
    leaderboard.sort((a, b) => b.earnings.compareTo(a.earnings));

    return Report(
      role: UserRole.agent,
      id: agentId,
      enrollments: enrollments.total,
      revenue: _creditsFor(ledger.entries, sourceTag: 'cycle_fee'),
      payouts: _debitsFor(ledger.entries, sourceTag: 'withdrawal'),
      seats: roster.items.length,
      leaderboard: leaderboard,
    );
  }

  Future<Report> _platformReport(
    Session session,
    UserRole requesterRole,
    String requesterIdentity,
  ) async {
    if (requesterRole != UserRole.admin) {
      // House figures are platform-only: deny + audit the attempt (13.1).
      await _admin.recordAudit(
        session,
        requesterIdentity,
        requesterRole,
        'report.house-denied',
        targetType: 'platform-report',
        detail: 'Non-admin requested house revenue figures.',
      );
      throw Exception('House figures are platform-only.');
    }
    final agents = await _admin.listUsers(session, role: 'agent');
    final users = await _admin.listUsers(session);
    final enrollments = await _enrollment.listEnrollments(session);
    final ledger = await _ledger.summary(session, limit: 100);
    return Report(
      role: UserRole.admin,
      id: requesterIdentity,
      agents: agents.total,
      users: users.total,
      cycles: enrollments.total,
      saasRevenue: _creditsFor(
        ledger.entries,
        sourceTag: 'seat_charge',
        accountId: 'acct-platform-saas',
      ),
      houseRevenue: _creditsFor(
        ledger.entries,
        accountId: 'acct-platform-house',
      ),
    );
  }

  Future<Report> _parentReport(Session session, String childId) async {
    final cycles = await _enrollment.listChildCycles(session, childId);
    if (cycles.isEmpty) throw Exception('No cycles for child $childId.');
    final progress = await _assessment.getCycleProgress(
      session,
      cycles.first.id,
    );
    final ledger = await _ledger.summary(session, limit: 100);
    final done = progress.sessionsDone;
    final total = done + progress.sessionsLeft;
    return Report(
      role: UserRole.student,
      id: childId,
      progressPct: total == 0 ? 0 : done / total * 100,
      attendancePct: progress.attendancePct,
      averageGrade: progress.averageGrade,
      // Mock scope: all recorded cycle fees (per-parent tagging is Phase 2).
      payments: _creditsFor(ledger.entries, sourceTag: 'cycle_fee'),
    );
  }

  String _csvCell(String value) {
    if (value.contains(',') || value.contains('"') || value.contains('\n')) {
      return '"${value.replaceAll('"', '""')}"';
    }
    return value;
  }

  String _csv(List<String> header, List<List<String>> rows) {
    final buffer = StringBuffer()..writeln(header.map(_csvCell).join(','));
    for (final row in rows) {
      buffer.writeln(row.map(_csvCell).join(','));
    }
    return buffer.toString();
  }

  @override
  Future<CsvExport> exportCsv(
    Session session,
    String role,
    String id,
  ) async {
    final r = await getReport(
      session,
      UserRole.values.firstWhere((e) => e.name == role),
      id,
      requesterRole: UserRole.admin,
      requesterIdentity: 'admin',
    );
    return switch (role) {
      'tutor' => CsvExport(
        filename: 'tutor-$id.csv',
        content: _csv(
          const [
            'id',
            'sessions',
            'attendancePct',
            'takeHomes',
            'earnings',
            'conversionPct',
          ],
          [
            [
              r.id,
              '${r.sessions ?? 0}',
              '${r.attendancePct ?? 0}',
              '${r.takeHomes ?? 0}',
              '${r.earnings ?? 0}',
              '${r.conversionPct ?? 0}',
            ],
          ],
        ),
        rowCount: 1,
      ),
      'agent' => CsvExport(
        filename: 'agent-$id.csv',
        content: _csv(
          const ['tutorId', 'displayName', 'sessions', 'earnings'],
          (r.leaderboard ?? [])
              .map(
                (l) => [
                  l.tutorId,
                  l.displayName,
                  '${l.sessions}',
                  '${l.earnings}',
                ],
              )
              .toList(),
        ),
        rowCount: r.leaderboard?.length ?? 0,
      ),
      'platform' => CsvExport(
        filename: 'platform.csv',
        content: _csv(
          const ['agents', 'users', 'cycles', 'saasRevenue', 'houseRevenue'],
          [
            [
              '${r.agents ?? 0}',
              '${r.users ?? 0}',
              '${r.cycles ?? 0}',
              '${r.saasRevenue ?? 0}',
              '${r.houseRevenue ?? 0}',
            ],
          ],
        ),
        rowCount: 1,
      ),
      'parent' => CsvExport(
        filename: 'parent-$id.csv',
        content: _csv(
          const [
            'childId',
            'progressPct',
            'attendancePct',
            'averageGrade',
            'payments',
          ],
          [
            [
              r.id,
              '${r.progressPct ?? 0}',
              '${r.attendancePct ?? 0}',
              '${r.averageGrade ?? 0}',
              '${r.payments ?? 0}',
            ],
          ],
        ),
        rowCount: 1,
      ),
      _ => throw Exception('Unknown report role: $role.'),
    };
  }
}
