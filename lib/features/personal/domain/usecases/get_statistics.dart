import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/transaction_repository.dart';

class GetStatistics implements UseCase<Map<String, double>, NoParams> {
  final TransactionRepository repository;

  GetStatistics(this.repository);

  @override
  Future<Either<Failure, Map<String, double>>> call(NoParams params) async {
    return await repository.getStatistics();
  }
}
