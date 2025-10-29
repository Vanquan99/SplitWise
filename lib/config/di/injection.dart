import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Core
import '../../core/network/dio_client.dart';

// Features - Personal
import '../../features/personal/data/datasources/transaction_local_datasource.dart';
import '../../features/personal/data/repositories/transaction_repository_impl.dart';
import '../../features/personal/domain/repositories/transaction_repository.dart';
import '../../features/personal/domain/usecases/add_transaction.dart';
import '../../features/personal/domain/usecases/delete_transaction.dart';
import '../../features/personal/domain/usecases/get_statistics.dart';
import '../../features/personal/domain/usecases/get_transactions.dart';
import '../../features/personal/presentation/providers/transaction_provider.dart';

// Features - Group
import '../../features/group/data/datasources/group_local_datasource.dart';
import '../../features/group/data/repositories/group_repository_impl.dart';
import '../../features/group/domain/repositories/group_repository.dart';
import '../../features/group/domain/usecases/add_group.dart';
import '../../features/group/domain/usecases/get_groups.dart';
import '../../features/group/domain/usecases/toggle_group_status.dart';
import '../../features/group/presentation/providers/group_provider.dart';

final sl = GetIt.instance;

Future<void> initializeDependencies() async {
  // External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  // Core
  sl.registerLazySingleton(() => DioClient());

  // ===== PERSONAL FEATURE =====
  // Data sources
  sl.registerLazySingleton<TransactionLocalDataSource>(
    () => TransactionLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // Repository
  sl.registerLazySingleton<TransactionRepository>(
    () => TransactionRepositoryImpl(localDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetTransactions(sl()));
  sl.registerLazySingleton(() => AddTransaction(sl()));
  sl.registerLazySingleton(() => DeleteTransaction(sl()));
  sl.registerLazySingleton(() => GetStatistics(sl()));

  // Provider
  sl.registerFactory(
    () => TransactionProvider(
      getTransactionsUseCase: sl(),
      addTransactionUseCase: sl(),
      deleteTransactionUseCase: sl(),
      getStatisticsUseCase: sl(),
    ),
  );

  // ===== GROUP FEATURE =====
  // Data sources
  sl.registerLazySingleton<GroupLocalDataSource>(
    () => GroupLocalDataSourceImpl(sharedPreferences: sl()),
  );

  // Repository
  sl.registerLazySingleton<GroupRepository>(
    () => GroupRepositoryImpl(localDataSource: sl()),
  );

  // Use cases
  sl.registerLazySingleton(() => GetGroups(sl()));
  sl.registerLazySingleton(() => AddGroup(sl()));
  sl.registerLazySingleton(() => ToggleGroupStatus(sl()));

  // Provider
  sl.registerFactory(
    () => GroupProvider(
      getGroupsUseCase: sl(),
      addGroupUseCase: sl(),
      toggleGroupStatusUseCase: sl(),
    ),
  );
}
