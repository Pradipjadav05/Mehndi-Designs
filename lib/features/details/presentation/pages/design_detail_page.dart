import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:photo_view/photo_view.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../services/service_providers.dart';
import '../../../../shared/widgets/design_image.dart';
import '../../../downloads/providers/download_state_providers.dart';
import '../../../favorites/providers/favorite_state_providers.dart';
import '../../../favorites/providers/favorites_repository_provider.dart';
import '../../../home/presentation/widgets/design_card.dart';
import '../../domain/entities/mehndi_design.dart';
import '../providers/design_detail_providers.dart';

class DesignDetailPage extends ConsumerWidget {
  const DesignDetailPage({
    required this.designId,
    this.initialDesign,
    this.heroTag,
    super.key,
  });

  final String designId;
  final MehndiDesign? initialDesign;
  final String? heroTag;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final designState = ref.watch(designDetailProvider(designId));
    final design =
        initialDesign ??
        designState.maybeWhen(data: (value) => value, orElse: () => null);

    return Scaffold(
      body: design == null
          ? const Center(child: CircularProgressIndicator())
          : _DesignDetailContent(design: design, heroTag: heroTag),
    );
  }
}

class _DesignDetailContent extends ConsumerStatefulWidget {
  const _DesignDetailContent({required this.design, this.heroTag});

  final MehndiDesign design;
  final String? heroTag;

  @override
  ConsumerState<_DesignDetailContent> createState() =>
      _DesignDetailContentState();
}

class _DesignDetailContentState extends ConsumerState<_DesignDetailContent> {
  bool _isDownloading = false;

  @override
  void initState() {
    super.initState();
    ref.read(analyticsServiceProvider).logDesignView(widget.design.id);
  }

  Future<void> _toggleFavorite(bool isFavorite) async {
    final repository = ref.read(favoritesRepositoryProvider);
    if (isFavorite) {
      await repository.removeFavorite(widget.design.id);
    } else {
      await repository.addFavorite(widget.design);
    }
    await ref
        .read(analyticsServiceProvider)
        .logFavorite(widget.design.id, added: !isFavorite);
  }

  Future<void> _download() async {
    ref.read(adServiceProvider).showInterstitialAd(
      onDismissed: () async {
        setState(() => _isDownloading = true);
        try {
          await ref
              .read(imageDownloadServiceProvider)
              .downloadDesign(widget.design);
          await ref.read(analyticsServiceProvider).logDownload(widget.design.id);
          if (mounted) {
            _showMessage('Design saved to your gallery.');
          }
        } catch (_) {
          if (mounted) {
            _showMessage('Unable to download this design right now.');
          }
        } finally {
          if (mounted) {
            setState(() => _isDownloading = false);
          }
        }
      },
    );
  }

  Future<void> _share() async {
    ref.read(adServiceProvider).showInterstitialAd(
      onDismissed: () {
        ref.read(analyticsServiceProvider).logShare(widget.design.id);
        SharePlus.instance.share(
          ShareParams(
            title: widget.design.title,
            text: '${widget.design.title}\n${widget.design.imageUrl}',
          ),
        );
      },
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final favoriteIds = ref.watch(favoriteIdsProvider);
    final isFavorite = favoriteIds.contains(widget.design.id);
    final relatedDesigns = ref.watch(relatedDesignsProvider(widget.design));

    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: MediaQuery.sizeOf(context).height * 0.62,
          actions: [
            IconButton(
              tooltip: isFavorite ? 'Remove favorite' : 'Add favorite',
              onPressed: () => _toggleFavorite(isFavorite),
              icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            ),
            IconButton(
              tooltip: 'Share',
              onPressed: _share,
              icon: const Icon(Icons.ios_share_outlined),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            background: Hero(
              tag: widget.heroTag ?? 'design-${widget.design.id}',
              child: widget.design.imageUrl.isEmpty
                  ? const DesignImage(imageUrl: '')
                  : PhotoView(
                      imageProvider: NetworkImage(widget.design.imageUrl),
                      minScale: PhotoViewComputedScale.covered,
                      maxScale: PhotoViewComputedScale.covered * 3,
                      backgroundDecoration: BoxDecoration(
                        color: theme.colorScheme.surface,
                      ),
                    ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 18, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.design.title,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  widget.design.categoryName,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _StatChip(
                      icon: Icons.visibility_outlined,
                      label: '${widget.design.views}',
                    ),
                    const SizedBox(width: 8),
                    _StatChip(
                      icon: Icons.favorite_border,
                      label: '${widget.design.likes}',
                    ),
                    const SizedBox(width: 8),
                    _StatChip(
                      icon: Icons.download_outlined,
                      label: '${widget.design.downloads}',
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _isDownloading ? null : _download,
                        icon: _isDownloading
                            ? const SizedBox.square(
                                dimension: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.download_outlined),
                        label: const Text('Download'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _share,
                        icon: const Icon(Icons.ios_share_outlined),
                        label: const Text('Share'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        if (relatedDesigns.isNotEmpty) ...[
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 22, 16, 10),
              child: Text(
                'Related Designs',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            sliver: SliverGrid.builder(
              itemCount: relatedDesigns.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.72,
              ),
              itemBuilder: (context, index) {
                final design = relatedDesigns[index];
                final heroTag = 'related-${widget.design.id}-${design.id}';
                return DesignCard(
                  design: design,
                  heroTag: heroTag,
                  onTap: () => context.pushNamed(
                    'details',
                    pathParameters: {'designId': design.id},
                    queryParameters: {'heroTag': heroTag},
                    extra: design,
                  ),
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.onSurfaceVariant),
          const SizedBox(width: 6),
          Text(label, style: theme.textTheme.labelMedium),
        ],
      ),
    );
  }
}
