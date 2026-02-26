import 'package:flutter/material.dart';

import 'database_helper.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DB Migration Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MigrationPage(),
    );
  }
}

class MigrationPage extends StatefulWidget {
  const MigrationPage({super.key});

  @override
  State<MigrationPage> createState() => _MigrationPageState();
}

class _MigrationPageState extends State<MigrationPage> {
  int? _currentVersion;
  bool _isMigrating = false;
  bool _integrityOk = false;
  List<String> _logs = [];
  List<Map<String, Object?>> _users = [];

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final version = await DatabaseHelper.instance.getCurrentVersion();
    final integrity =
        await DatabaseHelper.instance.verifyIntegrity(logger: _addLog);
    final users = await DatabaseHelper.instance.getAllUsers();

    setState(() {
      _currentVersion = version;
      _integrityOk = integrity;
      _users = users;
    });
  }

  void _addLog(String message) {
    setState(() {
      _logs = [..._logs, '${DateTime.now().toIso8601String()}: $message'];
    });
  }

  Future<void> _runMigration() async {
    if (_isMigrating) return;

    setState(() {
      _isMigrating = true;
      _logs = [];
    });

    try {
      await DatabaseHelper.instance.migrateToLatest(logger: _addLog);

      await DatabaseHelper.instance.insertSampleData(logger: _addLog);

      final integrity =
          await DatabaseHelper.instance.verifyIntegrity(logger: _addLog);
      final currentVersion = await DatabaseHelper.instance.getCurrentVersion();
      final users = await DatabaseHelper.instance.getAllUsers();

      setState(() {
        _currentVersion = currentVersion;
        _integrityOk = integrity;
        _users = users;
      });
    } catch (e) {
      _addLog('Migration failed: $e');
    } finally {
      setState(() {
        _isMigrating = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('SQLite Migrations (v1–v4)'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Поточна версія бази: ${_currentVersion ?? '-'}',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  'Остання версія: $kLatestDbVersion',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                const Text('Цілісність даних: '),
                Text(
                  _integrityOk ? 'OK' : 'ПОМИЛКА',
                  style: TextStyle(
                    color: _integrityOk ? Colors.green : Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _isMigrating ? null : _runMigration,
              icon: _isMigrating
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.upgrade),
              label: Text(
                _isMigrating
                    ? 'Міграція виконується...'
                    : 'Мігрувати до останньої версії',
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Користувачі (перевірка даних після міграції):',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: _users.isEmpty
                          ? const Text('Даних ще немає.')
                          : ListView.builder(
                              itemCount: _users.length,
                              itemBuilder: (context, index) {
                                final user = _users[index];
                                return ListTile(
                                  dense: true,
                                  title: Text(
                                      '${user['name']} (${user['email']})'),
                                  subtitle:
                                      Text('phone: ${user['phone'] ?? '-'}'),
                                );
                              },
                            ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Логи процесу міграції:',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  const SizedBox(height: 8),
                  Expanded(
                    flex: 3,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.black.withOpacity(0.03),
                        border: Border.all(color: Colors.grey.shade400),
                      ),
                      child: _logs.isEmpty
                          ? const Text('Логів ще немає.')
                          : ListView.builder(
                              itemCount: _logs.length,
                              itemBuilder: (context, index) {
                                return Text(
                                  _logs[index],
                                  style: const TextStyle(fontSize: 12),
                                );
                              },
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

