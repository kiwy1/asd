import '../../../../core/utils/result.dart';
import '../entities/file_entity.dart';
import '../entities/storage_info.dart';
import '../repositories/file_repository.dart';

class GetFilesUseCase {
  GetFilesUseCase(this._repository);

  final FileRepository _repository;

  Future<Result<List<FileEntity>>> getUploadedFiles() {
    return _repository.getUploadedFiles();
  }

  Future<Result<List<FileEntity>>> getDownloadableFiles() {
    return _repository.getDownloadableFiles();
  }

  Future<Result<StorageInfo>> getStorageInfo() {
    return _repository.getStorageInfo();
  }
}
