import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/hive_downloads_repository.dart';
import '../domain/repositories/downloads_repository.dart';

final downloadsRepositoryProvider = Provider<DownloadsRepository>((ref) {
  return HiveDownloadsRepository();
});
