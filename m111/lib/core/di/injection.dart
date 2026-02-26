import 'package:get_it/get_it.dart';
import 'package:m111/core/network/dio_client.dart';
import 'package:m111/features/products/data/data_sources/products_api_service.dart';
import 'package:m111/features/products/data/repositories/products_repository_impl.dart';
import 'package:m111/features/products/domain/repositories/products_repository.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<DioClient>(DioClient.new);
  sl.registerLazySingleton<ProductsApiService>(
    () => ProductsApiService(sl<DioClient>().dio),
  );
  sl.registerLazySingleton<ProductsRepository>(
    () => ProductsRepositoryImpl(sl<ProductsApiService>()),
  );
}
