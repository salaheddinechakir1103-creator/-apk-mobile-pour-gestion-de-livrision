enum TransactionType {
  bankTransfer,
  cash,
}

enum TransactionStatus {
  processed,
  deposited,
  pending,
}

class Transaction {
  final String title;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final TransactionStatus status;

  Transaction({
    required this.title,
    required this.amount,
    required this.date,
    required this.type,
    required this.status,
  });
}
