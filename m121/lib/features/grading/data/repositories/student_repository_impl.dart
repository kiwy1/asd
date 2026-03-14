import '../../domain/entities/student.dart';
import '../../domain/grade_calculator.dart';
import '../../domain/repositories/student_repository.dart';

class StudentRepositoryImpl implements StudentRepository {
  StudentRepositoryImpl() : _calculator = const GradeCalculator();

  final Map<String, Student> _students = {};
  final GradeCalculator _calculator;

  @override
  Future<Student?> getStudent(String studentId) async => _students[studentId];

  @override
  Future<List<Student>> getAllStudents() async => _students.values.toList();

  @override
  Future<void> saveStudent(Student student) async {
    _students[student.id] = student;
  }

  @override
  Future<void> addGrade(String studentId, String courseId, double grade) async {
    final student = _students[studentId];
    if (student == null) return;
    final courseGrades = Map<String, List<double>>.from(student.courseGrades);
    final list = List<double>.from(courseGrades[courseId] ?? []);
    list.add(grade);
    courseGrades[courseId] = list;
    final allGrades = courseGrades.values.expand((e) => e).toList();
    final avg = _calculator.calculateAverage(allGrades);
    _students[studentId] = student.copyWith(
      courseGrades: courseGrades,
      averageGrade: avg,
    );
  }
}
