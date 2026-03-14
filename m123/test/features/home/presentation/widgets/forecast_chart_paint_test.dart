import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m123/features/home/presentation/widgets/forecast_chart.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';

void main() {
  group('ForecastChartPainter', () {
    test('paint completes and render time is acceptable', () {
      final days = List.generate(
        7,
        (i) => ForecastDay(
          date: DateTime(2025, 3, 14 + i),
          tempMax: 15.0 + i,
          tempMin: 5.0 + i,
          weatherCode: 0,
        ),
      );

      final recorder = PictureRecorder();
      final canvas = Canvas(recorder);
      const size = Size(400, 180);

      final painter = ForecastChartPainter(
        days: days,
        textStyle: const TextStyle(fontSize: 12),
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      );

      final stopwatch = Stopwatch()..start();
      painter.paint(canvas, size);
      stopwatch.stop();

      expect(stopwatch.elapsedMilliseconds, lessThan(50),
          reason: 'Chart paint should complete in under 50 ms');
    });

    test('shouldRepaint returns true when days change', () {
      final days1 = [
        ForecastDay(
          date: DateTime(2025, 3, 14),
          tempMax: 10,
          tempMin: 0,
          weatherCode: 0,
        ),
      ];
      final days2 = [
        ForecastDay(
          date: DateTime(2025, 3, 14),
          tempMax: 12,
          tempMin: 2,
          weatherCode: 1,
        ),
      ];

      const scheme = ColorScheme.light();
      final painter1 = ForecastChartPainter(
        days: days1,
        textStyle: const TextStyle(),
        colorScheme: scheme,
      );
      final painter2 = ForecastChartPainter(
        days: days2,
        textStyle: const TextStyle(),
        colorScheme: scheme,
      );

      expect(painter1.shouldRepaint(painter2), isTrue);
    });
  });
}
