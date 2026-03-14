import 'package:m123/features/weather/data/models/forecast_response_dto.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';

class ForecastMapper {
  List<ForecastDay> toDomain(ForecastResponseDto dto) {
    final daily = dto.daily;
    final length = daily.time.length;
    final result = <ForecastDay>[];

    for (var i = 0; i < length; i++) {
      final date = DateTime.tryParse(daily.time[i]);
      if (date == null) continue;

      final tempMax = i < daily.temperature2mMax.length
          ? daily.temperature2mMax[i]
          : 0.0;
      final tempMin = i < daily.temperature2mMin.length
          ? daily.temperature2mMin[i]
          : 0.0;
      final weatherCode =
          i < daily.weatherCode.length ? daily.weatherCode[i] : 0;

      result.add(
        ForecastDay(
          date: date,
          tempMax: tempMax,
          tempMin: tempMin,
          weatherCode: weatherCode,
        ),
      );
    }

    return result;
  }
}
