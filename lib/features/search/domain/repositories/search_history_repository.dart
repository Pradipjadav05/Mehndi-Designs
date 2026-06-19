abstract class SearchHistoryRepository {
  Stream<List<String>> watchRecentSearches();

  Future<void> addSearch(String query);

  Future<void> clearSearches();
}
