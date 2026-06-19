import '../entities/mehndi_category.dart';

abstract class CategoryRepository {
  Stream<List<MehndiCategory>> watchCategories();

  Future<List<MehndiCategory>> fetchCategories();
}
