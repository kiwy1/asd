import 'dart:io';

import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

import '../../../../core/error/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/storage_info.dart';

class LocalStorage {
  LocalStorage();

  Future<Directory> get _appDir async {
    final dir = await getApplicationDocumentsDirectory();
    final filesDir = Directory(p.join(dir.path, 'files'));
    if (!await filesDir.exists()) {
      await filesDir.create(recursive: true);
    }
    return filesDir;
  }

  Future<String> getDownloadPath(String fileName) async {
    final dir = await _appDir;
    return p.join(dir.path, _sanitizeFileName(fileName));
  }

  String _sanitizeFileName(String name) {
    return name.replaceAll(RegExp(r'[<>:"/\\|?*]'), '_');
  }

  Future<Result<StorageInfo>> getStorageInfo() async {
    try {
      final dir = await _appDir;
      var usedBytes = 0;

      await for (final entity in dir.list(recursive: true)) {
        if (entity is File) {
          usedBytes += await entity.length();
        }
      }

      final tempDir = await getTemporaryDirectory();
      var tempUsed = 0;
      await for (final entity in tempDir.list(recursive: true)) {
        if (entity is File) {
          tempUsed += await entity.length();
        }
      }
      usedBytes += tempUsed;

      const totalBytes = 1024 * 1024 * 1024;
      final availableBytes = (totalBytes - usedBytes).clamp(0, totalBytes);

      return Success(
        StorageInfo(
          usedBytes: usedBytes,
          availableBytes: availableBytes,
          totalBytes: totalBytes,
        ),
      );
    } catch (e) {
      return Error(StorageFailure(message: e.toString()));
    }
  }

  Future<Result<List<File>>> getLocalFiles() async {
    try {
      final dir = await _appDir;
      final entities = await dir.list().toList();
      return Success(entities.whereType<File>().toList());
    } catch (e) {
      return Error(StorageFailure(message: e.toString()));
    }
  }
}
