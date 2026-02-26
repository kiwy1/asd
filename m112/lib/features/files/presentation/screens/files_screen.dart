import 'package:flutter/material.dart';

import '../../../../core/utils/result.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/file_entity.dart';
import '../../../home/presentation/providers/file_providers.dart';
import '../widgets/file_preview_dialog.dart';

class FilesScreen extends ConsumerWidget {
  const FilesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filesAsync = ref.watch(uploadedFilesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Files'),
      ),
      body: filesAsync.when(
        data: (files) {
          if (files.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.folder_open,
                    size: 64,
                    color: Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No files yet',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                  Text(
                    'Upload files to see them here',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(uploadedFilesProvider);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: files.length,
              itemBuilder: (context, index) {
                final file = files[index];
                return _FileItem(
                  file: file,
                  onTap: () => _showPreview(context, file),
                  onRename: () => _showRenameDialog(context, ref, file),
                  onDelete: () => _showDeleteDialog(context, ref, file),
                  onShare: () => _shareFile(context, file),
                );
              },
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }

  void _showPreview(BuildContext context, FileEntity file) {
    showDialog(
      context: context,
      builder: (context) => FilePreviewDialog(file: file),
    );
  }

  Future<void> _showRenameDialog(
    BuildContext context,
    WidgetRef ref,
    FileEntity file,
  ) async {
    final controller = TextEditingController(text: file.name);
    final newName = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'New name',
          ),
          autofocus: true,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (newName != null && newName.isNotEmpty && newName != file.name) {
      final useCase = ref.read(manageFileUseCaseProvider);
      final result = await useCase.renameFile(fileId: file.id, newName: newName);
      if (context.mounted) {
        result.fold(
          (_) {
            ref.invalidate(uploadedFilesProvider);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Renamed')),
            );
          },
          (f) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $f')),
          ),
        );
      }
    }
  }

  Future<void> _showDeleteDialog(
    BuildContext context,
    WidgetRef ref,
    FileEntity file,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete'),
        content: Text('Delete "${file.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.error,
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      final useCase = ref.read(manageFileUseCaseProvider);
      final result = await useCase.deleteFile(file.id);
      if (context.mounted) {
        result.fold(
          (_) {
            ref.invalidate(uploadedFilesProvider);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Deleted')),
            );
          },
          (f) => ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $f')),
          ),
        );
      }
    }
  }

  Future<void> _shareFile(BuildContext context, FileEntity file) async {
    if (file.url.startsWith('http')) {
      await Share.share(file.url, subject: file.name);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Share not available for this file')),
      );
    }
  }
}

class _FileItem extends StatelessWidget {
  const _FileItem({
    required this.file,
    required this.onTap,
    required this.onRename,
    required this.onDelete,
    required this.onShare,
  });

  final FileEntity file;
  final VoidCallback onTap;
  final VoidCallback onRename;
  final VoidCallback onDelete;
  final VoidCallback onShare;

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
        onTap: onTap,
        trailing: PopupMenuButton<String>(
          onSelected: (value) {
            switch (value) {
              case 'rename':
                onRename();
                break;
              case 'share':
                onShare();
                break;
              case 'delete':
                onDelete();
                break;
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(value: 'rename', child: Text('Rename')),
            const PopupMenuItem(value: 'share', child: Text('Share')),
            const PopupMenuItem(
              value: 'delete',
              child: Text('Delete', style: TextStyle(color: AppColors.error)),
            ),
          ],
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
