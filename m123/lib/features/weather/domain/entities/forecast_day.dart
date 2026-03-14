import 'package:equatable/equatable.dart';

class ForecastDay extends Equatable {
  const ForecastDay({
    required this.date,
    required this.tempMax,
    required this.tempMin,
    required this.weatherCode,
  });

  final DateTime date;
  final double tempMax;
  final double tempMin;
  final int weatherCode;

  @override
  List<Object?> get props => [date, tempMax, tempMin, weatherCode];
}
