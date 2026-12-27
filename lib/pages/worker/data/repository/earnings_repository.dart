import '../model/wallet_transactions.dart';

abstract class EarningsRepository {
  /// Fetch all transactions for a specific worker
  Future<List<WalletTransaction>> getTransactions(String workerId);

  /// Calculate total earnings balance
  Future<int> getBalance(String workerId);

  Future<int>todaysEarning(String workerId);
  /// Request a withdrawal
  Future<bool> requestWithdrawal({
    required String workerId,
    required int amount,
  });
}
