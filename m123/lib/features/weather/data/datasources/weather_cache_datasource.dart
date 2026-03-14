import 'package:m123/core/error/failure.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/data/models/forecast_response_dto.dart';
import 'package:m123/features/weather/data/models/weather_response_dto.dart';

abstract class WeatherCacheDataSource {
  Future<Result<WeatherResponseDto?>> getCachedWeather({
    required double lat,
    required double lon,
  });

  Future<void> cacheWeather({
    required double lat,
    required double lon,
    required WeatherResponseDto dto,
  });

  Future<Result<ForecastResponseDto?>> getCachedForecast({
    required double lat,
    required double lon,
    int days = 7,
  });

  Future<void> cacheForecast({
    required double lat,
    required double lon,
    required ForecastResponseDto dto,
    int days = 7,
  });
}

class WeatherCacheDataSourceImpl implements WeatherCacheDataSource {
  WeatherCacheDataSourceImpl({Duration ttl = const Duration(minutes: 10)})
      : _ttl = ttl;

  final Duration _ttl;

  final Map<String, _CacheEntry<WeatherResponseDto>> _weatherCache = {};
  final Map<String, _CacheEntry<ForecastResponseDto>> _forecastCache = {};

  static String _weatherKey(double lat, double lon) =>
      'weather_${lat.toStringAsFixed(4)}_${lon.toStringAsFixed(4)}';

  static String _forecastKey(double lat, double lon, int days) =>
      'forecast_${lat.toStringAsFixed(4)}_${lon.toStringAsFixed(4)}_$days';

  @override
  Future<Result<WeatherResponseDto?>> getCachedWeather({
    required double lat,
    required double lon,
  }) async {
    try {
      final key = _weatherKey(lat, lon);
      final entry = _weatherCache[key];
      if (entry == null || entry.isExpired) {
        _weatherCache.remove(key);
        return const Success(null);
      }
      return Success(entry.data);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<void> cacheWeather({
    required double lat,
    required double lon,
    required WeatherResponseDto dto,
  }) async {
    _weatherCache[_weatherKey(lat, lon)] =
        _CacheEntry(dto, DateTime.now().add(_ttl));
  }

  @override
  Future<Result<ForecastResponseDto?>> getCachedForecast({
    required double lat,
    required double lon,
    int days = 7,
  }) async {
    try {
      final key = _forecastKey(lat, lon, days);
      final entry = _forecastCache[key];
      if (entry == null || entry.isExpired) {
        _forecastCache.remove(key);
        return const Success(null);
      }
      return Success(entry.data);
    } catch (e) {
      return Error(CacheFailure(message: e.toString()));
    }
  }

  @override
  Future<void> cacheForecast({
    required double lat,
    required double lon,
    required ForecastResponseDto dto,
    int days = 7,
  }) async {
    _forecastCache[_forecastKey(lat, lon, days)] =
        _CacheEntry(dto, DateTime.now().add(_ttl));
  }
}

class _CacheEntry<T> {
  _CacheEntry(this.data, this.expiresAt);

  final T data;
  final DateTime expiresAt;

  bool get isExpired => DateTime.now().isAfter(expiresAt);
}
