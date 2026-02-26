import 'package:hive/hive.dart';
import '../models/expense.dart';

class ExpenseService {
  final Box<Expense> _box = Hive.box<Expense>('expenses');

  // CRUD

  Future<void> addExpense(Expense expense) async {
    await _box.add(expense);
  }

  List<Expense> getAllExpenses() {
    return _box.values.toList();
  }

  Future<void> updateExpense(Expense expense) async {
    await expense.save(); // HiveObject.save()
  }

  Future<void> deleteExpense(Expense expense) async {
    await expense.delete(); // HiveObject.delete()
  }

  // АНАЛІТИКА

  Map<String, double> sumByCategory() {
    final Map<String, double> result = {};
    for (final e in _box.values) {
      result[e.category] = (result[e.category] ?? 0) + e.amount;
    }
    return result;
  }

  List<Expense> expensesForLastDays(int days) {
    final now = DateTime.now();
    final from = now.subtract(Duration(days: days));
    return _box.values
        .where((e) => e.date.isAfter(from) && e.date.isBefore(now))
        .toList();
  }

  Expense? maxExpense() {
    if (_box.isEmpty) return null;
    return _box.values.reduce(
      (a, b) => a.amount >= b.amount ? a : b,
    );
  }

  double averageAmount() {
    if (_box.isEmpty) return 0.0;
    final total = _box.values.fold<double>(0.0, (sum, e) => sum + e.amount);
    return total / _box.length;
  }

  double sumForLastDays(int days) {
    return expensesForLastDays(days)
        .fold<double>(0.0, (sum, e) => sum + e.amount);
  }
}

