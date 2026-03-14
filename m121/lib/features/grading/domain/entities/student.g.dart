// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'student.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudentImpl _$$StudentImplFromJson(Map<String, dynamic> json) =>
    _$StudentImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      averageGrade: (json['averageGrade'] as num?)?.toDouble() ?? 0.0,
      courseGrades: json['courseGrades'] == null
          ? const {}
          : _courseGradesFromJson(json['courseGrades']),
    );

Map<String, dynamic> _$$StudentImplToJson(_$StudentImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'averageGrade': instance.averageGrade,
      'courseGrades': instance.courseGrades,
    };
