import 'package:equatable/equatable.dart';

class DownloadedDesign extends Equatable {
  const DownloadedDesign({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.localPath,
    required this.downloadedAt,
  });

  final String id;
  final String title;
  final String imageUrl;
  final String localPath;
  final DateTime downloadedAt;

  @override
  List<Object?> get props => [id, title, imageUrl, localPath, downloadedAt];
}
