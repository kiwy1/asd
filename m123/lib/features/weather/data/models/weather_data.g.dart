// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$WeatherDataImpl _$$WeatherDataImplFromJson(Map<String, dynamic> json) =>
    _$WeatherDataImpl(
      temperatureCelsius: (json['temperatureCelsius'] as num).toDouble(),
      weatherCode: (json['weatherCode'] as num).toInt(),
      locationName: json['locationName'] as String?,
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$$WeatherDataImplToJson(_$WeatherDataImpl instance) =>
    <String, dynamic>{
      'temperatureCelsius': instance.temperatureCelsius,
      'weatherCode': instance.weatherCode,
      'locationName': instance.locationName,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
