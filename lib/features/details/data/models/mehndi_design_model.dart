import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../../core/utils/firestore_converters.dart';
import '../../domain/entities/mehndi_design.dart';

class MehndiDesignModel extends MehndiDesign {
  const MehndiDesignModel({
    required super.id,
    required super.title,
    required super.imageUrl,
    required super.categoryId,
    required super.categoryName,
    required super.tags,
    required super.views,
    required super.likes,
    required super.downloads,
    required super.isTrending,
    required super.isFeatured,
    required super.createdAt,
  });

  factory MehndiDesignModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    return MehndiDesignModel.fromMap(snapshot.id, snapshot.data() ?? {});
  }

  factory MehndiDesignModel.fromMap(String id, Map<String, dynamic> map) {
    final rawTags = map['tags'];

    return MehndiDesignModel(
      id: id,
      title: map['title'] as String? ?? '',
      imageUrl: map['imageUrl'] as String? ?? '',
      categoryId: map['categoryId'] as String? ?? '',
      categoryName: map['categoryName'] as String? ?? '',
      tags: rawTags is Iterable
          ? rawTags.map((tag) => tag.toString()).toList(growable: false)
          : const [],
      views: (map['views'] as num?)?.toInt() ?? 0,
      likes: (map['likes'] as num?)?.toInt() ?? 0,
      downloads: (map['downloads'] as num?)?.toInt() ?? 0,
      isTrending: map['isTrending'] as bool? ?? false,
      isFeatured: map['isFeatured'] as bool? ?? false,
      createdAt: FirestoreConverters.dateTimeFromJson(map['createdAt']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'imageUrl': imageUrl,
      'categoryId': categoryId,
      'categoryName': categoryName,
      'tags': tags,
      'views': views,
      'likes': likes,
      'downloads': downloads,
      'isTrending': isTrending,
      'isFeatured': isFeatured,
      'createdAt': FirestoreConverters.dateTimeToJson(createdAt),
    };
  }
}
