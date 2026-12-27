import 'earnings_repository.dart';
import '../model/wallet_transactions.dart';
import '../fake_wallet_transactions.dart';

class FakeEarningsRepository implements EarningsRepository {
  final List<WalletTransaction> _transactions = List.from(fakeWalletTransactions);

  @override
  Future<List<WalletTransaction>> getTransactions(String workerId) async {
    await Future.delayed(const Duration(milliseconds: 500)); // Simulate delay
    return _transactions.where((t) => t.workerId == workerId).toList();
  }

  @override
  Future<int> getBalance(String workerId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final workerTxs = _transactions.where(
      (t) => t.workerId == workerId && t.status == TransactionStatus.completed,
    );

    int totalEarnings = 0;
    int totalWithdrawals = 0;

    for (var tx in workerTxs) {
      if (tx.type == TransactionType.earning) {
        totalEarnings += tx.amount;
      } else if (tx.type == TransactionType.withdrawal) {
        totalWithdrawals += tx.amount;
      }
    }

    return totalEarnings - totalWithdrawals;
  }

  @override
  Future<int> todaysEarning(String workerId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final now = DateTime.now();

    final todayTxs = _transactions.where((t) {
      final isSameDay = t.createdAt.year == now.year &&
          t.createdAt.month == now.month &&
          t.createdAt.day == now.day;

      return t.workerId == workerId &&
          t.type == TransactionType.earning &&
          t.status == TransactionStatus.completed &&
          isSameDay;
    });

    int totalToday = 0;
    for (var tx in todayTxs) {
      totalToday += tx.amount;
    }

    return totalToday;
  }

  @override
  Future<bool> requestWithdrawal({
    required String workerId,
    required int amount,
  }) async {
    await Future.delayed(const Duration(seconds: 1));
    _transactions.insert(
      0,
      WalletTransaction(
        id: 'tx-${DateTime.now().millisecondsSinceEpoch}',
        workerId: workerId,
        type: TransactionType.withdrawal,
        amount: amount,
        status: TransactionStatus.completed,
        description: 'M-Pesa Withdrawal',
        createdAt: DateTime.now(),
      ),
    );
    return true;
  }
}