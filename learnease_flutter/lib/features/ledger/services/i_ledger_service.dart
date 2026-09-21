import 'package:learnease_client/learnease_client.dart';

/// Four-wallet double-entry ledger backend contract (POC ch.8.1).
abstract class ILedgerService {
  Future<LedgerSummary> summary({int limit = 20});

  Future<LedgerEntry> topUp(String accountId, double amount);

  Future<LedgerEntry> transfer(
    String fromAccountId,
    String toAccountId,
    double amount,
    String description, {
    String? sourceTag,
  });

  Future<LedgerEntry> chargeCycleFee(
    String parentAccountId,
    String agentAccountId,
    double amount,
  );

  Future<LedgerEntry> postTutorEarning(
    String agentAccountId,
    String tutorAccountId,
    double amount,
    String sessionId,
  );

  Future<LedgerEntry> chargeSeat(
    String agentAccountId,
    String tier,
    double amount,
  );

  Future<LedgerEntry> withdraw(String tutorAccountId, double amount);
}
