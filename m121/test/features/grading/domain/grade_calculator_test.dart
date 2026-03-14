import 'package:flutter_test/flutter_test.dart';
import 'package:m121/features/grading/domain/grade_calculator.dart';

void main() {
  late GradeCalculator calculator;

  setUp(() {
    calculator = const GradeCalculator();
  });

  group('GradeCalculator.calculateAverage', () {
    test('returns average of grades', () {
      expect(calculator.calculateAverage([80.0, 90.0, 70.0]), 80.0);
      expect(calculator.calculateAverage([100.0, 100.0]), 100.0);
    });

    test('returns 0 for empty list', () {
      expect(calculator.calculateAverage([]), 0.0);
    });

    test('single grade returns that grade', () {
      expect(calculator.calculateAverage([75.0]), 75.0);
    });

    test('all zeros returns 0', () {
      expect(calculator.calculateAverage([0.0, 0.0, 0.0]), 0.0);
    });
  });

  group('GradeCalculator.calculateGPA', () {
    test('90 average gives 4.0', () {
      expect(calculator.calculateGPA([90.0]), 4.0);
      expect(calculator.calculateGPA([88.0, 92.0]), 4.0);
    });

    test('75 average gives 3.0', () {
      expect(calculator.calculateGPA([75.0]), 3.0);
    });

    test('60 average gives 2.0', () {
      expect(calculator.calculateGPA([60.0]), 2.0);
    });

    test('returns 0 for empty list', () {
      expect(calculator.calculateGPA([]), 0.0);
    });

    test('all zeros gives 0', () {
      expect(calculator.calculateGPA([0.0, 0.0]), 0.0);
    });

    test('grades above 100 are clamped (score > 100 → 0)', () {
      expect(calculator.calculateGPA([150.0]), 0.0);
      expect(calculator.calculateGPA([101.0]), 0.0);
    });

    test('intermediate values interpolate correctly', () {
      expect(calculator.calculateGPA([82.5]), 3.5);
      expect(calculator.calculateGPA([67.5]), 2.5);
    });
  });

  group('GradeCalculator.getLetterGrade', () {
    test('A for 90 and above', () {
      expect(calculator.getLetterGrade(90), 'A');
      expect(calculator.getLetterGrade(100), 'A');
    });

    test('B for 80-89', () {
      expect(calculator.getLetterGrade(80), 'B');
      expect(calculator.getLetterGrade(85), 'B');
      expect(calculator.getLetterGrade(89.9), 'B');
    });

    test('C for 70-79', () {
      expect(calculator.getLetterGrade(70), 'C');
      expect(calculator.getLetterGrade(75), 'C');
    });

    test('D for 60-69', () {
      expect(calculator.getLetterGrade(60), 'D');
      expect(calculator.getLetterGrade(65), 'D');
    });

    test('F below 60', () {
      expect(calculator.getLetterGrade(59), 'F');
      expect(calculator.getLetterGrade(0), 'F');
    });
  });

  group('GradeCalculator.isPassingGrade', () {
    test('true for 60 and above', () {
      expect(calculator.isPassingGrade(60), true);
      expect(calculator.isPassingGrade(100), true);
    });

    test('false below 60', () {
      expect(calculator.isPassingGrade(59), false);
      expect(calculator.isPassingGrade(0), false);
    });
  });

  group('top-level calculateGPA (edge cases)', () {
    test('score > 100 returns 0', () {
      expect(calculateGPA(101), 0.0);
      expect(calculateGPA(200), 0.0);
    });

    test('negative score returns 0', () {
      expect(calculateGPA(-1), 0.0);
    });
  });
}
