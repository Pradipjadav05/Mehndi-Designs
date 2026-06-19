import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../shared/widgets/adaptive_content.dart';
import '../../../../shared/widgets/design_image.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../providers/download_state_providers.dart';
import '../../providers/downloads_repository_provider.dart';

class DownloadsPage extends ConsumerWidget {
  const DownloadsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final downloads = ref
        .watch(downloadsStreamProvider)
        .maybeWhen(data: (value) => value, orElse: () => const []);

    return Scaffold(
      appBar: AppBar(title: const Text('Downloads')),
      body: SafeArea(
        child: AdaptiveContent(
          maxWidth: 820,
          child: downloads.isEmpty
              ? const EmptyState(
                  icon: Icons.download_outlined,
                  title: 'No downloads yet',
                  message: 'Downloaded designs will be listed here.',
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: downloads.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final design = downloads[index];
                    return _DownloadListTile(
                      title: design.title,
                      subtitle: design.downloadedAt.toLocal().toString(),
                      imageUrl: design.imageUrl,
                      onOpen: () => showDialog<void>(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            insetPadding: const EdgeInsets.all(20),
                            child: AspectRatio(
                              aspectRatio: 0.72,
                              child: DesignImage(imageUrl: design.imageUrl),
                            ),
                          );
                        },
                      ),
                      onDelete: () => ref
                          .read(downloadsRepositoryProvider)
                          .deleteDownload(design.id),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

class _DownloadListTile extends StatelessWidget {
  const _DownloadListTile({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.onOpen,
    required this.onDelete,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final VoidCallback onOpen;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            SizedBox(
              width: 72,
              height: 72,
              child: DesignImage(imageUrl: imageUrl),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Open image',
              onPressed: onOpen,
              icon: const Icon(Icons.open_in_full),
            ),
            IconButton(
              tooltip: 'Delete',
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}
