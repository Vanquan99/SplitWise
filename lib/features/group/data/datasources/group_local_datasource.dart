import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/error/exceptions.dart';
import '../models/group_model.dart';

abstract class GroupLocalDataSource {
  Future<List<GroupModel>> getGroups();
  Future<void> cacheGroups(List<GroupModel> groups);
  Future<GroupModel> addGroup(GroupModel group);
  Future<GroupModel> updateGroup(GroupModel group);
  Future<void> deleteGroup(String id);
}

class GroupLocalDataSourceImpl implements GroupLocalDataSource {
  final SharedPreferences sharedPreferences;
  static const cachedGroups = 'CACHED_GROUPS';

  GroupLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<List<GroupModel>> getGroups() async {
    try {
      final jsonString = sharedPreferences.getString(cachedGroups);
      if (jsonString != null) {
        final List<dynamic> jsonList = json.decode(jsonString);
        return jsonList
            .map((json) => GroupModel.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      return [];
    } catch (e) {
      throw CacheException(message: 'Failed to get groups: ${e.toString()}');
    }
  }

  @override
  Future<void> cacheGroups(List<GroupModel> groups) async {
    try {
      final jsonList = groups.map((g) => g.toJson()).toList();
      final jsonString = json.encode(jsonList);
      await sharedPreferences.setString(cachedGroups, jsonString);
    } catch (e) {
      throw CacheException(message: 'Failed to cache groups: ${e.toString()}');
    }
  }

  @override
  Future<GroupModel> addGroup(GroupModel group) async {
    try {
      final groups = await getGroups();
      groups.add(group);
      await cacheGroups(groups);
      return group;
    } catch (e) {
      throw CacheException(message: 'Failed to add group: ${e.toString()}');
    }
  }

  @override
  Future<GroupModel> updateGroup(GroupModel group) async {
    try {
      final groups = await getGroups();
      final index = groups.indexWhere((g) => g.id == group.id);
      if (index != -1) {
        groups[index] = group;
        await cacheGroups(groups);
        return group;
      }
      throw CacheException(message: 'Group not found');
    } catch (e) {
      throw CacheException(message: 'Failed to update group: ${e.toString()}');
    }
  }

  @override
  Future<void> deleteGroup(String id) async {
    try {
      final groups = await getGroups();
      groups.removeWhere((g) => g.id == id);
      await cacheGroups(groups);
    } catch (e) {
      throw CacheException(message: 'Failed to delete group: ${e.toString()}');
    }
  }
}
