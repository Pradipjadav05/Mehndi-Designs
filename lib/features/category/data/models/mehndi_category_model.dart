import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/mehndi_category.dart';

class MehndiCategoryModel extends MehndiCategory {
  const MehndiCategoryModel({
    required super.id,
    required super.name,
    required super.image,
    required super.order,
    required super.isActive,
  });

  factory MehndiCategoryModel.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> snapshot,
  ) {
    return MehndiCategoryModel.fromMap(snapshot.id, snapshot.data() ?? {});
  }

  factory MehndiCategoryModel.fromMap(String id, Map<String, dynamic> map) {
    return MehndiCategoryModel(
      id: id,
      name: map['name'] as String? ?? '',
      image: map['image'] as String? ?? '',
      order: (map['order'] as num?)?.toInt() ?? 0,
      isActive: map['status'] as bool? ?? true,
    );
  }

  Map<String, dynamic> toMap() {
    return {'name': name, 'image': image, 'order': order, 'status': isActive};
  }
}
