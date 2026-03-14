import 'package:json_annotation/json_annotation.dart';

part 'forecast_response_dto.g.dart';

@JsonSerializable(createToJson: false)
class ForecastResponseDto {
  const ForecastResponseDto({
    required this.daily,
  });

  factory ForecastResponseDto.fromJson(Map<String, dynamic> json) =>
      _$ForecastResponseDtoFromJson(json);

  final DailyDto daily;
}

@JsonSerializable(createToJson: false)
class DailyDto {
  const DailyDto({
    required this.time,
    required this.temperature2mMax,
    required this.temperature2mMin,
    required this.weatherCode,
  });

  factory DailyDto.fromJson(Map<String, dynamic> json) =>
      _$DailyDtoFromJson(json);

  final List<String> time;
  @JsonKey(name: 'temperature_2m_max')
  final List<double> temperature2mMax;
  @JsonKey(name: 'temperature_2m_min')
  final List<double> temperature2mMin;
  @JsonKey(name: 'weather_code')
  final List<int> weatherCode;
}
