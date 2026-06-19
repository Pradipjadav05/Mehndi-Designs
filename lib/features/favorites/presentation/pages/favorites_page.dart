import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../shared/widgets/adaptive_content.dart';
import '../../../../shared/widgets/design_image.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../providers/favorite_state_providers.dart';
import '../../providers/favorites_repository_provider.dart';

class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref
        .watch(favoritesStreamProvider)
        .maybeWhen(data: (value) => value, orElse: () => const []);

    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: SafeArea(
        child: AdaptiveContent(
          maxWidth: 820,
          child: favorites.isEmpty
              ? const EmptyState(
                  icon: Icons.favorite_border,
                  title: 'No favorites yet',
                  message: 'Save designs you love and they will appear here.',
                )
              : ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: favorites.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final design = favorites[index];
                    return _FavoriteListTile(
                      title: design.title,
                      subtitle: design.categoryName,
                      imageUrl: design.imageUrl,
                      onShare: () => SharePlus.instance.share(
                        ShareParams(
                          title: design.title,
                          text: '${design.title}\n${design.imageUrl}',
                        ),
                      ),
                      onRemove: () => ref
                          .read(favoritesRepositoryProvider)
                          .removeFavorite(design.id),
                    );
                  },
                ),
        ),
      ),
    );
  }
}

class _FavoriteListTile extends StatelessWidget {
  const _FavoriteListTile({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.onShare,
    required this.onRemove,
  });

  final String title;
  final String subtitle;
  final String imageUrl;
  final VoidCallback onShare;
  final VoidCallback onRemove;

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
              tooltip: 'Share',
              onPressed: onShare,
              icon: const Icon(Icons.ios_share_outlined),
            ),
            IconButton(
              tooltip: 'Remove',
              onPressed: onRemove,
              icon: const Icon(Icons.delete_outline),
            ),
          ],
        ),
      ),
    );
  }
}
