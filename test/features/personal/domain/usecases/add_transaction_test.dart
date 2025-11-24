import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:split_wise/core/error/failures.dart';
import 'package:split_wise/features/personal/domain/entities/transaction.dart';
import 'package:split_wise/features/personal/domain/repositories/transaction_repository.dart';
import 'package:split_wise/features/personal/domain/usecases/add_transaction.dart';

class MockTransactionRepository implements TransactionRepository {
  @override
  Future<Either<Failure, Transaction>> addTransaction(
      Transaction transaction) async {
    return Right(transaction);
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions() async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactionsByDateRange(
      DateTime startDate, DateTime endDate) async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, void>> deleteTransaction(String id) async {
    return const Right(null);
  }

  @override
  Future<Either<Failure, Map<String, double>>> getStatistics() async {
    return const Right({});
  }

  @override
  Future<Either<Failure, Map<String, double>>> getCategoryStatistics(
      bool isExpense) async {
    return const Right({});
  }
}

class MockTransactionRepositoryWithError implements TransactionRepository {
  @override
  Future<Either<Failure, Transaction>> addTransaction(
      Transaction transaction) async {
    return const Left(CacheFailure(message: 'Failed to save'));
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactions() async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, List<Transaction>>> getTransactionsByDateRange(
      DateTime startDate, DateTime endDate) async {
    return const Right([]);
  }

  @override
  Future<Either<Failure, void>> deleteTransaction(String id) async {
    return const Right(null);
  }

  @override
  Future<Either<Failure, Map<String, double>>> getStatistics() async {
    return const Right({});
  }

  @override
  Future<Either<Failure, Map<String, double>>> getCategoryStatistics(
      bool isExpense) async {
    return const Right({});
  }
}

void main() {
  late AddTransaction usecase;
  late MockTransactionRepository mockRepository;

  setUp(() {
    mockRepository = MockTransactionRepository();
    usecase = AddTransaction(mockRepository);
  });

  group('AddTransaction', () {
    final testTransaction = Transaction(
      id: '1',
      type: TransactionType.expense,
      amount: 100,
      category: 'food',
      note: 'Lunch',
      date: DateTime(2024, 1, 1),
      createdAt: DateTime(2024, 1, 1),
    );

    test('should add transaction successfully', () async {
      // Act
      final result = await usecase(
        AddTransactionParams(transaction: testTransaction),
      );

      // Assert
      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not return failure'),
        (transaction) {
          expect(transaction, equals(testTransaction));
          expect(transaction.id, '1');
          expect(transaction.amount, 100);
          expect(transaction.category, 'food');
        },
      );
    });

    test('should return CacheFailure when repository fails', () async {
      // Arrange
      final errorRepository = MockTransactionRepositoryWithError();
      final errorUsecase = AddTransaction(errorRepository);

      // Act
      final result = await errorUsecase(
        AddTransactionParams(transaction: testTransaction),
      );

      // Assert
      expect(result, isA<Left>());
      result.fold(
        (failure) {
          expect(failure, isA<CacheFailure>());
          expect(failure.message, 'Failed to save');
        },
        (transaction) => fail('Should not return success'),
      );
    });

    test('should handle transaction with empty note', () async {
      // Arrange
      final transactionWithoutNote = Transaction(
        id: '2',
        type: TransactionType.income,
        amount: 500,
        category: 'salary',
        note: '',
        date: DateTime(2024, 1, 1),
        createdAt: DateTime(2024, 1, 1),
      );

      // Act
      final result = await usecase(
        AddTransactionParams(transaction: transactionWithoutNote),
      );

      // Assert
      expect(result, isA<Right>());
      result.fold(
        (failure) => fail('Should not return failure'),
        (transaction) {
          expect(transaction.note, '');
        },
      );
    });
  });
}
