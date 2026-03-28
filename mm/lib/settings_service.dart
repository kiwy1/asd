import 'package:shared_preferences/shared_preferences.dart';

/// Сервіс локального збереження налаштувань додатку через [SharedPreferences].
class SettingsService {
  /// Ключі сховища — унікальні рядки, щоб не перетинатися з іншими даними.
  static const String _keyTheme = 'settings_theme_is_dark';
  static const String _keyLanguage = 'settings_language';
  static const String _keyLastLogin = 'settings_last_login_iso';

  Future<SharedPreferences> get _prefs async => SharedPreferences.getInstance();

  /// Зберігає вибір темної/світлої теми.
  Future<void> saveTheme(bool isDark) async {
    final p = await _prefs;
    await p.setBool(_keyTheme, isDark);
  }

  /// Повертає збережену тему; якщо значення ще не записували — `false`.
  Future<bool> loadTheme() async {
    final p = await _prefs;
    return p.getBool(_keyTheme) ?? false;
  }

  /// Зберігає код мови інтерфейсу (`uk` або `en`).
  Future<void> saveLanguage(String lang) async {
    final p = await _prefs;
    await p.setString(_keyLanguage, lang);
  }

  /// Повертає мову; за замовчуванням `'uk'`.
  Future<String> loadLanguage() async {
    final p = await _prefs;
    return p.getString(_keyLanguage) ?? 'uk';
  }

  /// Зберігає час останнього входу у форматі ISO 8601.
  Future<void> saveLastLogin(DateTime date) async {
    final p = await _prefs;
    await p.setString(_keyLastLogin, date.toIso8601String());
  }

  /// Дата останнього входу або `null`, якщо запису ще не було.
  Future<DateTime?> loadLastLogin() async {
    final p = await _prefs;
    final raw = p.getString(_keyLastLogin);
    if (raw == null || raw.isEmpty) return null;
    return DateTime.tryParse(raw);
  }

  /// Видаляє усі збережені пари ключ–значення цього сховища.
  Future<void> clearAll() async {
    final p = await _prefs;
    await p.clear();
  }
}
