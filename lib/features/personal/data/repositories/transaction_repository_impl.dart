import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transaction_repository.dart';
import '../datasources/transaction_local_datasource.dart';
import '../models/transaction_model.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionLocalDataSource localDataSource;

  TransactionRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions() async {
    try {
      AppLogger.info('Fetching all transactions');
      final transactions = await localDataSource.getTransactions();
      AppLogger.info(
          'Successfully fetched ${transactions.length} transactions');
      return Right(transactions);
    } on CacheException catch (e) {
      AppLogger.error('Cache error while fetching transactions', error: e);
      return Left(CacheFailure(message: e.message));
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error while fetching transactions',
          error: e, stackTrace: stackTrace);
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactionsByDateRange(
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      final transactions = await localDataSource.getTransactions();
      final filtered = transactions
          .where((t) =>
              t.date.isAfter(startDate.subtract(const Duration(days: 1))) &&
              t.date.isBefore(endDate.add(const Duration(days: 1))))
          .toList();
      return Right(filtered);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Transaction>> addTransaction(
      Transaction transaction) async {
    try {
      AppLogger.info('Adding new transaction: ${transaction.id}');
      final model = TransactionModel.fromEntity(transaction);
      final result = await localDataSource.addTransaction(model);
      AppLogger.info('Successfully added transaction: ${result.id}');
      return Right(result);
    } on CacheException catch (e) {
      AppLogger.error('Cache error while adding transaction', error: e);
      return Left(CacheFailure(message: e.message));
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error while adding transaction',
          error: e, stackTrace: stackTrace);
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteTransaction(String id) async {
    try {
      AppLogger.info('Deleting transaction: $id');
      await localDataSource.deleteTransaction(id);
      AppLogger.info('Successfully deleted transaction: $id');
      return const Right(null);
    } on CacheException catch (e) {
      AppLogger.error('Cache error while deleting transaction', error: e);
      return Left(CacheFailure(message: e.message));
    } catch (e, stackTrace) {
      AppLogger.error('Unexpected error while deleting transaction',
          error: e, stackTrace: stackTrace);
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Map<String, double>>> getStatistics() async {
    try {
      final transactions = await localDataSource.getTransactions();

      double totalIncome = 0;
      double totalExpense = 0;

      for (var transaction in transactions) {
        if (transaction.type == TransactionType.income) {
          totalIncome += transaction.amount;
        } else {
          totalExpense += transaction.amount;
        }
      }

      return Right({
        'totalIncome': totalIncome,
        'totalExpense': totalExpense,
        'balance': totalIncome - totalExpense,
      });
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Map<String, double>>> getCategoryStatistics(
      bool isExpense) async {
    try {
      final transactions = await localDataSource.getTransactions();
      final filtered = transactions.where((t) => isExpense
          ? t.type == TransactionType.expense
          : t.type == TransactionType.income);

      final Map<String, double> categoryTotals = {};

      for (var transaction in filtered) {
        categoryTotals[transaction.category] =
            (categoryTotals[transaction.category] ?? 0) + transaction.amount;
      }

      return Right(categoryTotals);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }
}
