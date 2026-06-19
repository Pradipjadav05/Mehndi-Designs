import '../../domain/entities/downloaded_design.dart';

class DownloadedDesignModel extends DownloadedDesign {
  const DownloadedDesignModel({
    required super.id,
    required super.title,
    required super.imageUrl,
    required super.localPath,
    required super.downloadedAt,
  });

  factory DownloadedDesignModel.fromMap(String id, Map<String, dynamic> map) {
    return DownloadedDesignModel(
      id: id,
      title: map['title'] as String? ?? '',
      imageUrl: map['imageUrl'] as String? ?? '',
      localPath: map['localPath'] as String? ?? '',
      downloadedAt:
          DateTime.tryParse(map['downloadedAt'] as String? ?? '') ??
          DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'imageUrl': imageUrl,
      'localPath': localPath,
      'downloadedAt': downloadedAt.toIso8601String(),
    };
  }
}
