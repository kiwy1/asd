import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../home/presentation/providers/file_providers.dart';
import '../widgets/upload_progress_item.dart';

class UploadScreen extends ConsumerStatefulWidget {
  const UploadScreen({super.key});

  @override
  ConsumerState<UploadScreen> createState() => _UploadScreenState();
}

class _UploadScreenState extends ConsumerState<UploadScreen> {
  final _picker = ImagePicker();

  Future<void> _pickFromGallery() async {
    final files = await _picker.pickMultiImage();
    if (!mounted) return;
    for (final xfile in files) {
      final path = xfile.path;
      if ((path ?? '').isNotEmpty) {
        ref.read(uploadTasksProvider.notifier).uploadFile(path!);
      }
    }
    ref.invalidate(uploadedFilesProvider);
  }

  Future<void> _pickFromCamera() async {
    final file = await _picker.pickImage(source: ImageSource.camera);
    if (!mounted || file == null) return;
    final path = file.path;
    if ((path ?? '').isNotEmpty) {
      ref.read(uploadTasksProvider.notifier).uploadFile(path!);
    }
    ref.invalidate(uploadedFilesProvider);
  }

  void _showSourceDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_library),
              title: const Text('Gallery'),
              onTap: () {
                Navigator.pop(context);
                _pickFromGallery();
              },
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt),
              title: const Text('Camera'),
              onTap: () {
                Navigator.pop(context);
                _pickFromCamera();
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasks = ref.watch(uploadTasksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Upload'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _showSourceDialog,
                icon: const Icon(Icons.add_photo_alternate),
                label: const Text('Select Files'),
              ),
            ),
          ),
          Expanded(
            child: tasks.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.cloud_upload,
                          size: 64,
                          color: Theme.of(context).colorScheme.outline,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'No uploads in progress',
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final task = tasks[index];
                      return UploadProgressItem(
                        task: task,
                        onCancel: () => ref
                            .read(uploadTasksProvider.notifier)
                            .cancelUpload(task.id),
                        onDismiss: () => ref
                            .read(uploadTasksProvider.notifier)
                            .removeTask(task.id),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
