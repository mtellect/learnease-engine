import 'package:learnease_client/learnease_client.dart';

export 'package:learnease_client/learnease_client.dart'
    show TutorReport, AgentReport, PlatformReport, ParentReport, CsvExport;

/// Role reports + CSV export backend contract (POC ch.13.1).
abstract class IReportingService {
  Future<TutorReport> tutorReport(String tutorId);

  Future<AgentReport> agentReport(String agentId);

  Future<ParentReport> parentReport(String childId);

  Future<CsvExport> exportCsv(String role, String id);
}
