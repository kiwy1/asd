import 'package:dio/dio.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl({required AuthRemoteDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  final AuthRemoteDataSource _remoteDataSource;

  @override
  Future<Result<User, Failure>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user =
          await _remoteDataSource.login(email: email, password: password);
      return Result.success(user);
    } on Failure catch (failure) {
      return Result.failure(failure);
    } on DioException catch (e) {
      return Result.failure(
        Failure.network(e.message ?? 'Network error during login'),
      );
    } catch (_) {
      return const Result.failure(
        Failure.unknown('Unexpected error during login'),
      );
    }
  }

  @override
  Future<Result<User, Failure>> register({
    required String email,
    required String password,
  }) async {
    try {
      final user =
          await _remoteDataSource.register(email: email, password: password);
      return Result.success(user);
    } on Failure catch (failure) {
      return Result.failure(failure);
    } on DioException catch (e) {
      return Result.failure(
        Failure.network(e.message ?? 'Network error during registration'),
      );
    } catch (_) {
      return const Result.failure(
        Failure.unknown('Unexpected error during registration'),
      );
    }
  }

  @override
  Future<Result<User?, Failure>> getSavedUser() async {
    try {
      final user = await _remoteDataSource.getSavedUser();
      return Result.success(user);
    } on Failure catch (failure) {
      return Result.failure(failure);
    } catch (_) {
      return const Result.failure(
        Failure.unknown('Unexpected error while loading saved user'),
      );
    }
  }

  @override
  Future<void> logout() {
    return _remoteDataSource.logout();
  }
}

