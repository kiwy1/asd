import '../entities/student.dart';

abstract class StudentRepository {
  Future<Student?> getStudent(String studentId);
  Future<List<Student>> getAllStudents();
  Future<void> saveStudent(Student student);
  Future<void> addGrade(String studentId, String courseId, double grade);
}
