import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> collection(String path) {
    return _firestore.collection(path);
  }

  Query<Map<String, dynamic>> activeOrderedCollection(
    String path, {
    String orderBy = 'order',
    bool descending = false,
  }) {
    return collection(
      path,
    ).where('status', isEqualTo: true).orderBy(orderBy, descending: descending);
  }
}
