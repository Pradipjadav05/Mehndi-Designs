import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/hive_favorites_repository.dart';
import '../domain/repositories/favorites_repository.dart';

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return HiveFavoritesRepository();
});
