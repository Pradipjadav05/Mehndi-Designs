import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/entities/downloaded_design.dart';
import '../services/image_download_service.dart';
import 'downloads_repository_provider.dart';

final downloadsStreamProvider = StreamProvider<List<DownloadedDesign>>((ref) {
  return ref.watch(downloadsRepositoryProvider).watchDownloads();
});

final imageDownloadServiceProvider = Provider<ImageDownloadService>((ref) {
  return ImageDownloadService(ref.watch(downloadsRepositoryProvider));
});
