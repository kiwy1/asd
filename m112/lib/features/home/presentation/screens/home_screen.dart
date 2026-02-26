import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../files/presentation/screens/download_screen.dart';
import '../../../files/presentation/screens/upload_screen.dart';
import '../../../files/presentation/screens/files_screen.dart';
import '../widgets/storage_info_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('File Manager'),
        actions: [
          IconButton(
            icon: const Icon(Icons.upload_file),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const UploadScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const DownloadScreen()),
            ),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const StorageInfoCard(),
                const SizedBox(height: 24),
                _SectionButton(
                  icon: Icons.folder_open,
                  title: 'My Files',
                  subtitle: 'View and manage uploaded files',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const FilesScreen()),
                  ),
                ),
                const SizedBox(height: 12),
                _SectionButton(
                  icon: Icons.upload_file,
                  title: 'Upload',
                  subtitle: 'Upload files from gallery or camera',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const UploadScreen()),
                  ),
                ),
                const SizedBox(height: 12),
                _SectionButton(
                  icon: Icons.download,
                  title: 'Download',
                  subtitle: 'Download files from server',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const DownloadScreen()),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _SectionButton extends StatelessWidget {
  const _SectionButton({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Icon(icon),
        ),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}
