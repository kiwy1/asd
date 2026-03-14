import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:m123/core/theme/app_theme.dart';
import 'package:m123/features/home/presentation/providers/forecast_provider.dart';
import 'package:m123/features/home/presentation/providers/weather_provider.dart';
import 'package:m123/features/home/presentation/screens/home_screen.dart';
import 'package:m123/core/utils/result.dart';
import 'package:m123/features/weather/domain/entities/forecast_day.dart';
import 'package:m123/features/weather/domain/entities/weather.dart';

void main() {
  testWidgets('HomeScreen shows Weather title in AppBar',
      (WidgetTester tester) async {
    final weather = const Weather(
      temperatureCelsius: 20.0,
      weatherCode: 0,
      locationName: 'Kyiv',
      updatedAt: null,
    );
    final forecast = List.generate(
      7,
      (i) => ForecastDay(
        date: DateTime(2025, 3, 14 + i),
        tempMax: 15.0 + i,
        tempMin: 5.0 + i,
        weatherCode: 0,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          weatherProvider.overrideWith((ref) => Future.value(Success(weather))),
          forecastProvider.overrideWith(
              (ref) => Future.value(Success(forecast))),
        ],
        child: MaterialApp(
          theme: AppTheme.light,
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Weather'), findsOneWidget);
    expect(find.text('Kyiv'), findsOneWidget);
    expect(find.text('20°'), findsOneWidget);
  });
}
