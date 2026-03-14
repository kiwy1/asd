import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/data/datasources/weather_cache_datasource.dart';
import 'package:m123/features/weather/data/mappers/forecast_mapper.dart';
import 'package:m123/features/weather/data/models/weather_response_dto.dart';
import 'package:m123/features/weather/data/services/weather_service.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';
import 'package:m123/features/weather/domain/entities/weather.dart';
import 'package:m123/features/weather/domain/repositories/weather_repository.dart';

class WeatherRepositoryImpl implements WeatherRepository {
  WeatherRepositoryImpl({
    required WeatherService remote,
    WeatherCacheDataSource? cache,
    ForecastMapper? mapper,
  })  : _remote = remote,
        _cache = cache ?? WeatherCacheDataSourceImpl(),
        _mapper = mapper ?? ForecastMapper();

  final WeatherService _remote;
  final WeatherCacheDataSource _cache;
  final ForecastMapper _mapper;

  @override
  Future<Result<Weather>> getWeather({
    required double lat,
    required double lon,
    String? locationName,
  }) async {
    final cached = await _cache.getCachedWeather(lat: lat, lon: lon);
    return cached.when(
      success: (dto) {
        if (dto != null) {
          return Future<Result<Weather>>.value(
            Success(dto.toWeatherData(locationName: locationName).toEntity()),
          );
        }
        return _fetchAndCacheWeather(
          lat: lat,
          lon: lon,
          locationName: locationName,
        );
      },
      error: (_) => _fetchAndCacheWeather(
        lat: lat,
        lon: lon,
        locationName: locationName,
      ),
    );
  }

  Future<Result<Weather>> _fetchAndCacheWeather({
    required double lat,
    required double lon,
    String? locationName,
  }) async {
    final result = await _remote.getCurrentWeather(lat: lat, lon: lon);
    return result.when(
      success: (dto) async {
        await _cache.cacheWeather(lat: lat, lon: lon, dto: dto);
        return Success(dto.toWeatherData(locationName: locationName).toEntity());
      },
      error: (f) => Error(f),
    );
  }

  @override
  Future<Result<List<ForecastDay>>> getForecast({
    required double lat,
    required double lon,
    int days = 7,
  }) async {
    final cached =
        await _cache.getCachedForecast(lat: lat, lon: lon, days: days);
    return cached.when(
      success: (dto) {
        if (dto != null) {
          return Future<Result<List<ForecastDay>>>.value(
            Success(_mapper.toDomain(dto)),
          );
        }
        return _fetchAndCacheForecast(lat: lat, lon: lon, days: days);
      },
      error: (_) =>
          _fetchAndCacheForecast(lat: lat, lon: lon, days: days),
    );
  }

  Future<Result<List<ForecastDay>>> _fetchAndCacheForecast({
    required double lat,
    required double lon,
    int days = 7,
  }) async {
    final result = await _remote.getForecast(lat: lat, lon: lon, days: days);
    return result.when(
      success: (dto) async {
        await _cache.cacheForecast(lat: lat, lon: lon, dto: dto, days: days);
        return Success(_mapper.toDomain(dto));
      },
      error: (f) => Error(f),
    );
  }
}
