import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';
import 'package:m123/features/weather/domain/repositories/weather_repository.dart';

class GetForecast {
  GetForecast(this._repository);

  final WeatherRepository _repository;

  Future<Result<List<ForecastDay>>> call({
    required double lat,
    required double lon,
    int days = 7,
  }) =>
      _repository.getForecast(lat: lat, lon: lon, days: days);
}
