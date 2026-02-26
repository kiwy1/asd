import 'package:dio/dio.dart';

import '../entities/download_task.dart';
import '../repositories/file_repository.dart';

class DownloadFileUseCase {
  DownloadFileUseCase(this._repository);

  final FileRepository _repository;

  Stream<DownloadTask> call({
    required String fileId,
    required String fileName,
    required String url,
    CancelToken? cancelToken,
  }) {
    return _repository.downloadFile(
      fileId: fileId,
      fileName: fileName,
      url: url,
      cancelToken: cancelToken,
    );
  }
}
