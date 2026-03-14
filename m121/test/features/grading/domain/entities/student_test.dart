import 'package:flutter_test/flutter_test.dart';
import 'package:m121/features/grading/domain/entities/student.dart';

void main() {
  group('Student', () {
    group('fromJson', () {
      test('parses full json', () {
        final json = {
          'id': 's1',
          'name': 'Alice',
          'averageGrade': 85.5,
          'courseGrades': {
            'math': [80.0, 90.0],
            'physics': [70.0],
          },
        };
        final student = Student.fromJson(json);
        expect(student.id, 's1');
        expect(student.name, 'Alice');
        expect(student.averageGrade, 85.5);
        expect(student.courseGrades, {
          'math': [80.0, 90.0],
          'physics': [70.0],
        });
      });

      test('uses defaults for missing optional fields', () {
        final json = {
          'id': 's2',
          'name': 'Bob',
        };
        final student = Student.fromJson(json);
        expect(student.id, 's2');
        expect(student.name, 'Bob');
        expect(student.averageGrade, 0.0);
        expect(student.courseGrades, {});
      });

      test('parses empty courseGrades', () {
        final json = {
          'id': 's3',
          'name': 'Carol',
          'averageGrade': 0,
          'courseGrades': {},
        };
        final student = Student.fromJson(json);
        expect(student.courseGrades, {});
      });
    });

    group('toJson', () {
      test('serializes to json round-trip', () {
        const student = Student(
          id: 's1',
          name: 'Alice',
          averageGrade: 88.0,
          courseGrades: {'math': [90.0, 86.0]},
        );
        final json = student.toJson();
        expect(json['id'], 's1');
        expect(json['name'], 'Alice');
        expect((json['averageGrade'] as num).toDouble(), 88.0);
        expect(json['courseGrades'], {'math': [90.0, 86.0]});
        final restored = Student.fromJson(json);
        expect(restored.id, student.id);
        expect(restored.name, student.name);
        expect(restored.averageGrade, student.averageGrade);
        expect(restored.courseGrades, student.courseGrades);
      });
    });

    group('copyWith', () {
      test('updates only provided fields', () {
        const student = Student(
          id: 's1',
          name: 'Alice',
          averageGrade: 75.0,
          courseGrades: {'math': [70.0, 80.0]},
        );
        final updated = student.copyWith(name: 'Alicia', averageGrade: 80.0);
        expect(updated.id, 's1');
        expect(updated.name, 'Alicia');
        expect(updated.averageGrade, 80.0);
        expect(updated.courseGrades, student.courseGrades);
      });

      test('leaves original unchanged', () {
        const student = Student(
          id: 's1',
          name: 'Alice',
          averageGrade: 75.0,
        );
        final updated = student.copyWith(averageGrade: 90.0);
        expect(updated.averageGrade, 90.0);
        expect(student.averageGrade, 75.0);
      });
    });

    group('averageGrade', () {
      test('exposes averageGrade field', () {
        const student = Student(
          id: 's1',
          name: 'Alice',
          averageGrade: 92.5,
        );
        expect(student.averageGrade, 92.5);
      });
    });
  });
}
