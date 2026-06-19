import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/sample/sample_catalog.dart';
import '../../../category/domain/entities/mehndi_category.dart';
import '../../../category/providers/category_repository_provider.dart';
import '../../../details/domain/entities/mehndi_design.dart';
import '../../../details/providers/design_repository_provider.dart';

final homeCategoriesProvider = StreamProvider<List<MehndiCategory>>((ref) {
  return ref.watch(categoryRepositoryProvider).watchCategories();
});

final featuredDesignsProvider = StreamProvider<List<MehndiDesign>>((ref) {
  return ref.watch(designRepositoryProvider).watchFeaturedDesigns(limit: 8);
});

final trendingDesignsProvider = StreamProvider<List<MehndiDesign>>((ref) {
  return ref.watch(designRepositoryProvider).watchTrendingDesigns(limit: 10);
});

final latestDesignsProvider = StreamProvider<List<MehndiDesign>>((ref) {
  return ref.watch(designRepositoryProvider).watchLatestDesigns(limit: 12);
});

extension HomeAsyncFallback<T> on AsyncValue<List<T>> {
  List<T> fallback(List<T> sampleData) {
    return maybeWhen(
      data: (value) => value.isEmpty ? sampleData : value,
      orElse: () => sampleData,
    );
  }
}

List<MehndiDesign> recommendedDesigns() {
  return SampleCatalog.designs.reversed.toList(growable: false);
}
