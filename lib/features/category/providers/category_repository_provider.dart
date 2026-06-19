import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/service_providers.dart';
import '../data/repositories/firebase_category_repository.dart';
import '../domain/repositories/category_repository.dart';

final categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return FirebaseCategoryRepository(ref.watch(firestoreServiceProvider));
});
