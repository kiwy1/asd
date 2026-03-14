import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/domain/entities/weather.dart';
import 'package:m123/features/weather/domain/repositories/weather_repository.dart';

class GetWeather {
  GetWeather(this._repository);

  final WeatherRepository _repository;

  Future<Result<Weather>> call({
    required double lat,
    required double lon,
    String? locationName,
  }) =>
      _repository.getWeather(lat: lat, lon: lon, locationName: locationName);
}
