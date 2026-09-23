import 'package:serverpod/serverpod.dart';
import 'package:learnease_server/src/generated/protocol.dart';

import 'i_ledger_service.dart';

/// Four-wallet double-entry ledger (POC ch.8.1): canned, in-memory accounts and
/// entries. Wallet balances are projected from postings.
///
/// Persisted logic replaces these bodies WITHOUT changing the signatures.
class LedgerService implements ILedgerService {
  LedgerService() {
    _seed();
  }

  final List<LedgerAccount> _accounts = [];
  final List<LedgerEntry> _entries = [];
  int _seq = 500;

  String _nextId(String prefix) => '$prefix-${++_seq}';

  LedgerAccount _account(String id) => _accounts.firstWhere(
    (a) => a.id == id,
    orElse: () => throw Exception('Ledger account $id not found.'),
  );

  void _seed() {
    _accounts.addAll([
      LedgerAccount(
        id: 'acct-parent-adaeze',
        kind: WalletKind.parent,
        ownerId: 'parent-adaeze',
        name: 'Adaeze · Parent',
      ),
      LedgerAccount(
        id: 'acct-agent-house',
        kind: WalletKind.agent,
        ownerId: 'house',
        name: 'Learnease Academy · House',
      ),
      LedgerAccount(
        id: 'acct-agent-bright',
        kind: WalletKind.agent,
        ownerId: 'agent-bright',
        name: 'Bright Academy',
      ),
      LedgerAccount(
        id: 'acct-tutor-jane',
        kind: WalletKind.tutor,
        ownerId: 'tutor-jane',
        name: 'Jane · Tutor',
      ),
      LedgerAccount(
        id: 'acct-platform-saas',
        kind: WalletKind.platform,
        ownerId: 'platform',
        name: 'Platform · SaaS',
        subledger: 'saas',
      ),
      LedgerAccount(
        id: 'acct-platform-house',
        kind: WalletKind.platform,
        ownerId: 'platform',
        name: 'Platform · House agent',
        subledger: 'house_agent',
      ),
      LedgerAccount(
        id: 'acct-external',
        kind: WalletKind.gateway,
        ownerId: 'external',
        name: 'Gateway · External',
      ),
    ]);

    // Seed: top-up → cycle fee → tutor accrual.
    _post(
      'Wallet top-up',
      'acct-external',
      'acct-parent-adaeze',
      100000,
      'top_up',
    );
    _post(
      'Cycle fee · Kid 1',
      'acct-parent-adaeze',
      'acct-agent-house',
      72000,
      'cycle_fee',
    );
    _post(
      'Tutor accrual · sess-001',
      'acct-agent-house',
      'acct-tutor-jane',
      3000,
      'tutor_earning',
    );
  }

  LedgerEntry _post(
    String description,
    String debitAccountId,
    String creditAccountId,
    double amount,
    String? sourceTag,
  ) {
    final entry = LedgerEntry(
      id: _nextId('entry'),
      description: description,
      sourceTag: sourceTag,
      createdAt: DateTime.now(),
      postings: [
        LedgerPosting(
          accountId: debitAccountId,
          direction: LedgerDirection.debit,
          amount: amount,
        ),
        LedgerPosting(
          accountId: creditAccountId,
          direction: LedgerDirection.credit,
          amount: amount,
        ),
      ],
    );
    _entries.add(entry);
    return entry;
  }

  double _balance(String accountId) {
    var balance = 0.0;
    for (final entry in _entries) {
      for (final p in entry.postings) {
        if (p.accountId != accountId) continue;
        balance += p.direction == LedgerDirection.credit ? p.amount : -p.amount;
      }
    }
    return balance;
  }

  @override
  Future<LedgerSummary> summary(Session session, {int limit = 20}) async {
    final balances = _accounts
        .map((a) => WalletBalance(account: a, balance: _balance(a.id)))
        .toList();
    return LedgerSummary(
      balances: balances,
      entries: _entries.reversed.take(limit).toList(),
    );
  }

  @override
  Future<LedgerEntry> topUp(
    Session session,
    String accountId,
    double amount,
  ) async {
    _account(accountId);
    return _post('Wallet top-up', 'acct-external', accountId, amount, 'top_up');
  }

  @override
  Future<LedgerEntry> transfer(
    Session session,
    String fromAccountId,
    String toAccountId,
    double amount,
    String description, {
    String? sourceTag,
  }) async {
    _account(fromAccountId);
    _account(toAccountId);
    return _post(description, fromAccountId, toAccountId, amount, sourceTag);
  }

  @override
  Future<LedgerEntry> chargeCycleFee(
    Session session,
    String parentAccountId,
    String agentAccountId,
    double amount,
  ) async {
    _account(parentAccountId);
    _account(agentAccountId);
    return _post(
      'Cycle fee',
      parentAccountId,
      agentAccountId,
      amount,
      'cycle_fee',
    );
  }

  @override
  Future<LedgerEntry> postTutorEarning(
    Session session,
    String agentAccountId,
    String tutorAccountId,
    double amount,
    String sessionId,
  ) async {
    _account(agentAccountId);
    _account(tutorAccountId);
    return _post(
      'Tutor accrual · $sessionId',
      agentAccountId,
      tutorAccountId,
      amount,
      'tutor_earning',
    );
  }

  @override
  Future<LedgerEntry> chargeSeat(
    Session session,
    String agentAccountId,
    String tier,
    double amount,
  ) async {
    _account(agentAccountId);
    return _post(
      'Seat subscription · $tier',
      agentAccountId,
      'acct-platform-saas',
      amount,
      'seat_charge',
    );
  }

  @override
  Future<LedgerEntry> withdraw(
    Session session,
    String tutorAccountId,
    double amount,
  ) async {
    _account(tutorAccountId);
    return _post(
      'Withdrawal',
      tutorAccountId,
      'acct-external',
      amount,
      'withdrawal',
    );
  }
}
