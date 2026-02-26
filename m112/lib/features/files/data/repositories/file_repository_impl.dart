import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/download_task.dart';
import '../../domain/entities/file_entity.dart';
import '../../domain/entities/storage_info.dart';
import '../../domain/entities/upload_task.dart';
import '../../domain/repositories/file_repository.dart';
import '../datasources/file_api.dart';
import '../datasources/local_storage.dart';
import '../datasources/mock_file_api.dart';
import '../services/image_compressor.dart';

class FileRepositoryImpl implements FileRepository {
  FileRepositoryImpl({
    required FileApi api,
    required LocalStorage storage,
  })  : _api = api,
        _storage = storage;

  final FileApi _api;
  final LocalStorage _storage;
  final _mockApi = MockFileApi();
  final _compressor = ImageCompressor();

  static const _useMock = true;

  @override
  Stream<UploadTask> uploadFile({
    required String filePath,
    CancelToken? cancelToken,
  }) async* {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    final fileName = filePath.split(RegExp(r'[/\\]')).last;
    final file = File(filePath);
    final totalBytes = await file.length();

    var task = UploadTask(
      id: id,
      filePath: filePath,
      fileName: fileName,
      totalBytes: totalBytes,
      status: UploadStatus.uploading,
    );

    final pathToUpload = await _compressor.compressIfNeeded(filePath) ?? filePath;
    final token = cancelToken ?? CancelToken();
    final controller = StreamController<UploadTask>();
    controller.add(task);

    void emit(UploadTask t) {
      task = t;
      if (!controller.isClosed) controller.add(t);
    }

    final result = _useMock
        ? await _mockApi.uploadFile(
            filePath: pathToUpload,
            fileName: fileName,
            cancelToken: token,
            onSendProgress: (sent, total) =>
                emit(task.copyWith(sentBytes: sent, totalBytes: total)),
          )
        : await _api.uploadFile(
            filePath: pathToUpload,
            fileName: fileName,
            cancelToken: token,
            onSendProgress: (sent, total) =>
                emit(task.copyWith(sentBytes: sent, totalBytes: total)),
          );

    result.fold(
      (model) => emit(task.copyWith(
        status: UploadStatus.completed,
        sentBytes: totalBytes,
        uploadedFileId: model.id,
      )),
      (failure) => emit(task.copyWith(
        status: failure is CancelledFailure
            ? UploadStatus.cancelled
            : UploadStatus.failed,
        errorMessage: failure.toString(),
      )),
    );

    controller.close();
    yield* controller.stream;
  }

  @override
  Stream<DownloadTask> downloadFile({
    required String fileId,
    required String fileName,
    required String url,
    CancelToken? cancelToken,
  }) async* {
    var task = DownloadTask(
      id: fileId,
      fileId: fileId,
      fileName: fileName,
      url: url,
      totalBytes: 1024 * 100,
      status: DownloadStatus.downloading,
    );

    final savePath = await _storage.getDownloadPath(fileName);
    final token = cancelToken ?? CancelToken();
    final controller = StreamController<DownloadTask>();
    controller.add(task);

    void emit(DownloadTask t) {
      task = t;
      if (!controller.isClosed) controller.add(t);
    }

    final result = _useMock
        ? await _mockApi.downloadFile(
            url: url,
            savePath: savePath,
            cancelToken: token,
            startByte: 0,
            onReceiveProgress: (received, total) =>
                emit(task.copyWith(receivedBytes: received, totalBytes: total)),
          )
        : await _api.downloadFile(
            url: url,
            savePath: savePath,
            cancelToken: token,
            startByte: 0,
            onReceiveProgress: (received, total) =>
                emit(task.copyWith(receivedBytes: received, totalBytes: total)),
          );

    result.fold(
      (_) => emit(task.copyWith(
        status: DownloadStatus.completed,
        localPath: savePath,
      )),
      (failure) => emit(task.copyWith(
        status: failure is CancelledFailure
            ? DownloadStatus.cancelled
            : DownloadStatus.failed,
        errorMessage: failure.toString(),
      )),
    );

    controller.close();
    yield* controller.stream;
  }

  @override
  Future<Result<List<FileEntity>>> getUploadedFiles() async {
    final result = _useMock
        ? await _mockApi.getUploadedFiles()
        : await _api.getUploadedFiles();
    return result.fold(
      (models) => Success(models.map((m) => m.toEntity()).toList()),
      (f) => Error(f),
    );
  }

  @override
  Future<Result<List<FileEntity>>> getDownloadableFiles() async {
    final result = _useMock
        ? await _mockApi.getDownloadableFiles()
        : await _api.getDownloadableFiles();
    return result.fold(
      (models) => Success(models.map((m) => m.toEntity()).toList()),
      (f) => Error(f),
    );
  }

  @override
  Future<Result<FileEntity>> renameFile({
    required String fileId,
    required String newName,
  }) async {
    final result = _useMock
        ? await _mockApi.renameFile(fileId: fileId, newName: newName)
        : await _api.renameFile(fileId: fileId, newName: newName);
    return result.fold(
      (model) => Success(model.toEntity()),
      (f) => Error(f),
    );
  }

  @override
  Future<Result<void>> deleteFile(String fileId) async {
    return _useMock ? _mockApi.deleteFile(fileId) : _api.deleteFile(fileId);
  }

  @override
  Future<Result<StorageInfo>> getStorageInfo() async {
    return _storage.getStorageInfo();
  }

  @override
  Stream<List<UploadTask>> watchUploadTasks() => Stream.value([]);

  @override
  Stream<List<DownloadTask>> watchDownloadTasks() => Stream.value([]);
}
