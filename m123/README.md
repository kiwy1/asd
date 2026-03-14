# m123 – Weather App

Production-ready Flutter weather app with clean architecture, Riverpod, and Open-Meteo API.

## Structure

- **lib/core** – theme, DI (get_it), failure types, Result
- **lib/features/weather** – data (models, WeatherService, ForecastMapper, cache), domain (entities, repository, use cases)
- **lib/features/home** – presentation (HomeScreen, weather/forecast providers, forecast chart)

## Run

```bash
flutter pub get
flutter run
```

## Test & coverage

```bash
flutter test
flutter test --coverage
```

Coverage: **WeatherData**, **WeatherService** (mock Dio), **ForecastMapper**, repository cache. Target ≥ 60%. HTML report in CI is published to GitHub Pages (gh-pages branch).

## CI/CD (GitHub Actions)

- **Android build** – build APK, run tests, upload JSON test report
- **iOS build** (macos-latest) – build iOS (no codesign), run tests, upload JSON test report
- **Test & coverage** – `flutter test --coverage`, generate HTML with lcov, upload artifacts; JSON test report uploaded as artifact
- **Notify on failure** – on failed build, POST to `secrets.WEBHOOK_URL` (Slack/Telegram webhook)
- **Publish coverage** – deploy coverage HTML to gh-pages branch (main/master only)

Add repository secret `WEBHOOK_URL` for failure notifications.

## Performance

See [docs/PERFORMANCE.md](docs/PERFORMANCE.md): API caching (verified by tests), chart CustomPainter render time, memory footprint for 7-day forecast.
