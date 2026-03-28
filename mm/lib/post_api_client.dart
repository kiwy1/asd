import 'dart:convert';

import 'package:http/http.dart' as http;

import 'api_exception.dart';

/// Клієнт для [JSONPlaceholder](https://jsonplaceholder.typicode.com) `/posts`.
class PostApiClient {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com';

  Uri _uri(String path) => Uri.parse('$_baseUrl$path');

  /// GET `/posts` — список постів.
  Future<List<Map<String, dynamic>>> getPosts() async {
    try {
      final response = await http.get(_uri('/posts'));
      if (response.statusCode != 200) {
        throw ApiException('Не вдалося завантажити пости', response.statusCode);
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! List) {
        throw ApiException('Некоректний формат відповіді: очікувався масив', null);
      }
      return decoded
          .map((e) => Map<String, dynamic>.from(e as Map<dynamic, dynamic>))
          .toList();
    } on ApiException {
      rethrow;
    } catch (e, st) {
      Error.throwWithStackTrace(
        ApiException('Помилка getPosts: $e', null),
        st,
      );
    }
  }

  /// GET `/posts/{id}` — один пост.
  Future<Map<String, dynamic>> getPostById(int id) async {
    try {
      final response = await http.get(_uri('/posts/$id'));
      if (response.statusCode != 200) {
        throw ApiException('Пост не знайдено або помилка сервера', response.statusCode);
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! Map) {
        throw ApiException('Некоректний формат відповіді: очікувався об’єкт', null);
      }
      return Map<String, dynamic>.from(decoded);
    } on ApiException {
      rethrow;
    } catch (e, st) {
      Error.throwWithStackTrace(
        ApiException('Помилка getPostById: $e', null),
        st,
      );
    }
  }

  /// POST `/posts` — створення поста (тестовий API повертає фейковий `id`).
  Future<Map<String, dynamic>> createPost(
    String title,
    String body,
    int userId,
  ) async {
    try {
      final response = await http.post(
        _uri('/posts'),
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'title': title,
          'body': body,
          'userId': userId,
        }),
      );
      if (response.statusCode != 200 && response.statusCode != 201) {
        throw ApiException('Не вдалося створити пост', response.statusCode);
      }
      final decoded = jsonDecode(response.body);
      if (decoded is! Map) {
        throw ApiException('Некоректний формат відповіді після створення', null);
      }
      return Map<String, dynamic>.from(decoded);
    } on ApiException {
      rethrow;
    } catch (e, st) {
      Error.throwWithStackTrace(
        ApiException('Помилка createPost: $e', null),
        st,
      );
    }
  }

  /// DELETE `/posts/{id}` — `true`, якщо статус відповіді 200.
  Future<bool> deletePost(int id) async {
    try {
      final response = await http.delete(_uri('/posts/$id'));
      return response.statusCode == 200;
    } on ApiException {
      rethrow;
    } catch (e, st) {
      Error.throwWithStackTrace(
        ApiException('Помилка deletePost: $e', null),
        st,
      );
    }
  }
}
