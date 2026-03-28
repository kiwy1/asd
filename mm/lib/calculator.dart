/// Простий калькулятор для демонстрації unit-тестів.
class Calculator {
  double add(double a, double b) => a + b;

  double subtract(double a, double b) => a - b;

  double multiply(double a, double b) => a * b;

  double divide(double a, double b) {
    if (b == 0) throw ArgumentError('Ділення на нуль');
    return a / b;
  }
}
