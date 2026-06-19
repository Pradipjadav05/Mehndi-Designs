import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/constants/firestore_collections.dart';
import '../../../../services/firestore_service.dart';
import '../../domain/entities/mehndi_design.dart';
import '../../domain/repositories/design_repository.dart';
import '../models/mehndi_design_model.dart';

class FirebaseDesignRepository implements DesignRepository {
  const FirebaseDesignRepository(this._firestoreService);

  final FirestoreService _firestoreService;

  CollectionReference<Map<String, dynamic>> get _designs {
    return _firestoreService.collection(FirestoreCollections.designs);
  }

  @override
  Stream<List<MehndiDesign>> watchFeaturedDesigns({int limit = 10}) {
    return _designs
        .where('isFeatured', isEqualTo: true)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map(_mapSnapshot);
  }

  @override
  Stream<List<MehndiDesign>> watchTrendingDesigns({int limit = 10}) {
    return _designs
        .where('isTrending', isEqualTo: true)
        .orderBy('views', descending: true)
        .limit(limit)
        .snapshots()
        .map(_mapSnapshot);
  }

  @override
  Stream<List<MehndiDesign>> watchLatestDesigns({int limit = 20}) {
    return _designs
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .snapshots()
        .map(_mapSnapshot);
  }

  @override
  Future<List<MehndiDesign>> fetchDesignsByCategory({
    required String categoryId,
    int limit = 20,
    Object? startAfterDocument,
  }) async {
    Query<Map<String, dynamic>> query = _designs
        .where('categoryId', isEqualTo: categoryId)
        .orderBy('createdAt', descending: true)
        .limit(limit);

    if (startAfterDocument is DocumentSnapshot<Map<String, dynamic>>) {
      query = query.startAfterDocument(startAfterDocument);
    }

    final snapshot = await query.get();
    return _mapSnapshot(snapshot);
  }

  @override
  Future<List<MehndiDesign>> searchDesigns(
    String query, {
    int limit = 20,
  }) async {
    final normalizedQuery = query.trim().toLowerCase();
    if (normalizedQuery.isEmpty) {
      return const [];
    }

    final snapshot = await _designs
        .where('tags', arrayContains: normalizedQuery)
        .orderBy('createdAt', descending: true)
        .limit(limit)
        .get();

    return _mapSnapshot(snapshot);
  }

  @override
  Future<MehndiDesign?> fetchDesignById(String id) async {
    final snapshot = await _designs.doc(id).get();
    if (!snapshot.exists) {
      return null;
    }

    return MehndiDesignModel.fromFirestore(snapshot);
  }

  @override
  Future<void> incrementViews(String id) {
    return _designs.doc(id).update({'views': FieldValue.increment(1)});
  }

  List<MehndiDesign> _mapSnapshot(
    QuerySnapshot<Map<String, dynamic>> snapshot,
  ) {
    return snapshot.docs
        .map(MehndiDesignModel.fromFirestore)
        .toList(growable: false);
  }
}
