import 'package:equatable/equatable.dart';

class MehndiCategory extends Equatable {
  const MehndiCategory({
    required this.id,
    required this.name,
    required this.image,
    required this.order,
    required this.isActive,
  });

  final String id;
  final String name;
  final String image;
  final int order;
  final bool isActive;

  @override
  List<Object?> get props => [id, name, image, order, isActive];
}
