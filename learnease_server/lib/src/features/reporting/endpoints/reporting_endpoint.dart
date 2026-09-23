import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/reporting/services/i_reporting_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Role reports endpoint (POC ch.13.1).
//
// Thin delegation layer over [IReportingService] (registered via
// [StartupService]). Reports compose the queryable services; CSV export is
// generated server-side from the same shapes.

/// Unified role report + CSV export.
class ReportingEndpoint extends Endpoint {
  IReportingService get _service => GetIt.instance<IReportingService>();

  /// Returns a [Report] for the given [role] and [id].
  /// Only the fields relevant to the role are populated.
  Future<Report> getReport(
    Session session,
    UserRole role,
    String id, {
    UserRole? requesterRole,
    String? requesterIdentity,
  }) => _service.getReport(
    session,
    role,
    id,
    requesterRole: requesterRole,
    requesterIdentity: requesterIdentity,
  );

  /// CSV download for a role report (role: tutor/agent/platform/parent).
  Future<CsvExport> exportCsv(Session session, String role, String id) =>
      _service.exportCsv(session, role, id);
}
