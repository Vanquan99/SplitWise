import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/group.dart';
import '../../domain/repositories/group_repository.dart';
import '../datasources/group_local_datasource.dart';
import '../models/group_model.dart';

class GroupRepositoryImpl implements GroupRepository {
  final GroupLocalDataSource localDataSource;

  GroupRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<Group>>> getGroups() async {
    try {
      final groups = await localDataSource.getGroups();
      return Right(groups);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Group>>> getActiveGroups() async {
    try {
      final groups = await localDataSource.getGroups();
      final active = groups.where((g) => !g.isSettled).toList();
      return Right(active);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, List<Group>>> getSettledGroups() async {
    try {
      final groups = await localDataSource.getGroups();
      final settled = groups.where((g) => g.isSettled).toList();
      return Right(settled);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Group>> addGroup(Group group) async {
    try {
      final model = GroupModel.fromEntity(group);
      final result = await localDataSource.addGroup(model);
      return Right(result);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Group>> updateGroup(Group group) async {
    try {
      final model = GroupModel.fromEntity(group);
      final result = await localDataSource.updateGroup(model);
      return Right(result);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, void>> deleteGroup(String id) async {
    try {
      await localDataSource.deleteGroup(id);
      return const Right(null);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Group>> toggleGroupStatus(String id) async {
    try {
      final groups = await localDataSource.getGroups();
      final group = groups.firstWhere((g) => g.id == id);

      final updatedGroup = Group(
        id: group.id,
        name: group.name,
        totalAmount: group.totalAmount,
        members: group.members,
        isSettled: !group.isSettled,
        createdAt: group.createdAt,
      );

      final model = GroupModel.fromEntity(updatedGroup);
      final result = await localDataSource.updateGroup(model);
      return Right(result);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Either<Failure, Map<String, double>>> calculateSplit(
      String groupId) async {
    try {
      final groups = await localDataSource.getGroups();
      final group = groups.firstWhere((g) => g.id == groupId);

      final sharePerPerson = group.sharePerPerson;
      final Map<String, double> splits = {};

      for (var member in group.members) {
        splits[member.name] = sharePerPerson;
      }

      return Right(splits);
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(CacheFailure(message: 'Unexpected error: ${e.toString()}'));
    }
  }
}
