import 'package:learnease_client/learnease_client.dart';

export 'package:learnease_client/learnease_client.dart'
    show Report, CsvExport, UserRole, TutorLeaderboardEntry;

/// Role reports + CSV export backend contract (POC ch.13.1).
abstract class IReportingService {
  Future<Report> getReport(UserRole role, String id);

  Future<CsvExport> exportCsv(String role, String id);
}
