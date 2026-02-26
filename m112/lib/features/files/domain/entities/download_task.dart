import 'package:freezed_annotation/freezed_annotation.dart';

part 'download_task.freezed.dart';

enum DownloadStatus {
  queued,
  downloading,
  paused,
  completed,
  failed,
  cancelled,
}

@freezed
class DownloadTask with _$DownloadTask {
  const factory DownloadTask({
    required String id,
    required String fileId,
    required String fileName,
    required String url,
    required int totalBytes,
    @Default(0) int receivedBytes,
    @Default(DownloadStatus.queued) DownloadStatus status,
    String? localPath,
    String? errorMessage,
  }) = _DownloadTask;
}
