import 'package:flutter/foundation.dart';
import '../../domain/entities/group.dart';
import '../../domain/usecases/add_group.dart';
import '../../domain/usecases/get_groups.dart';
import '../../domain/usecases/toggle_group_status.dart';
import '../../../../core/usecases/usecase.dart';

class GroupProvider extends ChangeNotifier {
  final GetGroups getGroupsUseCase;
  final AddGroup addGroupUseCase;
  final ToggleGroupStatus toggleGroupStatusUseCase;

  GroupProvider({
    required this.getGroupsUseCase,
    required this.addGroupUseCase,
    required this.toggleGroupStatusUseCase,
  });

  List<Group> _groups = [];
  bool _isLoading = false;
  String? _error;

  List<Group> get groups => _groups;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<Group> get activeGroups => _groups.where((g) => !g.isSettled).toList();

  List<Group> get settledGroups => _groups.where((g) => g.isSettled).toList();

  Future<void> loadGroups() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final result = await getGroupsUseCase(const NoParams());
    result.fold(
      (failure) {
        _error = failure.message;
        _isLoading = false;
        notifyListeners();
      },
      (groups) {
        _groups = groups;
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  Future<bool> addGroup(Group group) async {
    _isLoading = true;
    notifyListeners();

    final result = await addGroupUseCase(
      AddGroupParams(group: group),
    );

    return result.fold(
      (failure) {
        _error = failure.message;
        _isLoading = false;
        notifyListeners();
        return false;
      },
      (group) {
        _isLoading = false;
        loadGroups(); // Reload all data
        return true;
      },
    );
  }

  Future<bool> toggleGroupStatus(String id) async {
    _isLoading = true;
    notifyListeners();

    final result = await toggleGroupStatusUseCase(
      ToggleGroupStatusParams(id: id),
    );

    return result.fold(
      (failure) {
        _error = failure.message;
        _isLoading = false;
        notifyListeners();
        return false;
      },
      (_) {
        _isLoading = false;
        loadGroups(); // Reload all data
        return true;
      },
    );
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}
