enum TransactionType { earning, withdrawal }

enum TransactionStatus { pending, completed, failed }

class WalletTransaction {
  final String id;
  final String workerId;
  final String? bookingId;
  final TransactionType type;
  final int amount; // positive integer in KES / cents
  final TransactionStatus status;
  final String? description;
  final DateTime createdAt;

  const WalletTransaction({
    required this.id,
    required this.workerId,
    this.bookingId,
    required this.type,
    required this.amount,
    this.status = TransactionStatus.completed,
    this.description,
    required this.createdAt,
  });
}