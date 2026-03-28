# mm_assignment — практична частина (Dart / Flutter)

У проєкті реалізовано чотири завдання: локальне сховище, SQLite, REST-клієнт і тести.

## Вимоги

- [Flutter](https://flutter.dev) (версія SDK згідно з `pubspec.yaml`, наприклад Dart ^3.10)

## Залежності

| Пакет | Призначення |
|--------|-------------|
| `shared_preferences` | Завдання 1 — налаштування |
| `sqflite`, `path` | Завдання 2 — база задач |
| `http` | Завдання 3 — HTTP до JSONPlaceholder |

Установлення:

```bash
flutter pub get
```

Аналіз і тести:

```bash
flutter analyze
flutter test
```

---

## Завдання 1 (5 балів) — локальне збереження даних

**Файл:** `lib/settings_service.dart`

Клас **`SettingsService`** зберігає та завантажує налаштування через **SharedPreferences**:

| Метод | Опис |
|--------|------|
| `saveTheme(bool isDark)` | Зберігає вибір теми |
| `loadTheme()` | `Future<bool>`, за замовчуванням `false` |
| `saveLanguage(String lang)` | Мова (`uk`, `en`) |
| `loadLanguage()` | `Future<String>`, за замовчуванням `'uk'` |
| `saveLastLogin(DateTime date)` | Дата останнього входу як рядок ISO 8601 |
| `loadLastLogin()` | `Future<DateTime?>`, `null`, якщо входу ще не було |
| `clearAll()` | Очищує всі дані `SharedPreferences` |

**Приклад:**

```dart
final settings = SettingsService();
await settings.saveTheme(true);
await settings.saveLanguage('en');
await settings.saveLastLogin(DateTime.now());

final isDark = await settings.loadTheme();
final lang = await settings.loadLanguage();
final lastLogin = await settings.loadLastLogin();
```

---

## Завдання 2 (5 балів) — SQLite CRUD

**Файл:** `lib/task_database.dart`

Клас **`TaskDatabase`** керує таблицею **`tasks`**:

- `id` — INTEGER PRIMARY KEY AUTOINCREMENT  
- `title` — TEXT  
- `isDone` — INTEGER (0 / 1)  
- `createdAt` — TEXT (ISO 8601)

| Метод | Опис |
|--------|------|
| `initDb()` | Ініціалізує БД і створює таблицю |
| `addTask(String title)` | Нова задача: `isDone = 0`, `createdAt` — поточний час |
| `getAllTasks()` | Усі задачі: `Future<List<Map<String, dynamic>>>` |
| `toggleTask(int id, bool isDone)` | Оновлює статус |
| `deleteTask(int id)` | Видалення за `id` |
| `getActiveTasks()` | Лише невиконані (`isDone = 0`) |

**Приклад:**

```dart
final db = TaskDatabase();
await db.initDb();
await db.addTask('Купити молоко');
final tasks = await db.getAllTasks();
await db.toggleTask(1, true);
final active = await db.getActiveTasks();
```

---

## Завдання 3 (5 балів) — REST API клієнт

**Файли:** `lib/post_api_client.dart`, `lib/api_exception.dart`

Базова URL: **https://jsonplaceholder.typicode.com**

Клас **`PostApiClient`**:

| Метод | HTTP | Результат |
|--------|------|-----------|
| `getPosts()` | GET `/posts` | `Future<List<Map<String, dynamic>>>` |
| `getPostById(int id)` | GET `/posts/{id}` | Один пост |
| `createPost(title, body, userId)` | POST `/posts` | Створений пост (JSON) |
| `deletePost(int id)` | DELETE `/posts/{id}` | `Future<bool>` — `true` лише за статусу **200** |

Помилки обробляються в **`try/catch`**, назовні викидається **`ApiException(String message, int? statusCode)`**. Для запитів використовується пакет **`http`**.

**Приклад:**

```dart
final api = PostApiClient();
final posts = await api.getPosts();
final post = await api.getPostById(1);
final newPost = await api.createPost('Нова стаття', 'Текст статті', 1);
final deleted = await api.deletePost(1);
```

---

## Завдання 4 (5 балів) — unit і widget тести

**Код:**

- `lib/calculator.dart` — **`Calculator`**: `add`, `subtract`, `multiply`, `divide` (при діленні на нуль — `ArgumentError('Ділення на нуль')`).
- `lib/calculator_widget.dart` — **`CalculatorWidget`**: два `TextField`, кнопка **«Додати»**, відображення суми.

**Тести:** `test/calculator_test.dart`

Організація через **`group()`**:

1. **Unit (не менше 6 тестів):** додавання додатних і від’ємних чисел, віднімання, множення, ділення, ділення на нуль (`ArgumentError`).
2. **Widget (не менше 2 тестів):** два поля й кнопка на екрані; введення чисел, натискання «Додати», перевірка відображуваного результату.

Запуск лише цих тестів:

```bash
flutter test test/calculator_test.dart
```

---

## Структура файлів (фрагмент)

```
lib/
  settings_service.dart    # Завдання 1
  task_database.dart       # Завдання 2
  api_exception.dart       # Завдання 3 — виняток
  post_api_client.dart     # Завдання 3 — клієнт
  calculator.dart          # Завдання 4
  calculator_widget.dart   # Завдання 4
  main.dart                # шаблон застосунку
test/
  calculator_test.dart     # Завдання 4 — тести
  widget_test.dart         # димовий тест шаблону
```

У вихідному коді є короткі коментарі українською для класів і нетривіальної логіки.
