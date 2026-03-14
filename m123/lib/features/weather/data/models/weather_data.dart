import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:m123/features/weather/domain/entities/weather.dart';

part 'weather_data.freezed.dart';
part 'weather_data.g.dart';

@freezed
class WeatherData with _$WeatherData {
  const WeatherData._();

  const factory WeatherData({
    required double temperatureCelsius,
    required int weatherCode,
    String? locationName,
    DateTime? updatedAt,
  }) = _WeatherData;

  factory WeatherData.fromJson(Map<String, dynamic> json) =>
      _$WeatherDataFromJson(json);

  Weather toEntity() => Weather(
        temperatureCelsius: temperatureCelsius,
        weatherCode: weatherCode,
        locationName: locationName ?? '',
        updatedAt: updatedAt,
      );
}
