import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/sample/sample_catalog.dart';
import '../../domain/entities/mehndi_design.dart';
import '../../providers/design_repository_provider.dart';

final designDetailProvider = FutureProvider.family<MehndiDesign?, String>((
  ref,
  designId,
) async {
  final design = await ref
      .watch(designRepositoryProvider)
      .fetchDesignById(designId);

  return design ??
      SampleCatalog.designs
          .where((sampleDesign) => sampleDesign.id == designId)
          .firstOrNull;
});

final relatedDesignsProvider =
    Provider.family<List<MehndiDesign>, MehndiDesign>((ref, design) {
      return SampleCatalog.designs
          .where(
            (item) =>
                item.id != design.id && item.categoryId == design.categoryId,
          )
          .toList(growable: false);
    });
