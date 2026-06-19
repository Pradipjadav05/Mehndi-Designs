import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/storage_boxes.dart';
import '../../../details/data/models/mehndi_design_model.dart';
import '../../../details/domain/entities/mehndi_design.dart';
import '../../domain/repositories/favorites_repository.dart';

class HiveFavoritesRepository implements FavoritesRepository {
  HiveFavoritesRepository({Box<Map>? box})
    : _box = box ?? Hive.box<Map>(StorageBoxes.favorites);

  final Box<Map> _box;

  @override
  Stream<List<MehndiDesign>> watchFavorites() async* {
    yield _currentFavorites();
    yield* _box.watch().map((_) => _currentFavorites());
  }

  @override
  Future<void> addFavorite(MehndiDesign design) {
    final model = MehndiDesignModel(
      id: design.id,
      title: design.title,
      imageUrl: design.imageUrl,
      categoryId: design.categoryId,
      categoryName: design.categoryName,
      tags: design.tags,
      views: design.views,
      likes: design.likes,
      downloads: design.downloads,
      isTrending: design.isTrending,
      isFeatured: design.isFeatured,
      createdAt: design.createdAt,
    );

    final map = model.toMap()
      ..['createdAt'] = design.createdAt?.toIso8601String();

    return _box.put(design.id, map);
  }

  @override
  Future<void> removeFavorite(String designId) {
    return _box.delete(designId);
  }

  @override
  Future<bool> isFavorite(String designId) async {
    return _box.containsKey(designId);
  }

  List<MehndiDesign> _currentFavorites() {
    return _box.keys
        .map((key) {
          final value = Map<String, dynamic>.from(_box.get(key) ?? {});
          return MehndiDesignModel.fromMap(key.toString(), value);
        })
        .toList(growable: false);
  }
}
