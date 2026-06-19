import '../entities/mehndi_design.dart';

abstract class DesignRepository {
  Stream<List<MehndiDesign>> watchFeaturedDesigns({int limit = 10});

  Stream<List<MehndiDesign>> watchTrendingDesigns({int limit = 10});

  Stream<List<MehndiDesign>> watchLatestDesigns({int limit = 20});

  Future<List<MehndiDesign>> fetchDesignsByCategory({
    required String categoryId,
    int limit = 20,
    Object? startAfterDocument,
  });

  Future<List<MehndiDesign>> searchDesigns(String query, {int limit = 20});

  Future<MehndiDesign?> fetchDesignById(String id);

  Future<void> incrementViews(String id);
}
