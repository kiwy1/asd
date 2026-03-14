// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WeatherResponseDto _$WeatherResponseDtoFromJson(Map<String, dynamic> json) =>
    WeatherResponseDto(
      current: CurrentDto.fromJson(json['current'] as Map<String, dynamic>),
      timezone: json['timezone'] as String?,
    );

CurrentDto _$CurrentDtoFromJson(Map<String, dynamic> json) => CurrentDto(
  temperature2m: (json['temperature_2m'] as num).toDouble(),
  weatherCode: (json['weather_code'] as num).toInt(),
);
