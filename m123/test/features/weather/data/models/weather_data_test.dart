import 'package:flutter_test/flutter_test.dart';
import 'package:m123/features/weather/data/models/weather_data.dart';
import 'package:m123/features/weather/domain/entities/weather.dart';

void main() {
  group('WeatherData', () {
    test('fromJson parses valid JSON', () {
      final json = {
        'temperatureCelsius': 22.5,
        'weatherCode': 1,
        'locationName': 'Kyiv',
        'updatedAt': '2025-03-14T12:00:00.000Z',
      };

      final data = WeatherData.fromJson(json);

      expect(data.temperatureCelsius, 22.5);
      expect(data.weatherCode, 1);
      expect(data.locationName, 'Kyiv');
      expect(data.updatedAt, DateTime.utc(2025, 3, 14, 12));
    });

    test('fromJson handles null optional fields', () {
      final json = {
        'temperatureCelsius': 10.0,
        'weatherCode': 0,
      };

      final data = WeatherData.fromJson(json);

      expect(data.temperatureCelsius, 10.0);
      expect(data.weatherCode, 0);
      expect(data.locationName, isNull);
      expect(data.updatedAt, isNull);
    });

    test('toEntity maps to Weather domain entity', () {
      const data = WeatherData(
        temperatureCelsius: 18.0,
        weatherCode: 2,
        locationName: 'Lviv',
        updatedAt: null,
      );

      final entity = data.toEntity();

      expect(entity.temperatureCelsius, 18.0);
      expect(entity.weatherCode, 2);
      expect(entity.locationName, 'Lviv');
      expect(entity.updatedAt, isNull);
    });

    test('toEntity uses empty string when locationName is null', () {
      const data = WeatherData(
        temperatureCelsius: 5.0,
        weatherCode: 3,
        locationName: null,
        updatedAt: null,
      );

      final entity = data.toEntity();

      expect(entity.locationName, '');
    });

    test('equality and copyWith', () {
      const a = WeatherData(
        temperatureCelsius: 20.0,
        weatherCode: 0,
        locationName: 'Test',
        updatedAt: null,
      );
      final b = a.copyWith(temperatureCelsius: 25.0);

      expect(b.temperatureCelsius, 25.0);
      expect(b.weatherCode, a.weatherCode);
      expect(a == b, isFalse);
    });
  });
}
