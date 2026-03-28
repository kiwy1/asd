import 'package:flutter/material.dart';

import 'calculator.dart';

/// Два поля вводу, кнопка «Додати» та текст з сумою (для widget-тестів).
class CalculatorWidget extends StatefulWidget {
  const CalculatorWidget({super.key});

  @override
  State<CalculatorWidget> createState() => _CalculatorWidgetState();
}

class _CalculatorWidgetState extends State<CalculatorWidget> {
  final TextEditingController _first = TextEditingController();
  final TextEditingController _second = TextEditingController();
  final Calculator _calculator = Calculator();

  /// Рядок результату; порожній, доки не натиснули кнопку.
  String _resultText = '';

  @override
  void dispose() {
    _first.dispose();
    _second.dispose();
    super.dispose();
  }

  void _onAdd() {
    final a = double.tryParse(_first.text.replaceAll(',', '.')) ?? 0;
    final b = double.tryParse(_second.text.replaceAll(',', '.')) ?? 0;
    setState(() {
      _resultText = _calculator.add(a, b).toString();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextField(
          key: const Key('calculator_field_a'),
          controller: _first,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'A'),
        ),
        TextField(
          key: const Key('calculator_field_b'),
          controller: _second,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: const InputDecoration(labelText: 'B'),
        ),
        ElevatedButton(
          onPressed: _onAdd,
          child: const Text('Додати'),
        ),
        Text(
          _resultText,
          key: const Key('calculator_result'),
        ),
      ],
    );
  }
}
