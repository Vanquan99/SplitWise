import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/group.dart';
import '../repositories/group_repository.dart';

class ToggleGroupStatus implements UseCase<Group, ToggleGroupStatusParams> {
  final GroupRepository repository;

  ToggleGroupStatus(this.repository);

  @override
  Future<Either<Failure, Group>> call(ToggleGroupStatusParams params) async {
    return await repository.toggleGroupStatus(params.id);
  }
}

class ToggleGroupStatusParams {
  final String id;

  ToggleGroupStatusParams({required this.id});
}
