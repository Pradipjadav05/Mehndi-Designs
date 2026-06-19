import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/sample/sample_catalog.dart';
import '../../../../services/service_providers.dart';
import '../../../details/domain/entities/mehndi_design.dart';
import '../../../details/providers/design_repository_provider.dart';
import '../../providers/search_history_repository_provider.dart';

final searchQueryProvider = NotifierProvider<SearchQueryController, String>(
  SearchQueryController.new,
);

class SearchQueryController extends Notifier<String> {
  @override
  String build() => '';

  void update(String query) {
    state = query;
  }

  void clear() {
    state = '';
  }
}

final recentSearchesProvider = StreamProvider<List<String>>((ref) {
  return ref.watch(searchHistoryRepositoryProvider).watchRecentSearches();
});

final searchResultsProvider = FutureProvider<List<MehndiDesign>>((ref) async {
  final query = ref.watch(searchQueryProvider).trim();
  if (query.isEmpty) {
    return const <MehndiDesign>[];
  }

  await ref.watch(analyticsServiceProvider).logSearch(query);
  await ref.watch(searchHistoryRepositoryProvider).addSearch(query);

  try {
    final remoteResults = await ref
        .watch(designRepositoryProvider)
        .searchDesigns(query);
    if (remoteResults.isNotEmpty) {
      return remoteResults;
    }
  } catch (_) {
    // Local sample search keeps the feature usable before Firebase is enabled.
  }

  final lowerQuery = query.toLowerCase();
  return SampleCatalog.designs
      .where((design) {
        return design.title.toLowerCase().contains(lowerQuery) ||
            design.categoryName.toLowerCase().contains(lowerQuery) ||
            design.tags.any((tag) => tag.toLowerCase().contains(lowerQuery));
      })
      .toList(growable: false);
});
