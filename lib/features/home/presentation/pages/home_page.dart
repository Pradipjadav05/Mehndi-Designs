import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/sample/sample_catalog.dart';
import '../../../../shared/widgets/adaptive_content.dart';
import '../../../../shared/widgets/section_header.dart';
import '../../../category/domain/entities/mehndi_category.dart';
import '../../../details/domain/entities/mehndi_design.dart';
import '../providers/home_providers.dart';
import '../widgets/category_tile.dart';
import '../widgets/design_card.dart';
import '../widgets/featured_design_slider.dart';
import '../widgets/horizontal_design_list.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref
        .watch(homeCategoriesProvider)
        .fallback(SampleCatalog.categories);
    final featured = ref
        .watch(featuredDesignsProvider)
        .fallback(
          SampleCatalog.designs.where((design) => design.isFeatured).toList(),
        );
    final trending = ref
        .watch(trendingDesignsProvider)
        .fallback(
          SampleCatalog.designs.where((design) => design.isTrending).toList(),
        );
    final latest = ref
        .watch(latestDesignsProvider)
        .fallback(SampleCatalog.designs);

    return Scaffold(
      appBar: AppBar(
        title: Text('app.name'.tr()),
        actions: [
          IconButton(
            tooltip: 'Favorites',
            onPressed: () => context.pushNamed('favorites'),
            icon: const Icon(Icons.favorite_border),
          ),
          IconButton(
            tooltip: 'Downloads',
            onPressed: () => context.pushNamed('downloads'),
            icon: const Icon(Icons.download_outlined),
          ),
          IconButton(
            tooltip: 'Notifications',
            onPressed: () => context.pushNamed('notifications'),
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            tooltip: 'Settings',
            onPressed: () => context.pushNamed('settings'),
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: AdaptiveContent(
          maxWidth: 1100,
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: _SearchBar(onTap: () => context.pushNamed('search')),
              ),
              SliverToBoxAdapter(
                child: SectionHeader(title: 'home.featured'.tr()),
              ),
              SliverToBoxAdapter(
                child: FeaturedDesignSlider(
                  designs: featured,
                  onDesignTap: (design, heroTag) => _openDesign(context, design, heroTag),
                ),
              ),
              SliverToBoxAdapter(
                child: SectionHeader(title: 'home.trending'.tr()),
              ),
              SliverToBoxAdapter(
                child: HorizontalDesignList(
                  designs: trending,
                  heroTagPrefix: 'trending',
                  onDesignTap: (design, heroTag) => _openDesign(context, design, heroTag),
                ),
              ),
              SliverToBoxAdapter(
                child: SectionHeader(title: 'home.latest'.tr()),
              ),
              SliverToBoxAdapter(
                child: HorizontalDesignList(
                  designs: latest,
                  heroTagPrefix: 'latest',
                  onDesignTap: (design, heroTag) => _openDesign(context, design, heroTag),
                ),
              ),
              SliverToBoxAdapter(
                child: SectionHeader(title: 'home.categories'.tr()),
              ),
              _CategoryGrid(categories: categories),
              SliverToBoxAdapter(
                child: SectionHeader(title: 'home.popular'.tr()),
              ),
              SliverToBoxAdapter(
                child: HorizontalDesignList(
                  designs: latest,
                  compact: false,
                  heroTagPrefix: 'popular',
                  onDesignTap: (design, heroTag) => _openDesign(context, design, heroTag),
                ),
              ),
              SliverToBoxAdapter(
                child: SectionHeader(title: 'home.recommended'.tr()),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: _ResponsiveDesignGrid(
                  designs: recommendedDesigns(),
                  onDesignTap: (design, heroTag) => _openDesign(context, design, heroTag),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openDesign(BuildContext context, MehndiDesign design, String heroTag) {
    context.pushNamed(
      'details',
      pathParameters: {'designId': design.id},
      queryParameters: {'heroTag': heroTag},
      extra: design,
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Ink(
          height: 52,
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.search, color: theme.colorScheme.onSurfaceVariant),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'home.search_hint'.tr(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: theme.colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CategoryGrid extends StatelessWidget {
  const _CategoryGrid({required this.categories});

  final List<MehndiCategory> categories;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;
          final columns = width >= 800
              ? 4
              : width >= 560
              ? 3
              : 2;

          return SliverGrid.builder(
            itemCount: categories.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (context, index) {
              final category = categories[index];
              return CategoryTile(
                category: category,
                onTap: () => context.pushNamed(
                  'category',
                  pathParameters: {'categoryId': category.id},
                  queryParameters: {'name': category.name},
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class _ResponsiveDesignGrid extends StatelessWidget {
  const _ResponsiveDesignGrid({
    required this.designs,
    required this.onDesignTap,
  });

  final List<MehndiDesign> designs;
  final void Function(MehndiDesign design, String heroTag) onDesignTap;

  @override
  Widget build(BuildContext context) {
    return SliverLayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.crossAxisExtent;
        final columns = width >= 900
            ? 4
            : width >= 640
            ? 3
            : 2;

        return SliverGrid.builder(
          itemCount: designs.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final design = designs[index];
            final heroTag = 'recommended-${design.id}';
            return DesignCard(
              design: design,
              heroTag: heroTag,
              onTap: () => onDesignTap(design, heroTag),
            );
          },
        );
      },
    );
  }
}
