import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../network/dio_client.dart';
import '../storage/secure_storage_service.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/domain/usecases/get_saved_user_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/home/data/datasources/task_remote_data_source.dart';
import '../../features/home/data/datasources/task_local_data_source.dart';
import '../../features/home/data/repositories/task_repository_impl.dart';
import '../../features/home/domain/repositories/task_repository.dart';
import '../../features/home/domain/usecases/get_tasks_usecase.dart';
import '../../features/home/domain/usecases/create_task_usecase.dart';
import '../../features/home/domain/usecases/update_task_usecase.dart';
import '../../features/home/domain/usecases/delete_task_usecase.dart';

final sl = GetIt.instance;

Future<void> configureDependencies() async {
  sl
    ..registerLazySingleton<Dio>(() => createDioClient())
    ..registerLazySingleton<SecureStorageService>(() => SecureStorageService())
    ..registerLazySingleton<AuthRemoteDataSource>(
      () => AuthRemoteDataSourceImpl(
        dio: sl<Dio>(),
        secureStorageService: sl<SecureStorageService>(),
      ),
    )
    ..registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(remoteDataSource: sl<AuthRemoteDataSource>()),
    )
    ..registerLazySingleton<LoginUseCase>(
      () => LoginUseCase(repository: sl<AuthRepository>()),
    )
    ..registerLazySingleton<RegisterUseCase>(
      () => RegisterUseCase(repository: sl<AuthRepository>()),
    )
    ..registerLazySingleton<GetSavedUserUseCase>(
      () => GetSavedUserUseCase(repository: sl<AuthRepository>()),
    )
    ..registerLazySingleton<LogoutUseCase>(
      () => LogoutUseCase(repository: sl<AuthRepository>()),
    )
    ..registerLazySingleton<TaskRemoteDataSource>(
      () => TaskRemoteDataSourceImpl(dio: sl<Dio>()),
    )
    ..registerLazySingleton<TaskLocalDataSource>(
      TaskLocalDataSourceImpl.new,
    )
    ..registerLazySingleton<TaskRepository>(
      () => TaskRepositoryImpl(
        remoteDataSource: sl<TaskRemoteDataSource>(),
        localDataSource: sl<TaskLocalDataSource>(),
      ),
    )
    ..registerLazySingleton<GetTasksUseCase>(
      () => GetTasksUseCase(repository: sl<TaskRepository>()),
    )
    ..registerLazySingleton<CreateTaskUseCase>(
      () => CreateTaskUseCase(repository: sl<TaskRepository>()),
    )
    ..registerLazySingleton<UpdateTaskUseCase>(
      () => UpdateTaskUseCase(repository: sl<TaskRepository>()),
    )
    ..registerLazySingleton<DeleteTaskUseCase>(
      () => DeleteTaskUseCase(repository: sl<TaskRepository>()),
    );
}

