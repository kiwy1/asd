import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:m123/features/weather/data/datasources/weather_cache_datasource.dart';
import 'package:m123/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:m123/features/weather/data/services/weather_service.dart';
import 'package:m123/features/weather/domain/repositories/weather_repository.dart';
import 'package:m123/features/weather/domain/usecases/get_forecast.dart';
import 'package:m123/features/weather/domain/usecases/get_weather.dart';

final GetIt sl = GetIt.instance;

Future<void> configureDependencies(DependencyOverrides overrides) async {
  sl.registerLazySingleton<WeatherService>(
    () => WeatherService(overrides.dio),
  );

  sl.registerLazySingleton<WeatherCacheDataSource>(
    () => WeatherCacheDataSourceImpl(),
  );

  sl.registerLazySingleton<WeatherRepository>(
    () => WeatherRepositoryImpl(remote: sl<WeatherService>()),
  );

  sl.registerLazySingleton<GetWeather>(() => GetWeather(sl()));
  sl.registerLazySingleton<GetForecast>(() => GetForecast(sl()));
}

class DependencyOverrides {
  const DependencyOverrides({required this.dio});
  final Dio dio;
}
