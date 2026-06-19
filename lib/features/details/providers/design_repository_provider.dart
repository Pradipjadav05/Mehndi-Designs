import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../services/service_providers.dart';
import '../data/repositories/firebase_design_repository.dart';
import '../domain/repositories/design_repository.dart';

final designRepositoryProvider = Provider<DesignRepository>((ref) {
  return FirebaseDesignRepository(ref.watch(firestoreServiceProvider));
});
