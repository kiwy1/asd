import 'package:equatable/equatable.dart';

class Weather extends Equatable {
  const Weather({
    required this.temperatureCelsius,
    required this.weatherCode,
    required this.locationName,
    this.updatedAt,
  });

  final double temperatureCelsius;
  final int weatherCode;
  final String locationName;
  final DateTime? updatedAt;

  @override
  List<Object?> get props => [temperatureCelsius, weatherCode, locationName, updatedAt];
}
