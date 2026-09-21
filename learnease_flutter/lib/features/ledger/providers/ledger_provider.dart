import 'package:learnease_flutter/core/utils/safe_value_notifier.dart';
import 'package:learnease_client/learnease_client.dart';

import '../services/i_ledger_service.dart';
import 'ledger_provider_state.dart';

export 'ledger_provider_state.dart';

/// Four-wallet double-entry ledger (POC ch.8.1): balances + entries + moves.
///
/// dey_chop provider convention: ValueNotifier + freezed state.
class LedgerProvider extends SafeValueNotifier<LedgerProviderState> {
  final ILedgerService _service;

  LedgerProvider(this._service) : super(const LedgerProviderState());

  bool get loading => value.loading;
  String? get error => value.error;
  LedgerSummary? get summary => value.summary;
  List<WalletBalance> get balances => value.summary?.balances ?? const [];
  List<LedgerEntry> get entries => value.summary?.entries ?? const [];

  void _update(LedgerProviderState Function(LedgerProviderState) cb) =>
      update(cb);

  Future<void> load() async {
    _update((s) => s.copyWith(loading: true, error: null));
    try {
      final summary = await _service.summary();
      _update((s) => s.copyWith(summary: summary, loading: false));
    } catch (e) {
      _update((s) => s.copyWith(error: '$e', loading: false));
    }
  }

  Future<void> topUp(String accountId, double amount) async {
    await _service.topUp(accountId, amount);
    await load();
  }

  Future<void> chargeCycleFee(
    String parentAccountId,
    String agentAccountId,
    double amount,
  ) async {
    await _service.chargeCycleFee(parentAccountId, agentAccountId, amount);
    await load();
  }

  Future<void> postTutorEarning(
    String agentAccountId,
    String tutorAccountId,
    double amount,
    String sessionId,
  ) async {
    await _service.postTutorEarning(
      agentAccountId,
      tutorAccountId,
      amount,
      sessionId,
    );
    await load();
  }

  Future<void> chargeSeat(
    String agentAccountId,
    String tier,
    double amount,
  ) async {
    await _service.chargeSeat(agentAccountId, tier, amount);
    await load();
  }

  Future<void> withdraw(String tutorAccountId, double amount) async {
    await _service.withdraw(tutorAccountId, amount);
    await load();
  }
}
