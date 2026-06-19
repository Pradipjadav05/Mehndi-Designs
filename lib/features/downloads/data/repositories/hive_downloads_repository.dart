import 'package:hive_flutter/hive_flutter.dart';

import '../../../../core/constants/storage_boxes.dart';
import '../../domain/entities/downloaded_design.dart';
import '../../domain/repositories/downloads_repository.dart';
import '../models/downloaded_design_model.dart';

class HiveDownloadsRepository implements DownloadsRepository {
  HiveDownloadsRepository({Box<Map>? box})
    : _box = box ?? Hive.box<Map>(StorageBoxes.downloads);

  final Box<Map> _box;

  @override
  Stream<List<DownloadedDesign>> watchDownloads() async* {
    yield _currentDownloads();
    yield* _box.watch().map((_) => _currentDownloads());
  }

  @override
  Future<void> saveDownload(DownloadedDesign design) {
    final model = DownloadedDesignModel(
      id: design.id,
      title: design.title,
      imageUrl: design.imageUrl,
      localPath: design.localPath,
      downloadedAt: design.downloadedAt,
    );

    return _box.put(design.id, model.toMap());
  }

  @override
  Future<void> deleteDownload(String designId) {
    return _box.delete(designId);
  }

  List<DownloadedDesign> _currentDownloads() {
    return _box.keys
        .map((key) {
          final value = Map<String, dynamic>.from(_box.get(key) ?? {});
          return DownloadedDesignModel.fromMap(key.toString(), value);
        })
        .toList(growable: false);
  }
}
