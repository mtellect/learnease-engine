import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Role reports + CSV export contract (POC ch.13.1).
///
/// Reports compose the existing queryable services; nothing here owns
/// primary data. House figures are platform-only: non-admin requests for
/// [platformReport] are denied and the attempt is audited.
abstract class IReportingService {
  /// Tutor: sessions, attendance, take-homes, earnings, conversion %.
  Future<TutorReport> tutorReport(Session session, String tutorId);

  /// Agent: enrollments, revenue, payouts, seats, tutor leaderboard.
  Future<AgentReport> agentReport(Session session, String agentId);

  /// Platform: agents, users, cycles, saas vs house_agent revenue.
  /// Non-admin callers are denied (the attempt is audited).
  Future<PlatformReport> platformReport(
    Session session,
    UserRole requesterRole,
    String requesterIdentity,
  );

  /// Parent: child progress, attendance, grades, payments.
  Future<ParentReport> parentReport(Session session, String childId);

  /// CSV download for a role report. [role] is one of
  /// tutor/agent/platform/parent; [id] is the tutor/agent/child id
  /// (ignored for platform).
  Future<CsvExport> exportCsv(Session session, String role, String id);
}
