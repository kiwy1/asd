import 'package:json_annotation/json_annotation.dart';
import 'package:m123/features/weather/data/models/weather_data.dart';

part 'weather_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class WeatherResponseDto {
  const WeatherResponseDto({
    required this.current,
    this.timezone,
  });

  factory WeatherResponseDto.fromJson(Map<String, dynamic> json) =>
      _$WeatherResponseDtoFromJson(json);

  final CurrentDto current;
  final String? timezone;
}

@JsonSerializable(createToJson: false)
class CurrentDto {
  const CurrentDto({
    required this.temperature2m,
    required this.weatherCode,
  });

  factory CurrentDto.fromJson(Map<String, dynamic> json) =>
      _$CurrentDtoFromJson(json);

  @JsonKey(name: 'temperature_2m')
  final double temperature2m;
  @JsonKey(name: 'weather_code')
  final int weatherCode;
}

extension WeatherResponseDtoX on WeatherResponseDto {
  WeatherData toWeatherData({String? locationName}) => WeatherData(
        temperatureCelsius: current.temperature2m,
        weatherCode: current.weatherCode,
        locationName: locationName ?? timezone ?? '',
        updatedAt: DateTime.now(),
      );
}
