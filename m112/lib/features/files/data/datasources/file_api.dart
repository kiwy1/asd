import 'dart:io';

import 'package:dio/dio.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../interceptors/cache_interceptor.dart';
import '../interceptors/compression_interceptor.dart';
import '../interceptors/progress_interceptor.dart';
import '../models/file_model.dart';

class FileApi {
  FileApi() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppConstants.baseUrl,
        connectTimeout: const Duration(seconds: 30),
        receiveTimeout: const Duration(seconds: 60),
      ),
    );
    _dio.interceptors.addAll([
      ProgressInterceptor(),
      CompressionInterceptor(),
      CacheInterceptor(),
      LogInterceptor(
        requestBody: true,
        responseBody: false,
      ),
    ]);
  }

  late final Dio _dio;

  Dio get dio => _dio;

  Future<Result<FileModel>> uploadFile({
    required String filePath,
    required String fileName,
    required CancelToken cancelToken,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    try {
      final formData = FormData.fromMap({
        'file': await MultipartFile.fromFile(
          filePath,
          filename: fileName,
        ),
      });

      final response = await _dio.post<Map<String, dynamic>>(
        AppConstants.uploadEndpoint,
        data: formData,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
      );

      if (response.data == null) {
        return const Error(UnknownFailure(message: 'Empty response'));
      }

      final model = FileModel.fromJson(response.data!);
      return Success(model);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return const Error(CancelledFailure());
      }
      return Error(
        ServerFailure(
          message: e.response?.data?['message'] ?? e.message ?? 'Upload failed',
          statusCode: e.response?.statusCode,
        ),
      );
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  Future<Result<File>> downloadFile({
    required String url,
    required String savePath,
    required CancelToken cancelToken,
    int startByte = 0,
    void Function(int received, int total)? onReceiveProgress,
  }) async {
    try {
      final headers = <String, dynamic>{};
      if (startByte > 0) {
        headers['Range'] = 'bytes=$startByte-';
      }

      final response = await _dio.download(
        url,
        savePath,
        cancelToken: cancelToken,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: true,
          headers: headers.isNotEmpty ? headers : null,
        ),
        onReceiveProgress: onReceiveProgress,
        deleteOnError: true,
      );

      if (response.statusCode == null || response.statusCode! >= 400) {
        return Error(
          ServerFailure(
            message: 'Download failed',
            statusCode: response.statusCode,
          ),
        );
      }

      return Success(File(savePath));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return const Error(CancelledFailure());
      }
      return Error(
        ServerFailure(
          message: e.message ?? 'Download failed',
          statusCode: e.response?.statusCode,
        ),
      );
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  Future<Result<List<FileModel>>> getUploadedFiles() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        '${AppConstants.downloadEndpoint}/uploaded',
      );
      return _parseFileListResponse(response);
    } on DioException catch (e) {
      return Error(
        ServerFailure(
          message: e.message ?? 'Failed to fetch files',
          statusCode: e.response?.statusCode,
        ),
      );
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  Future<Result<List<FileModel>>> getDownloadableFiles() async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        AppConstants.downloadEndpoint,
      );
      return _parseFileListResponse(response);
    } on DioException catch (e) {
      return Error(
        ServerFailure(
          message: e.message ?? 'Failed to fetch files',
          statusCode: e.response?.statusCode,
        ),
      );
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  Result<List<FileModel>> _parseFileListResponse(
    Response<Map<String, dynamic>> response,
  ) {
    if (response.data == null) {
      return const Error(UnknownFailure(message: 'Empty response'));
    }

    final data = response.data!;
    final list = data['files'] as List<dynamic>? ?? data['data'] as List<dynamic>?;
    if (list == null) {
      return const Error(UnknownFailure(message: 'Invalid response format'));
    }

    final models = list
        .whereType<Map<String, dynamic>>()
        .map((e) => FileModel.fromJson(e))
        .toList();
    return Success(models);
  }

  Future<Result<FileModel>> renameFile({
    required String fileId,
    required String newName,
  }) async {
    try {
      final response = await _dio.patch<Map<String, dynamic>>(
        '${AppConstants.downloadEndpoint}/$fileId',
        data: {'name': newName},
      );
      if (response.data == null) {
        return const Error(UnknownFailure(message: 'Empty response'));
      }
      return Success(FileModel.fromJson(response.data!));
    } on DioException catch (e) {
      return Error(
        ServerFailure(
          message: e.message ?? 'Rename failed',
          statusCode: e.response?.statusCode,
        ),
      );
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  Future<Result<void>> deleteFile(String fileId) async {
    try {
      await _dio.delete('${AppConstants.downloadEndpoint}/$fileId');
      return const Success(null);
    } on DioException catch (e) {
      return Error(
        ServerFailure(
          message: e.message ?? 'Delete failed',
          statusCode: e.response?.statusCode,
        ),
      );
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }
}
