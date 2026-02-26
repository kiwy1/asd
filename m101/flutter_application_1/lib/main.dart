import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'models/expense.dart';
import 'services/expense_service.dart';
import 'widgets/expense_chart.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Hive.initFlutter();
  Hive.registerAdapter(ExpenseAdapter());
  await Hive.openBox<Expense>('expenses');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Personal Expenses',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
      ),
      home: const HomeScreen(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return const HomeScreen();
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ExpenseService _service = ExpenseService();
  final Box<Expense> _box = Hive.box<Expense>('expenses');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personal Expenses'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openExpenseForm(),
        child: const Icon(Icons.add),
      ),
      body: ValueListenableBuilder(
        valueListenable: _box.listenable(),
        builder: (context, Box<Expense> box, _) {
          final expenses = box.values.toList();

          final sumByCat = _service.sumByCategory();
          final maxExp = _service.maxExpense();
          final avg = _service.averageAmount();
          final weekSum = _service.sumForLastDays(7);
          final monthSum = _service.sumForLastDays(30);

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Analytics',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Weekly total: ${weekSum.toStringAsFixed(2)}',
                        ),
                        Text(
                          'Monthly total: ${monthSum.toStringAsFixed(2)}',
                        ),
                        Text(
                          'Average: ${avg.toStringAsFixed(2)}',
                        ),
                        if (maxExp != null)
                          Text(
                            'Max: ${maxExp.title} - ${maxExp.amount.toStringAsFixed(2)}',
                          ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ExpenseChart(sumByCategory: sumByCat),
                const SizedBox(height: 16),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Expenses',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                const SizedBox(height: 8),
                if (expenses.isEmpty)
                  const Text('No expenses yet')
                else
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: expenses.length,
                    itemBuilder: (context, index) {
                      final e = expenses[index];
                      return Card(
                        child: ListTile(
                          title: Text(e.title),
                          subtitle: Text(
                            '${e.category} • ${e.date.toLocal().toString().split(" ").first}'
                            '${e.description != null && e.description!.isNotEmpty ? " • ${e.description}" : ""}',
                          ),
                          trailing: Text(e.amount.toStringAsFixed(2)),
                          onTap: () => _openExpenseForm(expense: e),
                          onLongPress: () async {
                            await _service.deleteExpense(e);
                          },
                        ),
                      );
                    },
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _openExpenseForm({Expense? expense}) async {
    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (_) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: ExpenseForm(
          existing: expense,
        ),
      ),
    );
  }
}

class ExpenseForm extends StatefulWidget {
  final Expense? existing;

  const ExpenseForm({super.key, this.existing});

  @override
  State<ExpenseForm> createState() => _ExpenseFormState();
}

class _ExpenseFormState extends State<ExpenseForm> {
  final ExpenseService _service = ExpenseService();
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _amountCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();

  String _category = 'Food';
  DateTime _date = DateTime.now();

  @override
  void initState() {
    super.initState();
    if (widget.existing != null) {
      final Expense e = widget.existing!;
      _titleCtrl.text = e.title;
      _amountCtrl.text = e.amount.toString();
      _descCtrl.text = e.description ?? '';
      _category = e.category;
      _date = e.date;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _amountCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.existing != null;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isEdit ? 'Edit Expense' : 'Add Expense',
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(labelText: 'Title'),
          ),
          TextField(
            controller: _amountCtrl,
            decoration: const InputDecoration(labelText: 'Amount'),
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
          ),
          DropdownButtonFormField<String>(
            value: _category,
            decoration: const InputDecoration(labelText: 'Category'),
            items: const [
              DropdownMenuItem(value: 'Food', child: Text('Food')),
              DropdownMenuItem(value: 'Transport', child: Text('Transport')),
              DropdownMenuItem(
                value: 'Entertainment',
                child: Text('Entertainment'),
              ),
              DropdownMenuItem(value: 'Shopping', child: Text('Shopping')),
              DropdownMenuItem(value: 'Other', child: Text('Other')),
            ],
            onChanged: (String? v) {
              if (v != null) {
                setState(() {
                  _category = v;
                });
              }
            },
          ),
          TextField(
            controller: _descCtrl,
            decoration: const InputDecoration(labelText: 'Description'),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Date: ${_date.toLocal().toString().split(" ").first}',
                ),
              ),
              TextButton(
                onPressed: () async {
                  final DateTime? picked = await showDatePicker(
                    context: context,
                    firstDate: DateTime(2020),
                    lastDate: DateTime(2100),
                    initialDate: _date,
                  );
                  if (picked != null) {
                    setState(() {
                      _date = picked;
                    });
                  }
                },
                child: const Text('Change'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _save,
            child: Text(isEdit ? 'Save changes' : 'Add'),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Future<void> _save() async {
    final String title = _titleCtrl.text.trim();
    final double amount =
        double.tryParse(_amountCtrl.text.trim().replaceAll(',', '.')) ?? 0;

    if (title.isEmpty || amount <= 0) return;

    if (widget.existing == null) {
      await _service.addExpense(
        Expense(
          title: title,
          amount: amount,
          category: _category,
          date: _date,
          description:
              _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim(),
        ),
      );
    } else {
      final Expense e = widget.existing!;
      e
        ..title = title
        ..amount = amount
        ..category = _category
        ..date = _date
        ..description =
            _descCtrl.text.trim().isEmpty ? null : _descCtrl.text.trim();
      await _service.updateExpense(e);
    }

    if (mounted) {
      Navigator.of(context).pop();
    }
  }
}

