import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/reporting/services/i_reporting_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Role reports endpoint (POC ch.13.1).
//
// Thin delegation layer over [IReportingService] (registered via
// [StartupService]). Reports compose the queryable services; CSV export is
// generated server-side from the same shapes.

/// Tutor / agent / platform / parent reports + CSV export.
class ReportingEndpoint extends Endpoint {
  IReportingService get _service => GetIt.instance<IReportingService>();

  /// Tutor: sessions, attendance, take-homes, earnings, conversion %.
  Future<TutorReport> tutorReport(Session session, String tutorId) =>
      _service.tutorReport(session, tutorId);

  /// Agent: enrollments, revenue, payouts, seats, tutor leaderboard.
  Future<AgentReport> agentReport(Session session, String agentId) =>
      _service.agentReport(session, agentId);

  /// Platform: agents, users, cycles, saas vs house_agent revenue.
  /// Non-admin callers are denied (the attempt is audited).
  Future<PlatformReport> platformReport(
    Session session,
    UserRole requesterRole,
    String requesterIdentity,
  ) => _service.platformReport(session, requesterRole, requesterIdentity);

  /// Parent: child progress, attendance, grades, payments.
  Future<ParentReport> parentReport(Session session, String childId) =>
      _service.parentReport(session, childId);

  /// CSV download for a role report (role: tutor/agent/platform/parent).
  Future<CsvExport> exportCsv(Session session, String role, String id) =>
      _service.exportCsv(session, role, id);
}
