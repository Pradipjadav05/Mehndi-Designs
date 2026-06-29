import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/sample/sample_catalog.dart';
import '../../../../services/service_providers.dart';
import '../../../../shared/widgets/adaptive_content.dart';
import '../../../../shared/widgets/banner_ad_widget.dart';
import '../../../../shared/widgets/empty_state.dart';
import '../../../details/domain/entities/mehndi_design.dart';
import '../../../home/presentation/widgets/design_card.dart';
import '../../providers/search_history_repository_provider.dart';
import '../providers/search_providers.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: ref.read(searchQueryProvider));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit(String query) {
    final normalizedQuery = query.trim();
    if (normalizedQuery.isEmpty) {
      return;
    }

    ref.read(searchQueryProvider.notifier).update(normalizedQuery);
  }

  @override
  Widget build(BuildContext context) {
    final query = ref.watch(searchQueryProvider);
    final resultsState = ref.watch(searchResultsProvider);
    final results = resultsState.maybeWhen(
      data: (value) => value,
      orElse: () => const <MehndiDesign>[],
    );
    final recentSearches = ref
        .watch(recentSearchesProvider)
        .maybeWhen(data: (value) => value, orElse: () => const <String>[]);

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: SafeArea(
        child: AdaptiveContent(
          maxWidth: 980,
          child: CustomScrollView(

            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                  child: SearchBar(
                    controller: _controller,
                    autoFocus: true,
                    hintText: 'Search designs, categories, or tags',
                    leading: const Icon(Icons.search),
                    trailing: [
                      if (_controller.text.isNotEmpty)
                        IconButton(
                          tooltip: 'Clear',
                          onPressed: () {
                            _controller.clear();
                            ref.read(searchQueryProvider.notifier).clear();
                            setState(() {});
                          },
                          icon: const Icon(Icons.close),
                        ),
                    ],
                    onChanged: (_) => setState(() {}),
                    onSubmitted: _submit,
                  ),
                ),
              ),
              if (query.isEmpty) ...[
                SliverToBoxAdapter(
                  child: _SuggestionPanel(
                    recentSearches: recentSearches,
                    onSearchSelected: (value) {
                      _controller.text = value;
                      _submit(value);
                    },
                    onClearRecent: () {
                      ref.read(searchHistoryRepositoryProvider).clearSearches();
                    },
                  ),
                ),
              ] else if (resultsState.isLoading) ...[
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                ),
              ] else if (results.isEmpty) ...[
                const SliverFillRemaining(
                  child: EmptyState(
                    icon: Icons.search_off,
                    title: 'No matching designs',
                    message: 'Try a category like Arabic, bridal, or mandala.',
                  ),
                ),
              ] else ...[
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  sliver: _SearchResultGrid(
                    query: query,
                    results: results,
                    onTap: (design, heroTag) {
                      ref
                          .read(analyticsServiceProvider)
                          .logSearchResultTap(design.id, query);
                      context.pushNamed(
                        'details',
                        pathParameters: {'designId': design.id},
                        queryParameters: {'heroTag': heroTag},
                        extra: design,
                      );
                    },
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar: const BannerAdWidget(),
    );
  }
}

class _SuggestionPanel extends StatelessWidget {
  const _SuggestionPanel({
    required this.recentSearches,
    required this.onSearchSelected,
    required this.onClearRecent,
  });

  final List<String> recentSearches;
  final ValueChanged<String> onSearchSelected;
  final VoidCallback onClearRecent;

  @override
  Widget build(BuildContext context) {
    final suggestions = SampleCatalog.categories
        .map((category) => category.name)
        .take(8)
        .toList(growable: false);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (recentSearches.isNotEmpty) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Recent searches',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                TextButton(
                  onPressed: onClearRecent,
                  child: const Text('Clear'),
                ),
              ],
            ),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final search in recentSearches)
                  ActionChip(
                    avatar: const Icon(Icons.history, size: 18),
                    label: Text(search),
                    onPressed: () => onSearchSelected(search),
                  ),
              ],
            ),
            const SizedBox(height: 22),
          ],
          Text(
            'Suggestions',
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final suggestion in suggestions)
                ActionChip(
                  avatar: const Icon(Icons.local_florist_outlined, size: 18),
                  label: Text(suggestion),
                  onPressed: () => onSearchSelected(suggestion),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SearchResultGrid extends StatelessWidget {
  const _SearchResultGrid({
    required this.query,
    required this.results,
    required this.onTap,
  });

  final String query;
  final List<MehndiDesign> results;
  final void Function(MehndiDesign design, String heroTag) onTap;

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
          itemCount: results.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.72,
          ),
          itemBuilder: (context, index) {
            final design = results[index];
            final heroTag = 'search-${design.id}';
            return DesignCard(
              design: design,
              heroTag: heroTag,
              onTap: () => onTap(design, heroTag),
            );
          },
        );
      },
    );
  }
}
