import '../../../../core/constants/firestore_collections.dart';
import '../../../../services/firestore_service.dart';
import '../../domain/entities/mehndi_category.dart';
import '../../domain/repositories/category_repository.dart';
import '../models/mehndi_category_model.dart';

class FirebaseCategoryRepository implements CategoryRepository {
  const FirebaseCategoryRepository(this._firestoreService);

  final FirestoreService _firestoreService;

  @override
  Stream<List<MehndiCategory>> watchCategories() {
    return _firestoreService
        .activeOrderedCollection(FirestoreCollections.categories)
        .snapshots()
        .map((snapshot) {
          return snapshot.docs
              .map(MehndiCategoryModel.fromFirestore)
              .toList(growable: false);
        });
  }

  @override
  Future<List<MehndiCategory>> fetchCategories() async {
    final snapshot = await _firestoreService
        .activeOrderedCollection(FirestoreCollections.categories)
        .get();

    return snapshot.docs
        .map(MehndiCategoryModel.fromFirestore)
        .toList(growable: false);
  }
}
