import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:split_wise/core/error/failures.dart';
import 'package:split_wise/core/usecases/usecase.dart';
import 'package:split_wise/features/personal/domain/entities/transaction.dart';
import 'package:split_wise/features/personal/domain/repositories/transaction_repository.dart';
import 'package:split_wise/features/personal/domain/usecases/get_transactions.dart';

class MockTransactionRepository implements TransactionRepository {
  @override
  Future<Either<Failure, List<Transaction>>> getTransactions() async {
    return Right([
      Transaction(
        id: '1',
        type: TransactionType.income,
        amount: 1000,
        category: 'salary',
        note: 'Test income',
        date: DateTime.now(),
        createdAt: DateTime.now(),
      ),
      Transaction(
        id: '2',
        type: TransactionType.expense,
        amount: 500,
        category: 'food',
        note: 'Test expense',
        date: DateTime.now(),
        createdAt: DateTime.now(),
      ),
    ]);
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactionsByDateRange(
      DateTime startDate, DateTime endDate) async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, Transaction>> addTransaction(
      Transaction transaction) async {
    return Right(transaction);
  }

  @override
  Future<Either<Failure, void>> deleteTransaction(String id) async {
    return const Right(null);
  }

  @override
  Future<Either<Failure, Map<String, double>>> getStatistics() async {
    return const Right({
      'totalIncome': 1000.0,
      'totalExpense': 500.0,
      'balance': 500.0,
    });
  }

  @override
  Future<Either<Failure, Map<String, double>>> getCategoryStatistics(
      bool isExpense) async {
    return const Right({
      'food': 500.0,
      'transport': 200.0,
    });
  }
}

class MockTransactionRepositoryWithError implements TransactionRepository {
  @override
  Future<Either<Failure, List<Transaction>>> getTransactions() async {
    return const Left(CacheFailure(message: 'Cache error'));
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactionsByDateRange(
      DateTime startDate, DateTime endDate) async {
    return const Left(CacheFailure(message: 'Cache error'));
  }

  @override
  Future<Either<Failure, Transaction>> addTransaction(
      Transaction transaction) async {
    return const Left(CacheFailure(message: 'Cache error'));
  }

  @override
  Future<Either<Failure, void>> deleteTransaction(String id) async {
    return const Left(CacheFailure(message: 'Cache error'));
  }

  @override
  Future<Either<Failure, Map<String, double>>> getStatistics() async {
    return const Left(CacheFailure(message: 'Cache error'));
  }

  @override
  Future<Either<Failure, Map<String, double>>> getCategoryStatistics(
      bool isExpense) async {
    return const Left(CacheFailure(message: 'Cache error'));
  }
}

void main() {
  late GetTransactions usecase;
  late MockTransactionRepository mockRepository;

  setUp(() {
    mockRepository = MockTransactionRepository();
    usecase = GetTransactions(mockRepository);
  });

  group('GetTransactions', () {
    test('should return list of transactions from repository', () async {
      // Act
      final result = await usecase(const NoParams());

      // Assert
      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not return failure'),
        (transactions) {
          expect(transactions, isA<List<Transaction>>());
          expect(transactions.length, 2);
          expect(transactions[0].id, '1');
          expect(transactions[0].type, TransactionType.income);
          expect(transactions[0].amount, 1000);
          expect(transactions[1].id, '2');
          expect(transactions[1].type, TransactionType.expense);
          expect(transactions[1].amount, 500);
        },
      );
    });

    test('should return CacheFailure when repository fails', () async {
      // Arrange
      final errorRepository = MockTransactionRepositoryWithError();
      final errorUsecase = GetTransactions(errorRepository);

      // Act
      final result = await errorUsecase(const NoParams());

      // Assert
      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<CacheFailure>());
          expect(failure.message, 'Cache error');
        },
        (transactions) => fail('Should not return success'),
      );
    });
  });
}
