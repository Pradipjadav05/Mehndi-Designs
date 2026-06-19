import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/hive_search_history_repository.dart';
import '../domain/repositories/search_history_repository.dart';

final searchHistoryRepositoryProvider = Provider<SearchHistoryRepository>((
  ref,
) {
  return HiveSearchHistoryRepository();
});
