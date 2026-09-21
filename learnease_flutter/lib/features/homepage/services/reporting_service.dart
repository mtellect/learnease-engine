import 'package:learnease_client/learnease_client.dart';

import 'i_reporting_service.dart';

export 'i_reporting_service.dart';

/// Thin wrapper over the generated reporting endpoint.
class ReportingService implements IReportingService {
  final EndpointReporting _reporting;

  ReportingService({required this._reporting});

  @override
  Future<TutorReport> tutorReport(String tutorId) =>
      _reporting.tutorReport(tutorId);

  @override
  Future<AgentReport> agentReport(String agentId) =>
      _reporting.agentReport(agentId);

  @override
  Future<ParentReport> parentReport(String childId) =>
      _reporting.parentReport(childId);

  @override
  Future<CsvExport> exportCsv(String role, String id) =>
      _reporting.exportCsv(role, id);
}
