import 'package:learnease_client/learnease_client.dart';

import 'i_ledger_service.dart';

export 'i_ledger_service.dart';

/// Thin wrapper over the generated ledger endpoint.
class LedgerService implements ILedgerService {
  final EndpointLedger _ledger;

  LedgerService({required this._ledger});

  @override
  Future<LedgerSummary> summary({int limit = 20}) =>
      _ledger.summary(limit: limit);

  @override
  Future<LedgerEntry> topUp(String accountId, double amount) =>
      _ledger.topUp(accountId, amount);

  @override
  Future<LedgerEntry> transfer(
    String fromAccountId,
    String toAccountId,
    double amount,
    String description, {
    String? sourceTag,
  }) => _ledger.transfer(
    fromAccountId,
    toAccountId,
    amount,
    description,
    sourceTag: sourceTag,
  );

  @override
  Future<LedgerEntry> chargeCycleFee(
    String parentAccountId,
    String agentAccountId,
    double amount,
  ) => _ledger.chargeCycleFee(parentAccountId, agentAccountId, amount);

  @override
  Future<LedgerEntry> postTutorEarning(
    String agentAccountId,
    String tutorAccountId,
    double amount,
    String sessionId,
  ) => _ledger.postTutorEarning(
    agentAccountId,
    tutorAccountId,
    amount,
    sessionId,
  );

  @override
  Future<LedgerEntry> chargeSeat(
    String agentAccountId,
    String tier,
    double amount,
  ) => _ledger.chargeSeat(agentAccountId, tier, amount);

  @override
  Future<LedgerEntry> withdraw(String tutorAccountId, double amount) =>
      _ledger.withdraw(tutorAccountId, amount);
}
