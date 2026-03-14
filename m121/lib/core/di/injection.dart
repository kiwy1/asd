import 'package:get_it/get_it.dart';

import '../../features/grading/data/repositories/student_repository_impl.dart';
import '../../features/grading/domain/course_manager.dart';
import '../../features/grading/domain/grade_calculator.dart';
import '../../features/grading/domain/repositories/student_repository.dart';

final GetIt sl = GetIt.instance;

Future<void> initDependencies() async {
  sl.registerLazySingleton<StudentRepository>(() => StudentRepositoryImpl());
  sl.registerLazySingleton<GradeCalculator>(() => const GradeCalculator());
  sl.registerLazySingleton<CourseManager>(
    () => CourseManager(sl(), sl()),
  );
}
