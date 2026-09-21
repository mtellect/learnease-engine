import 'package:test/test.dart';

import 'package:learnease_server/src/core/startup/startup_service.dart';
import 'package:learnease_server/src/generated/protocol.dart';

// Import the generated test helper file, it contains everything you need.
import 'test_tools/serverpod_test_tools.dart';

/// Contract tests for the four-wallet double-entry ledger (POC ch.8.1).
///
/// The endpoint delegates to [ILedgerService] via get_it, so tests must
/// register services first (same as `lib/server.dart` does at boot).
void main() {
  setUpAll(() async {
    await StartupService.instance.register();
  });

  withServerpod('Given Ledger endpoint', (sessionBuilder, endpoints) {
    test('summary returns projected balances and recent entries', () async {
      final summary = await endpoints.ledger.summary(sessionBuilder, limit: 20);
      expect(summary.balances, isNotEmpty);
      expect(summary.entries, isNotEmpty);

      // Double-entry invariant: across all accounts, credits == debits, so the
      // sum of every projected balance is zero.
      final total = summary.balances.fold<double>(
        0,
        (sum, b) => sum + b.balance,
      );
      expect(total, closeTo(0, 0.0001));
    });

    test('every entry has balanced postings', () async {
      final summary = await endpoints.ledger.summary(sessionBuilder, limit: 20);
      for (final entry in summary.entries) {
        var debit = 0.0;
        var credit = 0.0;
        for (final p in entry.postings) {
          if (p.direction == LedgerDirection.debit) {
            debit += p.amount;
          } else {
            credit += p.amount;
          }
        }
        expect(debit, closeTo(credit, 0.0001));
      }
    });

    test('topUp credits the account and debits the gateway', () async {
      final before = await _balance(
        endpoints,
        sessionBuilder,
        'acct-parent-adaeze',
      );
      final entry = await endpoints.ledger.topUp(
        sessionBuilder,
        'acct-parent-adaeze',
        5000,
      );
      expect(entry.sourceTag, 'top_up');
      final after = await _balance(
        endpoints,
        sessionBuilder,
        'acct-parent-adaeze',
      );
      expect(after - before, closeTo(5000, 0.0001));
    });

    test('chargeCycleFee moves parent → agent', () async {
      final parentBefore = await _balance(
        endpoints,
        sessionBuilder,
        'acct-parent-adaeze',
      );
      final agentBefore = await _balance(
        endpoints,
        sessionBuilder,
        'acct-agent-house',
      );
      final entry = await endpoints.ledger.chargeCycleFee(
        sessionBuilder,
        'acct-parent-adaeze',
        'acct-agent-house',
        12000,
      );
      expect(entry.sourceTag, 'cycle_fee');
      expect(
        await _balance(endpoints, sessionBuilder, 'acct-parent-adaeze'),
        closeTo(parentBefore - 12000, 0.0001),
      );
      expect(
        await _balance(endpoints, sessionBuilder, 'acct-agent-house'),
        closeTo(agentBefore + 12000, 0.0001),
      );
    });

    test('postTutorEarning moves agent → tutor', () async {
      final entry = await endpoints.ledger.postTutorEarning(
        sessionBuilder,
        'acct-agent-house',
        'acct-tutor-jane',
        3000,
        'sess-900',
      );
      expect(entry.sourceTag, 'tutor_earning');
      expect(entry.description, contains('sess-900'));
    });

    test('chargeSeat moves agent → platform saas', () async {
      final entry = await endpoints.ledger.chargeSeat(
        sessionBuilder,
        'acct-agent-bright',
        'starter',
        10,
      );
      expect(entry.sourceTag, 'seat_charge');
    });

    test('withdraw moves tutor → gateway', () async {
      final entry = await endpoints.ledger.withdraw(
        sessionBuilder,
        'acct-tutor-jane',
        2000,
      );
      expect(entry.sourceTag, 'withdrawal');
    });
  });
}

Future<double> _balance(
  TestEndpoints endpoints,
  TestSessionBuilder sessionBuilder,
  String accountId,
) async {
  final summary = await endpoints.ledger.summary(sessionBuilder, limit: 20);
  return summary.balances.firstWhere((b) => b.account.id == accountId).balance;
}
