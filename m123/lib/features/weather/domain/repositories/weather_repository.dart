import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';
import 'package:m123/features/weather/domain/entities/weather.dart';

abstract class WeatherRepository {
  Future<Result<Weather>> getWeather({
    required double lat,
    required double lon,
    String? locationName,
  });

  Future<Result<List<ForecastDay>>> getForecast({
    required double lat,
    required double lon,
    int days = 7,
  });
}
