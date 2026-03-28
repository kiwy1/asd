import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mm_assignment/calculator.dart';
import 'package:mm_assignment/calculator_widget.dart';

void main() {
  group('Calculator (unit)', () {
    final calc = Calculator();

    test('додавання двох додатних чисел', () {
      expect(calc.add(2, 3), 5.0);
    });

    test('додавання від’ємних чисел', () {
      expect(calc.add(-4, -1), -5.0);
    });

    test('віднімання', () {
      expect(calc.subtract(10, 4), 6.0);
    });

    test('множення', () {
      expect(calc.multiply(3, 7), 21.0);
    });

    test('ділення', () {
      expect(calc.divide(8, 2), 4.0);
    });

    test('ділення на нуль кидає ArgumentError', () {
      expect(() => calc.divide(1, 0), throwsA(isA<ArgumentError>()));
    });
  });

  group('CalculatorWidget', () {
    testWidgets('є два TextField і кнопка «Додати»', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CalculatorWidget(),
          ),
        ),
      );

      expect(find.byType(TextField), findsNWidgets(2));
      expect(find.text('Додати'), findsOneWidget);
    });

    testWidgets('після вводу чисел і натискання показується сума', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CalculatorWidget(),
          ),
        ),
      );

      await tester.enterText(find.byKey(const Key('calculator_field_a')), '2');
      await tester.enterText(find.byKey(const Key('calculator_field_b')), '3');
      await tester.tap(find.text('Додати'));
      await tester.pump();

      expect(find.byKey(const Key('calculator_result')), findsOneWidget);
      expect(find.text('5.0'), findsOneWidget);
    });
  });
}
