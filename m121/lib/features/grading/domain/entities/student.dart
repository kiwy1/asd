import 'package:freezed_annotation/freezed_annotation.dart';

part 'student.freezed.dart';
part 'student.g.dart';

Map<String, List<double>> _courseGradesFromJson(Object? json) {
  if (json is! Map<String, dynamic>) return {};
  return json.map((k, v) => MapEntry(
        k,
        (v as List<dynamic>).map((e) => (e as num).toDouble()).toList(),
      ));
}

@freezed
class Student with _$Student {
  const Student._();

  const factory Student({
    required String id,
    required String name,
    @Default(0.0) double averageGrade,
    @Default({}) Map<String, List<double>> courseGrades,
  }) = _Student;

  factory Student.fromJson(Map<String, dynamic> json) => Student(
        id: json['id'] as String,
        name: json['name'] as String,
        averageGrade: (json['averageGrade'] as num?)?.toDouble() ?? 0.0,
        courseGrades: _courseGradesFromJson(json['courseGrades']),
      );
}
