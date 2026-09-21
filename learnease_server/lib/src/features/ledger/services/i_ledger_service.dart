import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

/// Four-wallet double-entry ledger (POC ch.8.1).
///
/// The ledger is the money truth; wallets are projections of account balances.
/// Every movement is an [LedgerEntry] whose postings balance (debits ==
/// credits).
abstract class ILedgerService {
  /// Projected balances plus the most recent entries (newest first).
  Future<LedgerSummary> summary(Session session, {int limit = 20});

  /// Gateway top-up: external → account.
  Future<LedgerEntry> topUp(Session session, String accountId, double amount);

  /// Generic double-entry movement between two accounts.
  Future<LedgerEntry> transfer(
    Session session,
    String fromAccountId,
    String toAccountId,
    double amount,
    String description, {
    String? sourceTag,
  });

  /// Cycle fee: parent wallet → agent wallet (ch.4.3).
  Future<LedgerEntry> chargeCycleFee(
    Session session,
    String parentAccountId,
    String agentAccountId,
    double amount,
  );

  /// Per-session tutor accrual: agent wallet → tutor wallet (PND, ch.5.4).
  Future<LedgerEntry> postTutorEarning(
    Session session,
    String agentAccountId,
    String tutorAccountId,
    double amount,
    String sessionId,
  );

  /// Seat subscription: agent wallet → platform `saas` (ch.9.1).
  Future<LedgerEntry> chargeSeat(
    Session session,
    String agentAccountId,
    String tier,
    double amount,
  );

  /// Withdrawal: tutor wallet → external (ch.8.3).
  Future<LedgerEntry> withdraw(
    Session session,
    String tutorAccountId,
    double amount,
  );
}
