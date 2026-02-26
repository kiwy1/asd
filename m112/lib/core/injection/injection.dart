import 'package:get_it/get_it.dart';
import '../../features/files/data/datasources/file_api.dart';
import '../../features/files/data/datasources/local_storage.dart';
import '../../features/files/data/repositories/file_repository_impl.dart';
import '../../features/files/domain/repositories/file_repository.dart';
import '../../features/files/domain/usecases/download_file.dart';
import '../../features/files/domain/usecases/get_files.dart';
import '../../features/files/domain/usecases/manage_file.dart';
import '../../features/files/domain/usecases/upload_file.dart';

final sl = GetIt.instance;

Future<void> setupInjection() async {
  sl.registerLazySingleton<FileApi>(FileApi.new);
  sl.registerLazySingleton<LocalStorage>(() => LocalStorage());
  sl.registerLazySingleton<FileRepository>(
    () => FileRepositoryImpl(api: sl(), storage: sl()),
  );

  sl.registerLazySingleton<UploadFileUseCase>(
    () => UploadFileUseCase(sl()),
  );
  sl.registerLazySingleton<DownloadFileUseCase>(
    () => DownloadFileUseCase(sl()),
  );
  sl.registerLazySingleton<GetFilesUseCase>(
    () => GetFilesUseCase(sl()),
  );
  sl.registerLazySingleton<ManageFileUseCase>(
    () => ManageFileUseCase(sl()),
  );
}
