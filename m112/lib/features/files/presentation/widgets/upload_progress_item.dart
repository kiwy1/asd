import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/upload_task.dart';

class UploadProgressItem extends StatelessWidget {
  const UploadProgressItem({
    super.key,
    required this.task,
    required this.onCancel,
    required this.onDismiss,
  });

  final UploadTask task;
  final VoidCallback onCancel;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final progress = task.totalBytes > 0 ? task.sentBytes / task.totalBytes : 0.0;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.fileName,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                if (task.status == UploadStatus.uploading)
                  IconButton(
                    icon: const Icon(Icons.cancel),
                    onPressed: onCancel,
                    color: AppColors.error,
                  )
                else
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: onDismiss,
                  ),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(
                _statusColor(task.status),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              _statusText(task),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(UploadStatus status) {
    return switch (status) {
      UploadStatus.uploading => AppColors.primary,
      UploadStatus.completed => AppColors.success,
      UploadStatus.failed => AppColors.error,
      UploadStatus.cancelled => AppColors.warning,
      UploadStatus.pending => AppColors.secondary,
    };
  }

  String _statusText(UploadTask task) {
    return switch (task.status) {
      UploadStatus.uploading => '${(task.sentBytes / 1024).toStringAsFixed(0)} KB / ${(task.totalBytes / 1024).toStringAsFixed(0)} KB',
      UploadStatus.completed => 'Completed',
      UploadStatus.failed => task.errorMessage ?? 'Failed',
      UploadStatus.cancelled => 'Cancelled',
      UploadStatus.pending => 'Pending',
    };
  }
}
