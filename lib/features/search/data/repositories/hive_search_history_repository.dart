import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/storage_boxes.dart';
import '../../domain/repositories/search_history_repository.dart';

class HiveSearchHistoryRepository implements SearchHistoryRepository {
  HiveSearchHistoryRepository({Box<String>? box})
    : _box = box ?? Hive.box<String>(StorageBoxes.recentSearches);

  final Box<String> _box;

  @override
  Stream<List<String>> watchRecentSearches() async* {
    yield _currentSearches();
    yield* _box.watch().map((_) => _currentSearches());
  }

  @override
  Future<void> addSearch(String query) async {
    final normalizedQuery = query.trim();
    if (normalizedQuery.isEmpty) {
      return;
    }

    final existing = _currentSearches()
      ..removeWhere(
        (value) => value.toLowerCase() == normalizedQuery.toLowerCase(),
      );
    final updated = [normalizedQuery, ...existing].take(10).toList();

    await _box.clear();
    await _box.addAll(updated);
  }

  @override
  Future<void> clearSearches() {
    return _box.clear();
  }

  List<String> _currentSearches() {
    return _box.values.toList(growable: true);
  }
}
