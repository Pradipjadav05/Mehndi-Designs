import '../entities/downloaded_design.dart';

abstract class DownloadsRepository {
  Stream<List<DownloadedDesign>> watchDownloads();

  Future<void> saveDownload(DownloadedDesign design);

  Future<void> deleteDownload(String designId);
}
