import 'package:dio/dio.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/storage/secure_storage_service.dart';
import '../../domain/entities/user.dart';
import '../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<User> login({
    required String email,
    required String password,
  });

  Future<User> register({
    required String email,
    required String password,
  });

  Future<User?> getSavedUser();

  Future<void> logout();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({
    required Dio dio,
    required SecureStorageService secureStorageService,
  })  : _dio = dio,
        _secureStorageService = secureStorageService;

  final Dio _dio;
  final SecureStorageService _secureStorageService;

  static const String _reqResBaseUrl = 'https://reqres.in/api';

  @override
  Future<User> login({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$_reqResBaseUrl/login',
        data: <String, dynamic>{'email': email, 'password': password},
      );

      final data = response.data;
      if (data == null || data['token'] == null) {
        throw const ServerFailure('Invalid login response');
      }

      final authResponse = AuthResponseModel.fromJson(data);

      await _secureStorageService.writeToken(authResponse.token);

      final userId = await _secureStorageService.readUserId() ?? 1;
      await _secureStorageService.writeUserId(userId);

      return User(id: userId, email: email, token: authResponse.token);
    } on DioException catch (e) {
      final message =
          e.response?.data is Map<String, dynamic> && (e.response?.data)['error'] is String
              ? (e.response?.data)['error'] as String
              : 'Login failed';
      throw ServerFailure(message);
    }
  }

  @override
  Future<User> register({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '$_reqResBaseUrl/register',
        data: <String, dynamic>{'email': email, 'password': password},
      );

      final data = response.data;
      if (data == null || data['token'] == null || data['id'] == null) {
        throw const ServerFailure('Invalid register response');
      }

      final authResponse = AuthResponseModel.fromJson(data);

      await _secureStorageService.writeToken(authResponse.token);
      await _secureStorageService.writeUserId(authResponse.id!);

      return User(
        id: authResponse.id!,
        email: email,
        token: authResponse.token,
      );
    } on DioException catch (e) {
      final message =
          e.response?.data is Map<String, dynamic> && (e.response?.data)['error'] is String
              ? (e.response?.data)['error'] as String
              : 'Registration failed';
      throw ServerFailure(message);
    }
  }

  @override
  Future<User?> getSavedUser() async {
    final token = await _secureStorageService.readToken();
    final userId = await _secureStorageService.readUserId();

    if (token == null || userId == null) {
      return null;
    }

    return User(id: userId, email: 'user$userId@example.com', token: token);
  }

  @override
  Future<void> logout() {
    return _secureStorageService.clear();
  }
}

