import 'package:learnease_client/learnease_client.dart';

import 'i_reporting_service.dart';

export 'i_reporting_service.dart';

/// Thin wrapper over the generated reporting endpoint.
class ReportingService implements IReportingService {
  final EndpointReporting _reporting;

  ReportingService({required this._reporting});

  @override
  Future<Report> getReport(UserRole role, String id) =>
      _reporting.getReport(role, id);

  @override
  Future<CsvExport> exportCsv(String role, String id) =>
      _reporting.exportCsv(role, id);
}
