import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/group.dart';
import '../repositories/group_repository.dart';

class AddGroup implements UseCase<Group, AddGroupParams> {
  final GroupRepository repository;

  AddGroup(this.repository);

  @override
  Future<Either<Failure, Group>> call(AddGroupParams params) async {
    return await repository.addGroup(params.group);
  }
}

class AddGroupParams {
  final Group group;

  AddGroupParams({required this.group});
}
