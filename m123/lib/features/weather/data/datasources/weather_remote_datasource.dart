import 'package:dio/dio.dart';
import 'package:m123/core/error/failure.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/data/models/forecast_response_dto.dart';
import 'package:m123/features/weather/data/models/weather_response_dto.dart';

abstract class WeatherRemoteDataSource {
  Future<Result<WeatherResponseDto>> fetchCurrentWeather({
    required double lat,
    required double lon,
  });

  Future<Result<ForecastResponseDto>> fetchForecast({
    required double lat,
    required double lon,
    int days = 7,
  });
}

class WeatherRemoteDataSourceImpl implements WeatherRemoteDataSource {
  WeatherRemoteDataSourceImpl(this._dio);

  final Dio _dio;
  static const _baseUrl = 'https://api.open-meteo.com/v1';

  @override
  Future<Result<WeatherResponseDto>> fetchCurrentWeather({
    required double lat,
    required double lon,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_baseUrl/forecast',
        queryParameters: {
          'latitude': lat,
          'longitude': lon,
          'current': 'temperature_2m,weather_code',
          'timezone': 'auto',
        },
      );

      if (response.data == null) {
        return const Error(UnknownFailure(message: 'Empty response'));
      }

      final dto = WeatherResponseDto.fromJson(response.data!);
      return Success(dto);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        return Error(NetworkFailure(message: e.message));
      }
      return Error(
        ServerFailure(message: e.message, code: e.response?.statusCode?.toString()),
      );
    } catch (e, stack) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<ForecastResponseDto>> fetchForecast({
    required double lat,
    required double lon,
    int days = 7,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '$_baseUrl/forecast',
        queryParameters: {
          'latitude': lat,
          'longitude': lon,
          'daily': 'temperature_2m_max,temperature_2m_min,weather_code',
          'timezone': 'auto',
          'forecast_days': days,
        },
      );

      if (response.data == null) {
        return const Error(UnknownFailure(message: 'Empty response'));
      }

      final dto = ForecastResponseDto.fromJson(response.data!);
      return Success(dto);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.connectionError) {
        return Error(NetworkFailure(message: e.message));
      }
      return Error(
        ServerFailure(
          message: e.message,
          code: e.response?.statusCode?.toString(),
        ),
      );
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }
}
