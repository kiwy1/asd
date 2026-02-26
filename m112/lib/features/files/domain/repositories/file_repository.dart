import 'package:dio/dio.dart';

import '../../../../core/utils/result.dart';
import '../entities/download_task.dart';
import '../entities/file_entity.dart';
import '../entities/storage_info.dart';
import '../entities/upload_task.dart';

abstract class FileRepository {
  Stream<UploadTask> uploadFile({
    required String filePath,
    CancelToken? cancelToken,
  });

  Stream<DownloadTask> downloadFile({
    required String fileId,
    required String fileName,
    required String url,
    CancelToken? cancelToken,
  });

  Future<Result<List<FileEntity>>> getUploadedFiles();

  Future<Result<List<FileEntity>>> getDownloadableFiles();

  Future<Result<FileEntity>> renameFile({
    required String fileId,
    required String newName,
  });

  Future<Result<void>> deleteFile(String fileId);

  Future<Result<StorageInfo>> getStorageInfo();

  Stream<List<UploadTask>> watchUploadTasks();

  Stream<List<DownloadTask>> watchDownloadTasks();
}
