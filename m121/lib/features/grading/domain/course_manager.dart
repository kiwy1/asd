import 'entities/student.dart';
import 'grade_calculator.dart';
import 'repositories/student_repository.dart';

/// Report for a single student: id, name, average grade, GPA, letter grade, per-course grades.
class StudentReport {
  const StudentReport({
    required this.studentId,
    required this.studentName,
    required this.averageGrade,
    required this.gpa,
    required this.letterGrade,
    required this.isPassing,
    required this.courseGrades,
  });

  final String studentId;
  final String studentName;
  final double averageGrade;
  final double gpa;
  final String letterGrade;
  final bool isPassing;
  final Map<String, List<double>> courseGrades;
}

class CourseManager {
  CourseManager(this._repository, [GradeCalculator? calculator])
      : _calculator = calculator ?? const GradeCalculator();

  final StudentRepository _repository;
  final GradeCalculator _calculator;

  Future<void> addGrade(String studentId, String courseId, double grade) async {
    await _repository.addGrade(studentId, courseId, grade);
  }

  Future<StudentReport?> getStudentReport(String studentId) async {
    final student = await _repository.getStudent(studentId);
    if (student == null) return null;
    final avg = student.averageGrade;
    return StudentReport(
      studentId: student.id,
      studentName: student.name,
      averageGrade: avg,
      gpa: _calculator.gpaFromScore(avg),
      letterGrade: _calculator.getLetterGrade(avg),
      isPassing: _calculator.isPassingGrade(avg),
      courseGrades: Map.from(student.courseGrades),
    );
  }

  Future<List<Student>> getTopStudents(int n) async {
    if (n <= 0) return [];
    final all = await _repository.getAllStudents();
    final sorted = List<Student>.from(all)
      ..sort((a, b) => b.averageGrade.compareTo(a.averageGrade));
    return sorted.take(n).toList();
  }
}
