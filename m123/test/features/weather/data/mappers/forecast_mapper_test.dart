import 'package:flutter_test/flutter_test.dart';
import 'package:m123/features/weather/data/mappers/forecast_mapper.dart';
import 'package:m123/features/weather/data/models/forecast_response_dto.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';

void main() {
  late ForecastMapper mapper;

  setUp(() {
    mapper = ForecastMapper();
  });

  group('ForecastMapper.toDomain', () {
    test('maps DTO to list of ForecastDay', () {
      const dto = ForecastResponseDto(
        daily: DailyDto(
          time: ['2025-03-14', '2025-03-15', '2025-03-16'],
          temperature2mMax: [10.0, 12.0, 8.0],
          temperature2mMin: [0.0, 2.0, -1.0],
          weatherCode: [0, 1, 2],
        ),
      );

      final result = mapper.toDomain(dto);

      expect(result.length, 3);
      expect(result[0].date, DateTime(2025, 3, 14));
      expect(result[0].tempMax, 10.0);
      expect(result[0].tempMin, 0.0);
      expect(result[0].weatherCode, 0);

      expect(result[1].date, DateTime(2025, 3, 15));
      expect(result[1].tempMax, 12.0);
      expect(result[1].tempMin, 2.0);
      expect(result[1].weatherCode, 1);

      expect(result[2].date, DateTime(2025, 3, 16));
      expect(result[2].tempMax, 8.0);
      expect(result[2].tempMin, -1.0);
      expect(result[2].weatherCode, 2);
    });

    test('skips invalid date strings', () {
      const dto = ForecastResponseDto(
        daily: DailyDto(
          time: ['invalid', '2025-03-15'],
          temperature2mMax: [10.0, 12.0],
          temperature2mMin: [0.0, 2.0],
          weatherCode: [0, 1],
        ),
      );

      final result = mapper.toDomain(dto);

      expect(result.length, 1);
      expect(result[0].date, DateTime(2025, 3, 15));
    });

    test('returns empty list when daily has empty time', () {
      const dto = ForecastResponseDto(
        daily: DailyDto(
          time: [],
          temperature2mMax: [],
          temperature2mMin: [],
          weatherCode: [],
        ),
      );

      final result = mapper.toDomain(dto);

      expect(result, isEmpty);
    });

    test('handles missing temps/weatherCode with defaults', () {
      const dto = ForecastResponseDto(
        daily: DailyDto(
          time: ['2025-03-14'],
          temperature2mMax: [],
          temperature2mMin: [],
          weatherCode: [],
        ),
      );

      final result = mapper.toDomain(dto);

      expect(result.length, 1);
      expect(result[0].tempMax, 0.0);
      expect(result[0].tempMin, 0.0);
      expect(result[0].weatherCode, 0);
    });
  });
}
