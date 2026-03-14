import 'package:flutter_test/flutter_test.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/data/datasources/weather_cache_datasource.dart';
import 'package:m123/features/weather/data/models/forecast_response_dto.dart';
import 'package:m123/features/weather/data/models/weather_response_dto.dart';
import 'package:m123/features/weather/data/repositories/weather_repository_impl.dart';
import 'package:m123/features/weather/data/services/weather_service.dart';
import 'package:mocktail/mocktail.dart';

class MockWeatherService extends Mock implements WeatherService {}

void main() {
  late MockWeatherService mockService;
  late WeatherCacheDataSource cache;
  late WeatherRepositoryImpl repository;

  const lat = 50.45;
  const lon = 30.52;

  final weatherDto = WeatherResponseDto(
    current: const CurrentDto(temperature2m: 20.0, weatherCode: 0),
    timezone: 'Europe/Kyiv',
  );

  final forecastDto = ForecastResponseDto(
    daily: const DailyDto(
      time: ['2025-03-14', '2025-03-15'],
      temperature2mMax: [15.0, 16.0],
      temperature2mMin: [5.0, 6.0],
      weatherCode: [0, 1],
    ),
  );

  setUp(() {
    mockService = MockWeatherService();
    cache = WeatherCacheDataSourceImpl(ttl: const Duration(minutes: 10));
    repository = WeatherRepositoryImpl(remote: mockService, cache: cache);
  });

  group('API caching', () {
    test('second getWeather call uses cache and does not call service', () async {
      when(() => mockService.getCurrentWeather(lat: lat, lon: lon))
          .thenAnswer((_) async => Success(weatherDto));

      final first = await repository.getWeather(
        lat: lat,
        lon: lon,
        locationName: 'Kyiv',
      );
      expect(first, isA<Success>());

      final second = await repository.getWeather(
        lat: lat,
        lon: lon,
        locationName: 'Kyiv',
      );
      expect(second, isA<Success>());

      verify(() => mockService.getCurrentWeather(lat: lat, lon: lon))
          .called(1);
    });

    test('second getForecast call uses cache and does not call service',
        () async {
      when(() => mockService.getForecast(lat: lat, lon: lon, days: 7))
          .thenAnswer((_) async => Success(forecastDto));

      final first = await repository.getForecast(lat: lat, lon: lon);
      expect(first, isA<Success>());

      final second = await repository.getForecast(lat: lat, lon: lon);
      expect(second, isA<Success>());

      verify(() => mockService.getForecast(lat: lat, lon: lon, days: 7))
          .called(1);
    });
  });
}
