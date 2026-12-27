import 'model/wallet_transactions.dart';

final List<WalletTransaction> fakeWalletTransactions = [
  WalletTransaction(
    id: 'tx-001',
    workerId: 'worker-001',
    bookingId: 'booking-101',
    type: TransactionType.earning,
    amount: 1500,
    status: TransactionStatus.completed,
    description: 'House Cleaning Service',
    createdAt: DateTime.now().subtract(const Duration(hours: 3)),
  ),
  WalletTransaction(
    id: 'tx-002',
    workerId: 'worker-001',
    bookingId: 'booking-102',
    type: TransactionType.earning,
    amount: 700,
    status: TransactionStatus.completed,
    description: 'Clothes Washing (Large Basket)',
    createdAt: DateTime.now().subtract(const Duration(hours: 1)),
  ),
  WalletTransaction(
    id: 'tx-003',
    workerId: 'worker-001',
    bookingId: null,
    type: TransactionType.withdrawal,
    amount: 1000,
    status: TransactionStatus.completed,
    description: 'M-Pesa Withdrawal',
    createdAt: DateTime.now().subtract(const Duration(days: 2)),
  ),
];
