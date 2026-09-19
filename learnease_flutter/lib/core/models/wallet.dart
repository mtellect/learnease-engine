class Wallet {
  final double balance;
  final List<WalletTransaction> recentTransactions;

  const Wallet({
    required this.balance,
    required this.recentTransactions,
  });
}

class WalletTransaction {
  final String id;
  final String description;
  final double amount;
  final TransactionType type;
  final DateTime date;

  const WalletTransaction({
    required this.id,
    required this.description,
    required this.amount,
    required this.type,
    required this.date,
  });
}

enum TransactionType { credit, debit }
