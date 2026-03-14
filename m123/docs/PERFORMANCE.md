# Performance

## 1. API caching

Repeated requests for the same location use in-memory cache and do not hit the network until the TTL (default 10 minutes) expires.

**Verification:** Unit tests in `test/features/weather/data/repositories/weather_repository_cache_test.dart` assert that:

- Second `getWeather(lat, lon)` does not call `WeatherService.getCurrentWeather` again (service called once).
- Second `getForecast(lat, lon)` does not call `WeatherService.getForecast` again (service called once).

Run:

```bash
flutter test test/features/weather/data/repositories/weather_repository_cache_test.dart
```

## 2. Chart rendering (CustomPainter)

The 7-day forecast chart uses `ForecastChartPainter` (CustomPainter) to avoid extra widget tree and keep render cost low.

**Profiling render time:**

1. Run the app in profile mode: `flutter run --profile`
2. Open DevTools → Performance
3. Record a session while opening the home screen (forecast chart is built)
4. In the timeline, select a frame that includes `ForecastChartPainter.paint`
5. Note the `paint` duration (typically &lt; 1 ms for 7 points)

Or from code (e.g. in a test or debug helper):

```dart
// One-off paint timing (example)
final stopwatch = Stopwatch()..start();
final painter = ForecastChartPainter(...);
painter.paint(canvas, size);
stopwatch.stop();
print('ForecastChartPainter.paint: ${stopwatch.elapsedMicroseconds} µs');
```

**Expected:** Render time for 7-day data should be well under 1 ms per frame.

## 3. Memory footprint (7-day forecast)

**Measuring memory:**

1. Run: `flutter run --profile`
2. DevTools → Memory
3. Take a heap snapshot before loading the app screen
4. Open the home screen (loads weather + 7-day forecast)
5. Take another snapshot
6. Compare retained size; focus on `ForecastDay`, `Weather`, list and map allocations

**Typical expectations:**

- 7× `ForecastDay` entities: small (dates, 4 doubles/ints each)
- Cached API response (DTOs): one `ForecastResponseDto` + lists (7 strings, 7×3 numbers)
- UI: one `ForecastChart` + `ForecastChartPainter`, one list of list tiles

**Documented baseline (approximate):** Loading a 7-day forecast and keeping it in memory (cache + UI) is on the order of **tens of KB** (e.g. 50–100 KB), not MB. Exact value depends on Flutter version and device; use the steps above to get a number for your build.

## Enforcing coverage (≥ 60%)

CI generates coverage and publishes the HTML report to GitHub Pages (gh-pages branch). To enforce a minimum of 60% locally:

```bash
flutter test --coverage
lcov --summary coverage/lcov.info
# Or fail the build if below 60%:
# lcov --summary coverage/lcov.info | grep "lines......: 6[0-9]\|7[0-9]\|8[0-9]\|9[0-9]\|100"
```

Covered areas as required:

- **WeatherData** (model): `test/features/weather/data/models/weather_data_test.dart`
- **WeatherService** (mock Dio): `test/features/weather/data/services/weather_service_test.dart`
- **ForecastMapper**: `test/features/weather/data/mappers/forecast_mapper_test.dart`
