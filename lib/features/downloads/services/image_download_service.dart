import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:gal/gal.dart';

import '../../../core/constants/app_constants.dart';
import '../../details/domain/entities/mehndi_design.dart';
import '../domain/entities/downloaded_design.dart';
import '../domain/repositories/downloads_repository.dart';

class ImageDownloadService {
  const ImageDownloadService(this._downloadsRepository);

  final DownloadsRepository _downloadsRepository;

  Future<DownloadedDesign> downloadDesign(MehndiDesign design) async {
    if (kIsWeb) {
      throw UnsupportedError('Downloads are available on mobile devices.');
    }

    final file = await DefaultCacheManager().getSingleFile(design.imageUrl);
    await Gal.putImage(file.path, album: AppConstants.appName);

    final downloadedDesign = DownloadedDesign(
      id: design.id,
      title: design.title,
      imageUrl: design.imageUrl,
      localPath: file.path,
      downloadedAt: DateTime.now(),
    );
    await _downloadsRepository.saveDownload(downloadedDesign);

    return downloadedDesign;
  }
}
