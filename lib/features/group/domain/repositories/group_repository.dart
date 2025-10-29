import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/group.dart';

abstract class GroupRepository {
  Future<Either<Failure, List<Group>>> getGroups();

  Future<Either<Failure, List<Group>>> getActiveGroups();

  Future<Either<Failure, List<Group>>> getSettledGroups();

  Future<Either<Failure, Group>> addGroup(Group group);

  Future<Either<Failure, Group>> updateGroup(Group group);

  Future<Either<Failure, void>> deleteGroup(String id);

  Future<Either<Failure, Group>> toggleGroupStatus(String id);

  Future<Either<Failure, Map<String, double>>> calculateSplit(String groupId);
}
