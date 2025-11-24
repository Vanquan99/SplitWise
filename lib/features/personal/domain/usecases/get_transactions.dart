import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/transaction.dart';
import '../repositories/transaction_repository.dart';

/// Use case for retrieving all transactions.
///
/// This use case fetches all personal transactions from the repository.
/// It handles both income and expense transactions.
///
/// Example:
/// ```dart
/// final result = await getTransactions(NoParams());
/// result.fold(
///   (failure) => print('Error: ${failure.message}'),
///   (transactions) => print('Found ${transactions.length} transactions'),
/// );
/// ```
class GetTransactions implements UseCase<List<Transaction>, NoParams> {
  final TransactionRepository repository;

  GetTransactions(this.repository);

  @override
  Future<Either<Failure, List<Transaction>>> call(NoParams params) async {
    return await repository.getTransactions();
  }
}
