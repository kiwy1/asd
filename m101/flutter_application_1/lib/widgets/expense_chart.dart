import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class ExpenseChart extends StatelessWidget {
  final Map<String, double> sumByCategory;

  const ExpenseChart({super.key, required this.sumByCategory});

  @override
  Widget build(BuildContext context) {
    if (sumByCategory.isEmpty) {
      return const Text('No data for chart');
    }

    final entries = sumByCategory.entries.toList();
    final total = entries.fold<double>(
      0.0,
      (sum, e) => sum + (e.value.isNaN ? 0 : e.value),
    );

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Expenses by Category',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sections: [
                    for (int i = 0; i < entries.length; i++)
                      PieChartSectionData(
                        value: entries[i].value,
                        title:
                            '${entries[i].key}\n${(entries[i].value / total * 100).toStringAsFixed(0)}%',
                        radius: 60,
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

