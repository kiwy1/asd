import 'package:dio/dio.dart';

import '../../domain/entities/task.dart';
import '../../../../core/error/failure.dart';

abstract class TaskRemoteDataSource {
  Future<List<Task>> getTasks({
    required int userId,
  });

  Future<Task> createTask(Task task);

  Future<Task> updateTask(Task task);

  Future<void> deleteTask(int id);
}

class TaskRemoteDataSourceImpl implements TaskRemoteDataSource {
  TaskRemoteDataSourceImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<List<Task>> getTasks({required int userId}) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        '/todos',
        queryParameters: <String, dynamic>{'userId': userId},
      );

      final data = response.data ?? <dynamic>[];
      return data
          .whereType<Map<String, dynamic>>()
          .map(Task.fromJson)
          .toList();
    } on DioException catch (e) {
      throw Failure.network(e.message ?? 'Failed to load tasks');
    }
  }

  @override
  Future<Task> createTask(Task task) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/todos',
        data: task.toJson(),
      );

      final data = response.data ?? <String, dynamic>{};
      return Task.fromJson(data);
    } on DioException catch (e) {
      throw Failure.network(e.message ?? 'Failed to create task');
    }
  }

  @override
  Future<Task> updateTask(Task task) async {
    try {
      final response = await _dio.put<Map<String, dynamic>>(
        '/todos/${task.id}',
        data: task.toJson(),
      );

      final data = response.data ?? <String, dynamic>{};
      return Task.fromJson(data);
    } on DioException catch (e) {
      throw Failure.network(e.message ?? 'Failed to update task');
    }
  }

  @override
  Future<void> deleteTask(int id) async {
    try {
      await _dio.delete<void>('/todos/$id');
    } on DioException catch (e) {
      throw Failure.network(e.message ?? 'Failed to delete task');
    }
  }
}

