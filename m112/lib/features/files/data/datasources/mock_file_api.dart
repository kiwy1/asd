import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../models/file_model.dart';

class MockFileApi {
  final List<FileModel> _uploadedFiles = [];
  final List<FileModel> _downloadableFiles = _createMockFiles();
  final int _uploadDelayMs = 1500;
  final int _downloadDelayMs = 2000;

  static List<FileModel> _createMockFiles() {
    final now = DateTime.now().toIso8601String();
    return [
      FileModel(
        id: 'mock-1',
        name: 'sample_image.jpg',
        url: 'https://picsum.photos/400/300',
        size: 102400,
        uploadedAt: now,
        mimeType: 'image/jpeg',
      ),
      FileModel(
        id: 'mock-2',
        name: 'document.pdf',
        url: 'https://www.w3.org/WAI/ER/tests/xhtml/testfiles/resources/pdf/dummy.pdf',
        size: 13280,
        uploadedAt: now,
        mimeType: 'application/pdf',
      ),
      FileModel(
        id: 'mock-3',
        name: 'video_preview.mp4',
        url: 'https://sample-videos.com/video123/mp4/720/big_buck_bunny_720p_1mb.mp4',
        size: 1048576,
        uploadedAt: now,
        mimeType: 'video/mp4',
      ),
    ];
  }

  Future<Result<FileModel>> uploadFile({
    required String filePath,
    required String fileName,
    required CancelToken cancelToken,
    void Function(int sent, int total)? onSendProgress,
  }) async {
    try {
      final file = File(filePath);
      final totalBytes = await file.length();
      var sentBytes = 0;
      const chunkSize = 65536;
      const progressInterval = 50;

      while (sentBytes < totalBytes && !cancelToken.isCancelled) {
        await Future.delayed(Duration(milliseconds: progressInterval));
        sentBytes = (sentBytes + chunkSize).clamp(0, totalBytes);
        onSendProgress?.call(sentBytes, totalBytes);
      }

      if (cancelToken.isCancelled) {
        return const Error(CancelledFailure());
      }

      await Future.delayed(Duration(milliseconds: _uploadDelayMs));

      final model = FileModel(
        id: 'uploaded-${DateTime.now().millisecondsSinceEpoch}',
        name: fileName,
        url: 'https://api.example.com/files/$fileName',
        size: totalBytes,
        uploadedAt: DateTime.now().toIso8601String(),
        mimeType: null,
      );
      _uploadedFiles.add(model);
      _downloadableFiles.add(model);

      return Success(model);
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return const Error(CancelledFailure());
      }
      return Error(UnknownFailure(message: e.toString()));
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
      const totalBytes = 1024 * 100;
      var receivedBytes = startByte;

      while (receivedBytes < totalBytes && !cancelToken.isCancelled) {
        await Future.delayed(const Duration(milliseconds: 50));
        receivedBytes = (receivedBytes + 4096).clamp(0, totalBytes);
        onReceiveProgress?.call(receivedBytes, totalBytes);
      }

      if (cancelToken.isCancelled) {
        return const Error(CancelledFailure());
      }

      await Future.delayed(Duration(milliseconds: _downloadDelayMs));
      await File(savePath).writeAsBytes(List.filled(totalBytes, 0));

      return Success(File(savePath));
    } on DioException catch (e) {
      if (e.type == DioExceptionType.cancel) {
        return const Error(CancelledFailure());
      }
      return Error(UnknownFailure(message: e.toString()));
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  Future<Result<List<FileModel>>> getUploadedFiles() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Success(List.from(_uploadedFiles));
  }

  Future<Result<List<FileModel>>> getDownloadableFiles() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return Success(List.from(_downloadableFiles));
  }

  Future<Result<FileModel>> renameFile({
    required String fileId,
    required String newName,
  }) async {
    await Future.delayed(const Duration(milliseconds: 200));

    final index = _uploadedFiles.indexWhere((f) => f.id == fileId);
    if (index >= 0) {
      final old = _uploadedFiles[index];
      final updated = FileModel(
        id: old.id,
        name: newName,
        url: old.url,
        size: old.size,
        uploadedAt: old.uploadedAt,
        mimeType: old.mimeType,
        thumbnailUrl: old.thumbnailUrl,
      );
      _uploadedFiles[index] = updated;
      final dlIndex = _downloadableFiles.indexWhere((f) => f.id == fileId);
      if (dlIndex >= 0) _downloadableFiles[dlIndex] = updated;
      return Success(updated);
    }

    final dlIndex = _downloadableFiles.indexWhere((f) => f.id == fileId);
    if (dlIndex >= 0) {
      final old = _downloadableFiles[dlIndex];
      final updated = FileModel(
        id: old.id,
        name: newName,
        url: old.url,
        size: old.size,
        uploadedAt: old.uploadedAt,
        mimeType: old.mimeType,
        thumbnailUrl: old.thumbnailUrl,
      );
      _downloadableFiles[dlIndex] = updated;
      return Success(updated);
    }

    return const Error(UnknownFailure(message: 'File not found'));
  }

  Future<Result<void>> deleteFile(String fileId) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _uploadedFiles.removeWhere((f) => f.id == fileId);
    _downloadableFiles.removeWhere((f) => f.id == fileId);
    return const Success(null);
  }
}
