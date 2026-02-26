import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload_task.freezed.dart';

enum UploadStatus {
  pending,
  uploading,
  completed,
  failed,
  cancelled,
}

@freezed
class UploadTask with _$UploadTask {
  const factory UploadTask({
    required String id,
    required String filePath,
    required String fileName,
    required int totalBytes,
    @Default(0) int sentBytes,
    @Default(UploadStatus.pending) UploadStatus status,
    String? errorMessage,
    String? uploadedFileId,
  }) = _UploadTask;
}
