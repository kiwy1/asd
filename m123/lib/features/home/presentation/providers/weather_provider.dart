import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';
import 'package:m123/core/di/injection.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/domain/entities/weather.dart';
import 'package:m123/features/weather/domain/usecases/get_weather.dart';

const _defaultLat = 50.4501;
const _defaultLon = 30.5234;
const _defaultLocationName = 'Kyiv';

final weatherProvider = FutureProvider.autoDispose<Result<Weather>>((ref) async {
  final getWeather = sl<GetWeather>();
  return getWeather.call(
    lat: _defaultLat,
    lon: _defaultLon,
    locationName: _defaultLocationName,
  );
});
