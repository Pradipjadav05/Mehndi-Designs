import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../details/domain/entities/mehndi_design.dart';
import 'favorites_repository_provider.dart';

final favoritesStreamProvider = StreamProvider<List<MehndiDesign>>((ref) {
  return ref.watch(favoritesRepositoryProvider).watchFavorites();
});

final favoriteIdsProvider = Provider<Set<String>>((ref) {
  final favorites = ref
      .watch(favoritesStreamProvider)
      .maybeWhen(data: (value) => value, orElse: () => const <MehndiDesign>[]);
  return favorites.map((design) => design.id).toSet();
});
