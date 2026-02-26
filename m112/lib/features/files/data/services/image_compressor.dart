import 'dart:io';

import 'package:flutter_image_compress/flutter_image_compress.dart';

import '../../../../core/constants/app_constants.dart';

class ImageCompressor {
  Future<String?> compressIfNeeded(String filePath) async {
    final ext = filePath.toLowerCase().split('.').lastOrNull ?? '';
    if (!['jpg', 'jpeg', 'png', 'webp', 'heic'].contains(ext)) {
      return null;
    }

    try {
      final file = File(filePath);
      if (!await file.exists()) return null;

      final result = await FlutterImageCompress.compressWithFile(
        filePath,
        minWidth: AppConstants.imageMaxWidth,
        minHeight: AppConstants.imageMaxHeight,
        quality: AppConstants.imageCompressQuality,
      );

      if (result == null || result.isEmpty) return null;

      final dir = file.parent;
      final compressedPath = '${dir.path}/compressed_${file.path.split(RegExp(r'[/\\]')).last}';
      await File(compressedPath).writeAsBytes(result);
      return compressedPath;
    } catch (_) {
      return null;
    }
  }
}
