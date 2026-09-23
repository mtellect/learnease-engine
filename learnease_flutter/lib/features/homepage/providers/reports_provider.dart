import 'package:flutter/foundation.dart';
import 'package:learnease_flutter/features/authentication/providers/authentication_provider.dart';

import '../services/i_reporting_service.dart';

/// Unified role-based report provider (POC ch.13.1).
///
/// Reads role and identity from [AuthenticationProvider]. No constructor
/// args needed beyond the service and auth — the caller just calls [load]
/// and the right report appears.
class ReportsProvider extends ChangeNotifier {
  final IReportingService _service;
  final AuthenticationProvider _auth;

  ReportsProvider(this._service, this._auth);

  bool loading = false;
  String? error;
  Report? report;
  String? exportedFilename;

  UserRole get _role => _auth.role ?? UserRole.student;
  String get _id => switch (_role) {
    UserRole.tutor => 'tutor-jane',
    UserRole.agent => 'house',
    UserRole.admin => 'admin',
    UserRole.student || UserRole.observer => 'ward-1',
  };

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      report = await _service.getReport(_role, _id);
      loading = false;
      notifyListeners();
    } catch (e) {
      error = '$e';
      loading = false;
      notifyListeners();
    }
  }

  Future<CsvExport?> export() async {
    try {
      final file = await _service.exportCsv(_role.name, _id);
      exportedFilename = file.filename;
      notifyListeners();
      return file;
    } catch (e) {
      error = '$e';
      notifyListeners();
      return null;
    }
  }
}
