import '../../../../core/utils/result.dart';
import '../entities/file_entity.dart';
import '../repositories/file_repository.dart';

class ManageFileUseCase {
  ManageFileUseCase(this._repository);

  final FileRepository _repository;

  Future<Result<FileEntity>> renameFile({
    required String fileId,
    required String newName,
  }) {
    return _repository.renameFile(fileId: fileId, newName: newName);
  }

  Future<Result<void>> deleteFile(String fileId) {
    return _repository.deleteFile(fileId);
  }
}
