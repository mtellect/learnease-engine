import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';

import '../../services/i_reporting_service.dart';
import 'agent_reports_provider_state.dart';

export 'agent_reports_provider_state.dart';

/// Agent role report + CSV export (POC ch.13.1).
///
/// dey_chop provider convention: ValueNotifier + freezed state.
/// POC placeholder agent until auth supplies the real profile.
class AgentReportsProvider
    extends SafeValueNotifier<AgentReportsProviderState> {
  final IReportingService _service;

  AgentReportsProvider(this._service)
    : super(const AgentReportsProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  AgentReport? get report => value.report;
  String? get exportedFilename => value.exportedFilename;

  void _update(
    AgentReportsProviderState Function(AgentReportsProviderState) cb,
  ) => update(cb);

  Future<void> load([String agentId = 'house']) async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final report = await _service.agentReport(agentId);
      _update((s) => s.copyWith(report: report, loading: false));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  /// Exports the agent CSV and records the filename for confirmation UI.
  Future<CsvExport?> export([String agentId = 'house']) async {
    try {
      final file = await _service.exportCsv('agent', agentId);
      _update((s) => s.copyWith(exportedFilename: file.filename));
      return file;
    } catch (e) {
      _update((s) => s.copyWith(error: '$e'));
      return null;
    }
  }
}
