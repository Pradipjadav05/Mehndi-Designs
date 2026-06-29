import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../services/service_providers.dart';
import '../../../../shared/widgets/adaptive_content.dart';
import '../../../../shared/widgets/banner_ad_widget.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../details/domain/entities/mehndi_design.dart';
import '../../../home/presentation/widgets/design_card.dart';
import '../providers/category_designs_provider.dart';

class CategoryPage extends ConsumerStatefulWidget {
  const CategoryPage({required this.categoryId, this.categoryName, super.key});

  final String categoryId;
  final String? categoryName;

  @override
  ConsumerState<CategoryPage> createState() => _CategoryPageState();
}

class _CategoryPageState extends ConsumerState<CategoryPage> {
  late final ScrollController _scrollController;
  bool _isLoadingNextPage = false;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController()..addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  void _handleScroll() {
    final position = _scrollController.position;
    if (position.extentAfter > 480 || _isLoadingNextPage) {
      return;
    }

    setState(() => _isLoadingNextPage = true);
    Future<void>.delayed(const Duration(milliseconds: 650), () {
      if (mounted) {
        setState(() => _isLoadingNextPage = false);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.read(analyticsServiceProvider).logCategoryOpen(widget.categoryId);
    final designsState = ref.watch(categoryDesignsProvider(widget.categoryId));
    final designs = designsState.maybeWhen(
      data: (value) =>
          value.isEmpty ? categoryFallbackDesigns(widget.categoryId) : value,
      orElse: () => categoryFallbackDesigns(widget.categoryId),
    );
    final categoryTitle = widget.categoryName ?? 'Mehndi Designs';

    return Scaffold(
      appBar: AppBar(title: Text(categoryTitle)),
      body: SafeArea(
        child: AdaptiveContent(
          maxWidth: 1100,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverToBoxAdapter(child: _CategoryBanner(title: categoryTitle)),
              if (designs.isEmpty)
                const SliverFillRemaining(
                  child: EmptyState(
                    icon: Icons.image_not_supported_outlined,
                    title: 'No designs found',
                    message: 'Fresh designs will appear here soon.',
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                  sliver: _DesignGrid(
                    designs: designs,
                    categoryId: widget.categoryId,
                  ),
                ),
              SliverToBoxAdapter(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 220),
                  child: _isLoadingNextPage
                      ? const Padding(
                          padding: EdgeInsets.only(bottom: 24),
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : const SizedBox(height: 12),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BannerAdWidget(),
    );
  }
}

class _CategoryBanner extends StatelessWidget {
  const _CategoryBanner({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colorScheme.tertiaryContainer,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              Icon(
                Icons.local_florist_outlined,
                color: theme.colorScheme.onTertiaryContainer,
                size: 36,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: theme.colorScheme.onTertiaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Fresh inspiration for hands, feet, fingers, and bridal looks.',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: theme.colorScheme.onTertiaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DesignGrid extends StatelessWidget {
  const _DesignGrid({required this.designs, required this.categoryId});

  final List<MehndiDesign> designs;
  final String categoryId;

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
            final heroTag = 'category-$categoryId-${design.id}';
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
        );
      },
    );
  }
}
