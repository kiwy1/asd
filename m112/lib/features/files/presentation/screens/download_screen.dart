import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/file_entity.dart';
import '../../../home/presentation/providers/file_providers.dart';
import '../widgets/download_progress_item.dart';

class DownloadScreen extends ConsumerWidget {
  const DownloadScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filesAsync = ref.watch(downloadableFilesProvider);
    final tasks = ref.watch(downloadTasksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Download'),
      ),
      body: filesAsync.when(
        data: (files) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (tasks.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'In Progress',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return SizedBox(
                        width: 280,
                        child: DownloadProgressItem(
                          task: task,
                          onCancel: () => ref
                              .read(downloadTasksProvider.notifier)
                              .cancelDownload(task.id),
                          onDismiss: () => ref
                              .read(downloadTasksProvider.notifier)
                              .removeTask(task.id),
                        ),
                      );
                    },
                  ),
                ),
                const Divider(),
              ],
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: files.length,
                  itemBuilder: (context, index) {
                    final file = files[index];
                    return _FileListItem(
                      file: file,
                      onDownload: () => ref
                          .read(downloadTasksProvider.notifier)
                          .downloadFile(file),
                      isDownloading: tasks.any((t) => t.fileId == file.id),
                    );
                  },
                ),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _FileListItem extends StatelessWidget {
  const _FileListItem({
    required this.file,
    required this.onDownload,
    required this.isDownloading,
  });

  final FileEntity file;
  final VoidCallback onDownload;
  final bool isDownloading;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(_iconForFile(file.name)),
        ),
        title: Text(file.name),
        subtitle: Text('${(file.size / 1024).toStringAsFixed(0)} KB'),
        trailing: IconButton(
          icon: isDownloading
              ? const SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.download),
          onPressed: isDownloading ? null : onDownload,
        ),
      ),
    );
  }

  IconData _iconForFile(String name) {
    final ext = name.split('.').lastOrNull?.toLowerCase() ?? '';
    switch (ext) {
      case 'jpg':
      case 'jpeg':
      case 'png':
      case 'gif':
        return Icons.image;
      case 'pdf':
        return Icons.picture_as_pdf;
      case 'mp4':
      case 'mov':
        return Icons.video_file;
      default:
        return Icons.insert_drive_file;
    }
  }
}
