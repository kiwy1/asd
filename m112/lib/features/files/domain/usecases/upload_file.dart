import 'package:dio/dio.dart';

import '../entities/upload_task.dart';
import '../repositories/file_repository.dart';

class UploadFileUseCase {
  UploadFileUseCase(this._repository);

  final FileRepository _repository;

  Stream<UploadTask> call({
    required String filePath,
    CancelToken? cancelToken,
  }) {
    return _repository.uploadFile(
      filePath: filePath,
      cancelToken: cancelToken,
    );
  }
}
