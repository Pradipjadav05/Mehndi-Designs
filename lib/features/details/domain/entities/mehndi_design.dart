import 'package:equatable/equatable.dart';

class MehndiDesign extends Equatable {
  const MehndiDesign({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.categoryId,
    required this.categoryName,
    required this.tags,
    required this.views,
    required this.likes,
    required this.downloads,
    required this.isTrending,
    required this.isFeatured,
    required this.createdAt,
  });

  final String id;
  final String title;
  final String imageUrl;
  final String categoryId;
  final String categoryName;
  final List<String> tags;
  final int views;
  final int likes;
  final int downloads;
  final bool isTrending;
  final bool isFeatured;
  final DateTime? createdAt;

  @override
  List<Object?> get props => [
    id,
    title,
    imageUrl,
    categoryId,
    categoryName,
    tags,
    views,
    likes,
    downloads,
    isTrending,
    isFeatured,
    createdAt,
  ];
}
