import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:m123/core/error/failure.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/data/models/forecast_response_dto.dart';
import 'package:m123/features/weather/data/models/weather_response_dto.dart';
import 'package:m123/features/weather/data/services/weather_service.dart';

class MockDio extends Mock implements Dio {}

class MockResponse extends Mock implements Response<Map<String, dynamic>> {}

void main() {
  late MockDio mockDio;
  late WeatherService service;

  setUp(() {
    mockDio = MockDio();
    service = WeatherService(mockDio);
  });

  group('WeatherService.getCurrentWeather', () {
    test('returns Success with WeatherResponseDto on 200', () async {
      final responseData = {
        'current': {
          'temperature_2m': 15.5,
          'weather_code': 1,
        },
        'timezone': 'Europe/Kyiv',
      };
      final response = Response<Map<String, dynamic>>(
        requestOptions: RequestOptions(path: ''),
        data: responseData,
        statusCode: 200,
      );

      when(() => mockDio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => response);

      final result = await service.getCurrentWeather(lat: 50.45, lon: 30.52);

      expect(result, isA<Success<WeatherResponseDto>>());
      result.when(
        success: (dto) {
          expect(dto.current.temperature2m, 15.5);
          expect(dto.current.weatherCode, 1);
          expect(dto.timezone, 'Europe/Kyiv');
        },
        error: (_) => fail('Expected success'),
      );
    });

    test('returns Error on DioException (network)', () async {
      when(() => mockDio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenThrow(DioException(
        requestOptions: RequestOptions(path: ''),
        type: DioExceptionType.connectionError,
      ));

      final result = await service.getCurrentWeather(lat: 50.45, lon: 30.52);

      expect(result, isA<Error<WeatherResponseDto>>());
      result.when(
        success: (_) => fail('Expected error'),
        error: (f) => expect(f, isA<NetworkFailure>()),
      );
    });

    test('returns Error on null response data', () async {
      final response = Response<Map<String, dynamic>>(
        requestOptions: RequestOptions(path: ''),
        data: null,
        statusCode: 200,
      );

      when(() => mockDio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => response);

      final result = await service.getCurrentWeather(lat: 50.45, lon: 30.52);

      expect(result, isA<Error<WeatherResponseDto>>());
    });
  });

  group('WeatherService.getForecast', () {
    test('returns Success with ForecastResponseDto on 200', () async {
      final responseData = {
        'daily': {
          'time': ['2025-03-14', '2025-03-15'],
          'temperature_2m_max': [12.0, 14.0],
          'temperature_2m_min': [2.0, 4.0],
          'weather_code': [0, 1],
        },
      };
      final response = Response<Map<String, dynamic>>(
        requestOptions: RequestOptions(path: ''),
        data: responseData,
        statusCode: 200,
      );

      when(() => mockDio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenAnswer((_) async => response);

      final result =
          await service.getForecast(lat: 50.45, lon: 30.52, days: 7);

      expect(result, isA<Success<ForecastResponseDto>>());
      result.when(
        success: (dto) {
          expect(dto.daily.time.length, 2);
          expect(dto.daily.temperature2mMax, [12.0, 14.0]);
          expect(dto.daily.temperature2mMin, [2.0, 4.0]);
          expect(dto.daily.weatherCode, [0, 1]);
        },
        error: (_) => fail('Expected success'),
      );
    });

    test('returns Error on ServerFailure when status 500', () async {
      when(() => mockDio.get<Map<String, dynamic>>(
            any(),
            queryParameters: any(named: 'queryParameters'),
          )).thenThrow(DioException(
        requestOptions: RequestOptions(path: ''),
        response: Response(
          requestOptions: RequestOptions(path: ''),
          statusCode: 500,
        ),
      ));

      final result = await service.getForecast(lat: 50.45, lon: 30.52);

      expect(result, isA<Error<ForecastResponseDto>>());
      result.when(
        success: (_) => fail('Expected error'),
        error: (f) => expect(f, isA<ServerFailure>()),
      );
    });
  });
}
