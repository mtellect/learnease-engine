import 'package:get_it/get_it.dart';
import 'package:learnease_server/src/features/ledger/services/i_ledger_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'package:serverpod/serverpod.dart';

// Four-wallet double-entry ledger endpoint (POC ch.8.1).
//
// Thin delegation layer over [ILedgerService] (registered via [StartupService]).

/// Ledger dashboard + money movements.
class LedgerEndpoint extends Endpoint {
  ILedgerService get _service => GetIt.instance<ILedgerService>();

  /// Projected balances plus the most recent entries (newest first).
  Future<LedgerSummary> summary(Session session, {int limit = 20}) =>
      _service.summary(session, limit: limit);

  /// Gateway top-up: external → account.
  Future<LedgerEntry> topUp(Session session, String accountId, double amount) =>
      _service.topUp(session, accountId, amount);

  /// Generic double-entry movement between two accounts.
  Future<LedgerEntry> transfer(
    Session session,
    String fromAccountId,
    String toAccountId,
    double amount,
    String description, {
    String? sourceTag,
  }) => _service.transfer(
    session,
    fromAccountId,
    toAccountId,
    amount,
    description,
    sourceTag: sourceTag,
  );

  /// Cycle fee: parent wallet → agent wallet (ch.4.3).
  Future<LedgerEntry> chargeCycleFee(
    Session session,
    String parentAccountId,
    String agentAccountId,
    double amount,
  ) =>
      _service.chargeCycleFee(session, parentAccountId, agentAccountId, amount);

  /// Per-session tutor accrual: agent wallet → tutor wallet (PND, ch.5.4).
  Future<LedgerEntry> postTutorEarning(
    Session session,
    String agentAccountId,
    String tutorAccountId,
    double amount,
    String sessionId,
  ) => _service.postTutorEarning(
    session,
    agentAccountId,
    tutorAccountId,
    amount,
    sessionId,
  );

  /// Seat subscription: agent wallet → platform `saas` (ch.9.1).
  Future<LedgerEntry> chargeSeat(
    Session session,
    String agentAccountId,
    String tier,
    double amount,
  ) => _service.chargeSeat(session, agentAccountId, tier, amount);

  /// Withdrawal: tutor wallet → external (ch.8.3).
  Future<LedgerEntry> withdraw(
    Session session,
    String tutorAccountId,
    double amount,
  ) => _service.withdraw(session, tutorAccountId, amount);
}
