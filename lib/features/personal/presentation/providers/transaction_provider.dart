import 'package:flutter/foundation.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/usecases/add_transaction.dart';
import '../../domain/usecases/delete_transaction.dart';
import '../../domain/usecases/get_statistics.dart';
import '../../domain/usecases/get_transactions.dart';
import '../../../../core/usecases/usecase.dart';

/// Provider for managing transaction state.
///
/// This provider handles all transaction-related operations including:
/// - Loading and caching transactions
/// - Adding new transactions
/// - Deleting transactions
/// - Calculating statistics (income, expense, balance)
///
/// Example usage:
/// ```dart
/// Consumer<TransactionProvider>(
///   builder: (context, provider, child) {
///     if (provider.isLoading) return CircularProgressIndicator();
///     if (provider.error != null) return Text(provider.error!);
///     return ListView(children: provider.transactions.map(...).toList());
///   },
/// )
/// ```
class TransactionProvider extends ChangeNotifier {
  final GetTransactions getTransactionsUseCase;
  final AddTransaction addTransactionUseCase;
  final DeleteTransaction deleteTransactionUseCase;
  final GetStatistics getStatisticsUseCase;

  TransactionProvider({
    required this.getTransactionsUseCase,
    required this.addTransactionUseCase,
    required this.deleteTransactionUseCase,
    required this.getStatisticsUseCase,
  });

  List<Transaction> _transactions = [];
  bool _isLoading = false;
  String? _error;
  double _totalIncome = 0;
  double _totalExpense = 0;
  double _balance = 0;

  List<Transaction> get transactions => _transactions;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get totalIncome => _totalIncome;
  double get totalExpense => _totalExpense;
  double get balance => _balance;

  List<Transaction> get incomeTransactions =>
      _transactions.where((t) => t.type == TransactionType.income).toList();

  List<Transaction> get expenseTransactions =>
      _transactions.where((t) => t.type == TransactionType.expense).toList();

  Future<void> loadTransactions() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getTransactionsUseCase(const NoParams());
    result.fold(
      (failure) {
        _error = failure.message;
        _isLoading = false;
        notifyListeners();
      },
      (transactions) {
        _transactions = transactions;
        _isLoading = false;
        _loadStatistics();
      },
    );
  }

  Future<void> _loadStatistics() async {
    final result = await getStatisticsUseCase(const NoParams());
    result.fold(
      (failure) => _error = failure.message,
      (stats) {
        _totalIncome = stats['totalIncome'] ?? 0;
        _totalExpense = stats['totalExpense'] ?? 0;
        _balance = stats['balance'] ?? 0;
      },
    );
    notifyListeners();
  }

  Future<bool> addTransaction(Transaction transaction) async {
    _isLoading = true;
    notifyListeners();

    final result = await addTransactionUseCase(
      AddTransactionParams(transaction: transaction),
    );

    return result.fold(
      (failure) {
        _error = failure.message;
        _isLoading = false;
        notifyListeners();
        return false;
      },
      (transaction) {
        _isLoading = false;
        loadTransactions(); // Reload all data
        return true;
      },
    );
  }

  Future<bool> deleteTransaction(String id) async {
    _isLoading = true;
    notifyListeners();

    final result = await deleteTransactionUseCase(
      DeleteTransactionParams(id: id),
    );

    return result.fold(
      (failure) {
        _error = failure.message;
        _isLoading = false;
        notifyListeners();
        return false;
      },
      (_) {
        _isLoading = false;
        loadTransactions(); // Reload all data
        return true;
      },
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
