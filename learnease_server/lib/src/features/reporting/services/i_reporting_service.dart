import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Role reports + CSV export contract (POC ch.13.1).
///
/// Reports compose the existing queryable services; nothing here owns
/// primary data. House figures are platform-only: non-admin requests for
/// platform reports are denied and the attempt is audited.
abstract class IReportingService {
  /// Returns a [Report] for the given [role] and [id].
  /// Only the fields relevant to the role are populated.
  Future<Report> getReport(
    Session session,
    UserRole role,
    String id, {
    UserRole? requesterRole,
    String? requesterIdentity,
  });

  /// CSV download for a role report.
  Future<CsvExport> exportCsv(Session session, String role, String id);
}
