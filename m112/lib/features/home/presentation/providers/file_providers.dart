import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:get_it/get_it.dart';

import '../../../../core/services/notification_service.dart';
import '../../../../core/utils/result.dart';
import '../../../files/domain/entities/download_task.dart';
import '../../../files/domain/entities/file_entity.dart';
import '../../../files/domain/entities/storage_info.dart';
import '../../../files/domain/entities/upload_task.dart';
import '../../../files/domain/usecases/download_file.dart';
import '../../../files/domain/usecases/get_files.dart';
import '../../../files/domain/usecases/manage_file.dart';
import '../../../files/domain/usecases/upload_file.dart';

final uploadFileUseCaseProvider = Provider<UploadFileUseCase>(
  (ref) => GetIt.instance<UploadFileUseCase>(),
);

final downloadFileUseCaseProvider = Provider<DownloadFileUseCase>(
  (ref) => GetIt.instance<DownloadFileUseCase>(),
);

final getFilesUseCaseProvider = Provider<GetFilesUseCase>(
  (ref) => GetIt.instance<GetFilesUseCase>(),
);

final manageFileUseCaseProvider = Provider<ManageFileUseCase>(
  (ref) => GetIt.instance<ManageFileUseCase>(),
);

final uploadedFilesProvider = FutureProvider<List<FileEntity>>((ref) async {
  final useCase = ref.watch(getFilesUseCaseProvider);
  final result = await useCase.getUploadedFiles();
  return result.fold(
    (files) => files,
    (failure) => throw Exception(failure.toString()),
  );
});

final downloadableFilesProvider = FutureProvider<List<FileEntity>>((ref) async {
  final useCase = ref.watch(getFilesUseCaseProvider);
  final result = await useCase.getDownloadableFiles();
  return result.fold(
    (files) => files,
    (failure) => throw Exception(failure.toString()),
  );
});

final storageInfoProvider = FutureProvider<StorageInfo>((ref) async {
  final useCase = ref.watch(getFilesUseCaseProvider);
  final result = await useCase.getStorageInfo();
  return result.fold(
    (info) => info,
    (failure) => throw Exception(failure.toString()),
  );
});

final uploadTasksProvider =
    StateNotifierProvider<UploadTasksNotifier, List<UploadTask>>((ref) {
  return UploadTasksNotifier(ref.watch(uploadFileUseCaseProvider));
});

final downloadTasksProvider =
    StateNotifierProvider<DownloadTasksNotifier, List<DownloadTask>>((ref) {
  return DownloadTasksNotifier(ref.watch(downloadFileUseCaseProvider));
});

class UploadTasksNotifier extends StateNotifier<List<UploadTask>> {
  UploadTasksNotifier(this._uploadUseCase) : super([]);

  final UploadFileUseCase _uploadUseCase;
  final Map<String, CancelToken> _cancelTokens = {};

  void uploadFile(String filePath) {
    final cancelToken = CancelToken();
    _cancelTokens[filePath] = cancelToken;

    _uploadUseCase(filePath: filePath, cancelToken: cancelToken).listen((task) {
      _cancelTokens.remove(filePath);
      _cancelTokens[task.id] = cancelToken;
      state = [
        ...state.where((t) => t.id != task.id),
        task,
      ];
      if (task.status == UploadStatus.completed) {
        NotificationService.instance.showUploadComplete(task.fileName);
      }
    });
  }

  void cancelUpload(String taskId) {
    final token = _cancelTokens[taskId];
    token?.cancel();
    _cancelTokens.remove(taskId);
    state = state.map((t) {
      if (t.id == taskId && t.status == UploadStatus.uploading) {
        return t.copyWith(status: UploadStatus.cancelled);
      }
      return t;
    }).toList();
  }

  void removeTask(String taskId) {
    _cancelTokens.remove(taskId);
    state = state.where((t) => t.id != taskId).toList();
  }
}

class DownloadTasksNotifier extends StateNotifier<List<DownloadTask>> {
  DownloadTasksNotifier(this._downloadUseCase) : super([]);

  final DownloadFileUseCase _downloadUseCase;
  final Map<String, CancelToken> _cancelTokens = {};

  void downloadFile(FileEntity file) {
    final cancelToken = CancelToken();
    _cancelTokens[file.id] = cancelToken;

    _downloadUseCase(
      fileId: file.id,
      fileName: file.name,
      url: file.url,
      cancelToken: cancelToken,
    ).listen((task) {
      if (task.status == DownloadStatus.completed ||
          task.status == DownloadStatus.failed ||
          task.status == DownloadStatus.cancelled) {
        _cancelTokens.remove(file.id);
      }
      if (task.status == DownloadStatus.completed) {
        NotificationService.instance.showDownloadComplete(task.fileName);
      }
      state = [
        ...state.where((t) => t.id != task.id),
        task,
      ];
    });
  }

  void cancelDownload(String taskId) {
    final token = _cancelTokens[taskId];
    token?.cancel();
    _cancelTokens.remove(taskId);
  }

  void removeTask(String taskId) {
    _cancelTokens.remove(taskId);
    state = state.where((t) => t.id != taskId).toList();
  }
}
