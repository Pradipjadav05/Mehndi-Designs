import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/sample/sample_catalog.dart';
import '../../../details/domain/entities/mehndi_design.dart';
import '../../../details/providers/design_repository_provider.dart';

final categoryDesignsProvider =
    FutureProvider.family<List<MehndiDesign>, String>((ref, categoryId) {
      return ref
          .watch(designRepositoryProvider)
          .fetchDesignsByCategory(categoryId: categoryId);
    });

List<MehndiDesign> categoryFallbackDesigns(String categoryId) {
  final categoryDesigns = SampleCatalog.byCategory(categoryId);
  return categoryDesigns.isEmpty ? SampleCatalog.designs : categoryDesigns;
}
