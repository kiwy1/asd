import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/download_task.dart';

class DownloadProgressItem extends StatelessWidget {
  const DownloadProgressItem({
    super.key,
    required this.task,
    required this.onCancel,
    required this.onDismiss,
  });

  final DownloadTask task;
  final VoidCallback onCancel;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final progress = task.totalBytes > 0 ? task.receivedBytes / task.totalBytes : 0.0;

    return Card(
      margin: const EdgeInsets.only(right: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    task.fileName,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
                if (task.status == DownloadStatus.downloading)
                  IconButton(
                    iconSize: 20,
                    icon: const Icon(Icons.cancel),
                    onPressed: onCancel,
                    color: AppColors.error,
                  )
                else
                  IconButton(
                    iconSize: 20,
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
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }

  Color _statusColor(DownloadStatus status) {
    return switch (status) {
      DownloadStatus.downloading => AppColors.primary,
      DownloadStatus.completed => AppColors.success,
      DownloadStatus.failed => AppColors.error,
      DownloadStatus.cancelled => AppColors.warning,
      DownloadStatus.queued => AppColors.secondary,
      DownloadStatus.paused => AppColors.warning,
    };
  }

  String _statusText(DownloadTask task) {
    return switch (task.status) {
      DownloadStatus.downloading => '${(task.receivedBytes / 1024).toStringAsFixed(0)} / ${(task.totalBytes / 1024).toStringAsFixed(0)} KB',
      DownloadStatus.completed => 'Completed',
      DownloadStatus.failed => task.errorMessage ?? 'Failed',
      DownloadStatus.cancelled => 'Cancelled',
      DownloadStatus.queued => 'Queued',
      DownloadStatus.paused => 'Paused',
    };
  }
}
