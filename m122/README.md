# m122

Додаток для нотаток (Flutter).

## Запуск

### Додаток

```bash
# Встановити залежності
flutter pub get

# Запустити на обраному пристрої
flutter run
```

Вибір пристрою (якщо підключено кілька):

```bash
flutter run -d windows    # Windows
flutter run -d chrome     # браузер Chrome
flutter run -d <deviceId> # ID пристрою з flutter devices
```

### Тести

**Widget-тести:**

```bash
flutter test test/
# або тільки тести нотаток:
flutter test test/features/notes/
```

**Інтеграційний тест (повний сценарій):**

```bash
flutter test integration_test/app_test.dart -d windows
```

Потрібно вказати пристрій (`-d windows`, `-d chrome` тощо), якщо підключено більше одного.

**Покриття коду:**

```bash
flutter test --coverage
```

Звіт у `coverage/lcov.info` (перегляд через IDE або, наприклад, `lcov`).

## Getting Started

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
