import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:m123/core/di/injection.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';
import 'package:m123/features/weather/domain/usecases/get_forecast.dart';

const _defaultLat = 50.4501;
const _defaultLon = 30.5234;
const _forecastDays = 7;

final forecastProvider =
    FutureProvider.autoDispose<Result<List<ForecastDay>>>((ref) async {
  final getForecast = sl<GetForecast>();
  return getForecast.call(
    lat: _defaultLat,
    lon: _defaultLon,
    days: _forecastDays,
  );
});
