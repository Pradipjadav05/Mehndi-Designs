import '../../../details/domain/entities/mehndi_design.dart';

abstract class FavoritesRepository {
  Stream<List<MehndiDesign>> watchFavorites();

  Future<void> addFavorite(MehndiDesign design);

  Future<void> removeFavorite(String designId);

  Future<bool> isFavorite(String designId);
}
